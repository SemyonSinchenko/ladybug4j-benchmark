"""Server engine lifecycle: Neo4j (one home per dataset, database `neo4j`), and
Bolt process servers (`BoltProcessServer`: Ladybug4j, `relate serve`).

Layout: servers/neo4j-<version>/dist (pristine published tarball)
        servers/neo4j-<version>/<dataset>/  (per-dataset home: conf, data, logs)

Neo4j Community has a single user database, so every dataset gets its own home;
only one server runs at a time. Auth is disabled and Bolt binds to loopback.
"""

from __future__ import annotations

import os
import shutil
import signal
import socket
import subprocess
import time
from dataclasses import dataclass
from pathlib import Path
from typing import Any

from lb4j_bench.harness.isolation import Limits, oom_killed, stop_scope, unique_unit, wrap

NEO4J_URL = "https://dist.neo4j.org/neo4j-community-{v}-unix.tar.gz"


def _download(url: str, dest_dir: Path) -> None:
    dest_dir.mkdir(parents=True, exist_ok=True)
    subprocess.run(
        f"curl -fsSL --retry 3 '{url}' | tar -xz --no-same-owner -C '{dest_dir}'",
        shell=True,
        check=True,
    )


@dataclass
class Neo4jServer:
    version: str
    servers_dir: Path
    dataset: str
    settings: dict[str, Any]  # neo4j.conf key -> value (from configs/engines/*.toml)
    bolt_port: int = 7687
    proc: subprocess.Popen | None = None
    unit: str = ""  # systemd scope of the current start ("" = not started yet)
    started_at: float = 0.0

    @property
    def dist(self) -> Path:
        return self.servers_dir / f"neo4j-{self.version}" / "dist"

    def __post_init__(self) -> None:
        # Parallel dev sessions: LB4J_NEO4J_PORT + LB4J_NEO4J_HOME_SUFFIX give each session
        # its own server copy (cloned from the built home on first use).
        if os.environ.get("LB4J_NEO4J_PORT"):
            self.bolt_port = int(os.environ["LB4J_NEO4J_PORT"])
        self.suffix = os.environ.get("LB4J_NEO4J_HOME_SUFFIX", "")

    @property
    def base_home(self) -> Path:
        return self.servers_dir / f"neo4j-{self.version}" / self.dataset

    @property
    def home(self) -> Path:
        h = self.base_home.with_name(self.dataset + self.suffix)
        if self.suffix and not h.exists() and self.base_home.exists():
            shutil.copytree(self.base_home, h, symlinks=True)
            self.configure_at(h)
        return h

    @property
    def uri(self) -> str:
        return f"bolt://127.0.0.1:{self.bolt_port}"

    def set_query_timeout(self, seconds: float) -> None:
        self.settings["db.transaction.timeout"] = f"{int(seconds)}s"

    def install(self) -> None:
        if (self.dist / "bin" / "neo4j").exists():
            return
        tmp = self.dist.parent / "_dl"
        shutil.rmtree(tmp, ignore_errors=True)
        _download(NEO4J_URL.format(v=self.version), tmp)
        next(tmp.iterdir()).rename(self.dist)
        tmp.rmdir()

    def create_home(self) -> None:
        """Fresh home for this dataset (wipes an existing one)."""
        self.install()
        shutil.rmtree(self.base_home, ignore_errors=True)
        shutil.copytree(self.dist, self.base_home, symlinks=True)
        self.configure_at(self.base_home)

    def configure(self) -> None:
        self.configure_at(self.home)

    def configure_at(self, home: Path) -> None:
        conf = home / "conf" / "neo4j.conf"
        base = {
            "dbms.security.auth_enabled": "false",
            "server.bolt.listen_address": f"127.0.0.1:{self.bolt_port}",
            "server.http.enabled": "false",
            "server.https.enabled": "false",
            "dbms.usage_report.enabled": "false",
        }
        settings = {**base, **self.settings}
        jvm = settings.pop("server.jvm.additional", [])
        jvm = jvm if isinstance(jvm, list) else [jvm]
        # Neo4j rejects duplicate keys: drop active lines for keys we set.
        kept = [
            line
            for line in conf.read_text().splitlines()
            if line.split("=", 1)[0].strip() not in settings
        ]
        kept += [f"{k}={v}" for k, v in settings.items()]
        kept += [f"server.jvm.additional={x}" for x in jvm]
        conf.write_text("\n".join(kept) + "\n")

    def admin(self, *args: str) -> None:
        subprocess.run([str(self.base_home / "bin" / "neo4j-admin"), *args], check=True)

    UNIT = "lb4j-neo4j"

    def start(self, limits: Limits, timeout_s: float = 180) -> None:
        self.started_at = time.time()
        self.unit = unique_unit(self.UNIT)
        log_file = self.home / "logs" / "neo4j.log"
        offset = log_file.stat().st_size if log_file.exists() else 0
        cmd = wrap([str(self.home / "bin" / "neo4j"), "console"], limits, unit=self.unit)
        log = open(self.home / "logs" / "console.log", "ab")  # noqa: SIM115
        self.proc = subprocess.Popen(
            cmd, stdout=log, stderr=subprocess.STDOUT, start_new_session=True
        )
        deadline = time.time() + timeout_s
        while time.time() < deadline:
            if self.proc.poll() is not None:
                raise RuntimeError(f"neo4j exited early; see {self.home}/logs/console.log")
            try:
                with socket.create_connection(("127.0.0.1", self.bolt_port), timeout=1):
                    pass
                with open(log_file, "rb") as f:  # only lines written by this start
                    f.seek(offset)
                    if b"Started." in f.read():
                        return
            except OSError:
                pass
            time.sleep(1)
        raise TimeoutError("neo4j did not start in time")

    def alive(self, grace_s: float = 5.0) -> bool:
        """Server process running and Bolt port accepting connections (retried for grace_s)."""
        deadline = time.time() + grace_s
        while True:
            if self.proc is not None and self.proc.poll() is None:
                try:
                    with socket.create_connection(("127.0.0.1", self.bolt_port), timeout=1):
                        return True
                except OSError:
                    pass
            if time.time() >= deadline:
                return False
            time.sleep(0.5)

    def death_status(self) -> str:
        """After `alive()` is False: "oom" if the kernel OOM-killed the scope, else crash."""
        if oom_killed(self.unit, self.started_at):
            return "oom"
        rc = self.proc.poll() if self.proc is not None else None
        return f"crash(rc={rc})"

    def stop(self, timeout_s: float = 120) -> None:
        if self.proc is None:
            return
        try:
            os.killpg(self.proc.pid, signal.SIGTERM)
            self.proc.wait(timeout=timeout_s)
        except ProcessLookupError:
            pass
        except subprocess.TimeoutExpired:
            os.killpg(self.proc.pid, signal.SIGKILL)
            self.proc.wait()
        self.proc = None
        # The held process is the bootloader; the server JVM may outlive it (and keep the
        # port / store lock). Stop the scope, then make sure no JVM of this home is left.
        stop_scope(self.unit)
        deadline = time.time() + timeout_s
        while self.java_pids() and time.time() < deadline:
            time.sleep(0.5)
        for pid in self.java_pids():
            try:
                os.kill(pid, signal.SIGKILL)
            except ProcessLookupError:
                pass

    def java_pids(self) -> list[int]:
        """PIDs of the server JVM (for profilers)."""
        out = subprocess.run(
            ["pgrep", "-f", f"{self.home}.*org.neo4j"], capture_output=True, text=True
        ).stdout
        return [int(p) for p in out.split()]


class BoltProcessServer:
    """A Bolt server we start as one process tree in its own systemd scope.

    Subclasses provide `command()`, `env()`, `NAME`, `UNIT` and `pid_pattern()`.
    """

    log_file: Path
    bolt_port: int
    proc: subprocess.Popen | None
    unit: str
    started_at: float
    NAME = "server"
    UNIT = "lb4j-server"

    @property
    def uri(self) -> str:
        return f"bolt://127.0.0.1:{self.bolt_port}"

    def configure(self) -> None:  # settings are command-line arguments, see command()
        pass

    def set_query_timeout(self, seconds: float) -> None:
        # No server-side setting by default; a timed-out query is cut by restarting the server.
        pass

    def command(self) -> list[str]:
        raise NotImplementedError

    def env(self) -> dict[str, str]:
        return dict(os.environ)

    def pid_pattern(self) -> str:
        raise NotImplementedError

    def start(self, limits: Limits, timeout_s: float = 180) -> None:
        try:  # a stray process on our port would answer instead of the server under test
            with socket.create_connection(("127.0.0.1", self.bolt_port), timeout=1):
                raise RuntimeError(f"{self.NAME}: port {self.bolt_port} is already in use")
        except OSError:
            pass
        self.started_at = time.time()
        self.unit = unique_unit(self.UNIT)
        self.log_file.parent.mkdir(parents=True, exist_ok=True)
        log = open(self.log_file, "ab")  # noqa: SIM115
        self.proc = subprocess.Popen(
            wrap(self.command(), limits, unit=self.unit),
            stdout=log,
            stderr=subprocess.STDOUT,
            start_new_session=True,
            env=self.env(),
        )
        deadline = time.time() + timeout_s
        while time.time() < deadline:
            if self.proc.poll() is not None:
                raise RuntimeError(f"{self.NAME} exited early; see {self.log_file}")
            try:
                with socket.create_connection(("127.0.0.1", self.bolt_port), timeout=1):
                    return
            except OSError:
                time.sleep(0.5)
        raise TimeoutError(f"{self.NAME} did not start in time")

    def alive(self, grace_s: float = 5.0) -> bool:
        deadline = time.time() + grace_s
        while True:
            if self.proc is not None and self.proc.poll() is None:
                try:
                    with socket.create_connection(("127.0.0.1", self.bolt_port), timeout=1):
                        return True
                except OSError:
                    pass
            if time.time() >= deadline:
                return False
            time.sleep(0.5)

    def death_status(self) -> str:
        if oom_killed(self.unit, self.started_at):
            return "oom"
        rc = self.proc.poll() if self.proc is not None else None
        return f"crash(rc={rc})"

    def stop(self, timeout_s: float = 60) -> None:
        if self.proc is None:
            return
        try:
            os.killpg(self.proc.pid, signal.SIGTERM)
            self.proc.wait(timeout=timeout_s)
        except ProcessLookupError:
            pass
        except subprocess.TimeoutExpired:
            os.killpg(self.proc.pid, signal.SIGKILL)
            self.proc.wait()
        self.proc = None
        stop_scope(self.unit)
        deadline = time.time() + timeout_s
        while self.server_pids() and time.time() < deadline:
            time.sleep(0.5)
        for pid in self.server_pids():
            try:
                os.kill(pid, signal.SIGKILL)
            except ProcessLookupError:
                pass

    def server_pids(self) -> list[int]:
        """PIDs of the server process (for profilers)."""
        out = subprocess.run(
            ["pgrep", "-f", self.pid_pattern()], capture_output=True, text=True
        ).stdout
        return [int(p) for p in out.split()]


@dataclass
class Ladybug4jServer(BoltProcessServer):
    """Ladybug4j Bolt server (Spring Boot `installDist`), serving one database read-only.

    Built from source by `scripts/build-ladybug4j.sh` (no published releases yet; javac output
    is CPU-independent). `home` holds `bin/ladybug4j-server`; `java_home` is a JDK 25.
    """

    home: Path
    java_home: Path
    db_path: Path
    log_file: Path
    options: dict[str, Any]  # ladybug4j.database.options.<key> (threads, memory_budget_bytes)
    jvm_options: list[str]
    bolt_port: int = 7688
    proc: subprocess.Popen | None = None
    unit: str = ""
    started_at: float = 0.0

    NAME = "ladybug4j-server"
    UNIT = "lb4j-ladybug4j"

    def __post_init__(self) -> None:
        if os.environ.get("LB4J_L4J_PORT"):
            self.bolt_port = int(os.environ["LB4J_L4J_PORT"])

    def command(self) -> list[str]:
        return [
            str(self.home / "bin" / "ladybug4j-server"),
            f"--ladybug4j.database.path={self.db_path}",
            f"--ladybug4j.bolt.port={self.bolt_port}",
            "--ladybug4j.bolt.host=127.0.0.1",
            "--ladybug4j.auth.mode=none",
            *(f"--ladybug4j.database.options.{k}={v}" for k, v in self.options.items()),
        ]

    def env(self) -> dict[str, str]:
        return {
            **os.environ,
            "JAVA_HOME": str(self.java_home),
            "JAVA_OPTS": " ".join(self.jvm_options),
        }

    def pid_pattern(self) -> str:
        return f"ladybug4j.bolt.port={self.bolt_port}"


@dataclass
class RelateServer(BoltProcessServer):
    """`relate serve --bolt` (published release binary) on the `relate` engine's database.

    Opened `--read-only` (frozen snapshot), like the embedded engine. Relate speaks Bolt
    4.4 / 5.4 only; the client offers 4.4. Its default 30 s statement budget is replaced
    by the suite timeout (+5 s, as for Neo4j) so the harness owns timeouts.
    """

    binary: Path
    db_path: Path
    log_file: Path
    extra_args: list[str]
    bolt_port: int = 7689
    query_timeout_s: int = 0
    proc: subprocess.Popen | None = None
    unit: str = ""
    started_at: float = 0.0

    NAME = "relate serve"
    UNIT = "lb4j-relate"

    def __post_init__(self) -> None:
        if os.environ.get("LB4J_RELATE_PORT"):
            self.bolt_port = int(os.environ["LB4J_RELATE_PORT"])

    def set_query_timeout(self, seconds: float) -> None:
        self.query_timeout_s = int(seconds + 0.999)

    def command(self) -> list[str]:
        return [
            str(self.binary),
            "serve",
            "--database",
            str(self.db_path),
            "--read-only",
            "--host",
            "127.0.0.1",
            "--bolt",
            str(self.bolt_port),
            "--auth",
            "none",
            "--query-timeout-secs",
            str(self.query_timeout_s),
            *self.extra_args,
        ]

    def pid_pattern(self) -> str:
        return f"relate serve --database {self.db_path} "


RELATE_URL = "https://github.com/relatedb/relate/releases/download/v{v}/{f}"


def relate_binary(version: str, servers_dir: Path) -> Path:
    """Published `relate` release binary (linux-amd64), checksum-verified."""
    d = servers_dir / f"relate-{version}"
    exe = d / "relate"
    if exe.exists():
        return exe
    d.mkdir(parents=True, exist_ok=True)
    for f in ("relate-linux-amd64", "SHA256SUMS"):
        subprocess.run(
            ["curl", "-fsSL", "--retry", "3", "-o", str(d / f), RELATE_URL.format(v=version, f=f)],
            check=True,
        )
    sums = dict(
        reversed(line.split())
        for line in (d / "SHA256SUMS").read_text().splitlines()
        if line and not line.startswith("#")
    )
    import hashlib

    digest = hashlib.sha256((d / "relate-linux-amd64").read_bytes()).hexdigest()
    if sums.get("relate-linux-amd64") != digest:
        raise RuntimeError("relate binary checksum mismatch")
    (d / "relate-linux-amd64").rename(exe)
    exe.chmod(0o755)
    return exe
