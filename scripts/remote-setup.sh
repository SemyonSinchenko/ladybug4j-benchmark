#!/usr/bin/env bash
# Provision a fresh benchmark host (Ubuntu 24.04+, x86_64). Run as root from the repo root.
#
# Engines come from published releases only (PyPI wheels, Neo4j tarball, Relate release
# binary, DuckPGQ community extension). The ONLY thing compiled here is the harness's
# Bolt->Arrow bridge (native/bolt-arrow), with -C target-cpu=native, as AGENTS.md allows.
set -euo pipefail
cd "$(dirname "$0")/.."

export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq openjdk-21-jre-headless zstd xz-utils curl ca-certificates \
    build-essential pkg-config git tmux sysstat linux-tools-common >/dev/null

if ! command -v uv >/dev/null; then
    curl -LsSf https://astral.sh/uv/install.sh | env UV_INSTALL_DIR=/usr/local/bin sh
fi
if ! command -v cargo >/dev/null && [ ! -x "$HOME/.cargo/bin/cargo" ]; then
    curl --proto '=https' -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal
fi
export PATH="$HOME/.cargo/bin:$PATH"

# Bolt->Arrow bridge: built here with native CPU flags; record the flags for the report.
export RUSTFLAGS="-C target-cpu=native"
echo "$RUSTFLAGS ($(rustc --version))" > native/bolt-arrow/.build-rustflags
uv sync --all-extras --reinstall-package lb4j-bolt

# Benchmark-friendly host settings (documented in the run's env snapshot).
echo performance | tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor >/dev/null 2>&1 || true
sysctl -q vm.swappiness=1 || true
echo "setup done: $(uv run python -c 'import lb4j_bolt, ladybug, duckdb, lance_csr, relate; print("imports ok")')"
