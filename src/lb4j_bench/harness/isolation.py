"""Resource isolation via transient systemd scopes (cgroup v2).

A limits profile (configs/limits/<name>.toml) becomes `systemd-run --scope -p ...`
around the engine process: the worker for embedded engines, the server JVM for
server engines. Without systemd (e.g. a dev container) commands run unwrapped and
the run records `isolation = "none"`.
"""

from __future__ import annotations

import itertools
import os
import shutil
import subprocess
import tomllib
from dataclasses import dataclass, field
from pathlib import Path

_PROPS = {
    "memory_max": "MemoryMax",
    "memory_swap_max": "MemorySwapMax",
    "memory_high": "MemoryHigh",
    "cpu_quota": "CPUQuota",
    "allowed_cpus": "AllowedCPUs",
}


@dataclass(frozen=True)
class Limits:
    name: str = "none"
    props: dict[str, str] = field(default_factory=dict)  # systemd property -> value

    @staticmethod
    def load(name: str, configs: Path) -> Limits:
        if name == "none":
            return Limits()
        raw = tomllib.loads((configs / "limits" / f"{name}.toml").read_text())
        props = {_PROPS[k]: str(v) for k, v in raw.items() if k in _PROPS}
        return Limits(name, props)


def systemd_available() -> bool:
    if not shutil.which("systemd-run") or not Path("/run/systemd/system").exists():
        return False
    return (
        subprocess.run(
            ["systemd-run", "--scope", "--quiet", "true"], capture_output=True
        ).returncode
        == 0
    )


def wrap(cmd: list[str], limits: Limits, unit: str | None = None) -> list[str]:
    """Return `cmd` wrapped in a systemd scope carrying `limits` (no-op without limits)."""
    if not limits.props:
        return cmd
    if not systemd_available():
        raise RuntimeError(
            f"limits profile {limits.name!r} needs systemd-run (cgroup v2); not available here"
        )
    out = ["systemd-run", "--scope", "--quiet", "--collect"]
    if unit:
        out += ["--unit", unit]
    for k, v in limits.props.items():
        out += ["-p", f"{k}={v}"]
    return out + ["--", *cmd]


_unit_seq = itertools.count()


def unique_unit(prefix: str) -> str:
    """A fresh scope name per launch: reusing one fails while the old scope still holds
    processes ("Unit ... was already loaded")."""
    return f"{prefix}-{os.getpid()}-{next(_unit_seq)}"


def stop_scope(unit: str) -> None:
    """Kill everything left in scope `unit` (no-op without systemd / unit gone)."""
    if unit and shutil.which("systemctl"):
        subprocess.run(["systemctl", "stop", f"{unit}.scope"], capture_output=True, timeout=120)


def oom_killed(unit: str, since: float) -> bool:
    """True if the kernel log shows a cgroup OOM kill in scope `unit` since `since` (epoch s).

    Needed for servers: the process we hold (e.g. Neo4j's bootloader) is not the one the
    kernel kills, so its exit code does not tell. Returns False if the log is unreadable.
    """
    try:
        out = subprocess.run(
            ["journalctl", "-k", "-o", "cat", "--no-pager", f"--since=@{int(since)}"],
            capture_output=True,
            text=True,
            timeout=30,
        ).stdout
    except (OSError, subprocess.SubprocessError):
        return False
    scope = f"{unit}.scope"
    return any("oom-kill" in line and scope in line for line in out.splitlines())


def drop_caches() -> bool:
    """Drop the OS page cache (needs root). Returns False if not permitted."""
    try:
        os.sync()
        Path("/proc/sys/vm/drop_caches").write_text("3\n")
        return True
    except OSError:
        return False
