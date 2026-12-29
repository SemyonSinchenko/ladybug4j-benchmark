"""Environment snapshot recorded once per run (results/raw/<run>/run.json)."""

from __future__ import annotations

import os
import platform
import subprocess
from importlib.metadata import PackageNotFoundError, version
from pathlib import Path
from typing import Any


def _cmd(*args: str) -> str:
    try:
        return subprocess.run(args, capture_output=True, text=True, timeout=10).stdout.strip()
    except (OSError, subprocess.SubprocessError):
        return ""


def _cpu_model() -> str:
    try:
        for line in Path("/proc/cpuinfo").read_text().splitlines():
            if line.startswith("model name"):
                return line.split(":", 1)[1].strip()
    except OSError:
        pass
    return platform.processor()


def _mem_gib() -> float:
    try:
        kb = int(Path("/proc/meminfo").read_text().split()[1])
        return round(kb / 1024 / 1024, 1)
    except (OSError, ValueError, IndexError):
        return 0.0


def _imds(path: str) -> str:
    """EC2 instance metadata (IMDSv2), empty elsewhere."""
    tok = _cmd(
        "curl",
        "-s",
        "-m",
        "1",
        "-X",
        "PUT",
        "http://169.254.169.254/latest/api/token",
        "-H",
        "X-aws-ec2-metadata-token-ttl-seconds: 60",
    )
    if not tok:
        return ""
    return _cmd(
        "curl",
        "-s",
        "-m",
        "1",
        "-H",
        f"X-aws-ec2-metadata-token: {tok}",
        f"http://169.254.169.254/latest/meta-data/{path}",
    )


def snapshot(root: Path) -> dict[str, Any]:
    pkgs = {}
    for p in ("pyarrow", "duckdb", "ladybug", "lance-csr", "relate-db", "neug", "lb4j-bolt"):
        try:
            pkgs[p] = version(p)
        except PackageNotFoundError:
            pass
    return {
        "host": {
            "cpu": _cpu_model(),
            "cpus": os.cpu_count(),
            "mem_gib": _mem_gib(),
            "kernel": platform.release(),
            "os": _cmd("sh", "-c", ". /etc/os-release && echo $PRETTY_NAME"),
            "ec2_instance_type": _imds("instance-type"),
            "ec2_az": _imds("placement/availability-zone"),
        },
        "python": platform.python_version(),
        "java": _cmd("sh", "-c", "java -version 2>&1 | head -1"),
        "packages": pkgs,
        "git": {
            "sha": _cmd("git", "-C", str(root), "rev-parse", "HEAD"),
            "dirty": bool(
                _cmd("git", "-C", str(root), "status", "--porcelain", "--untracked-files=no")
            ),
        },
        "bolt_arrow_rustflags": (root / "native/bolt-arrow/.build-rustflags").read_text().strip()
        if (root / "native/bolt-arrow/.build-rustflags").exists()
        else "",
    }
