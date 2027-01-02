#!/usr/bin/env bash
# Build Ladybug4j from source at the commit pinned in configs/engines/ladybug4j.toml
# into servers/ladybug4j/ (gitignored), then install its Python package into .venv.
#
# Ladybug4j has no published releases yet, so (by the operator's decision) it is built on
# the benchmark machine. javac output is CPU-independent bytecode -- no -march-style
# tuning is possible; the JIT optimizes at run time exactly as for Neo4j. The JDK is a
# published Temurin 25 release, checksum-verified. Everything is recorded in BUILD_INFO.
#
# Usage: scripts/build-ladybug4j.sh        (from the repo root; needs git, curl, uv)
# Re-run after `uv sync` (which removes the out-of-band ladybug4j package).
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "$ROOT"
COMMIT=$(sed -n 's/^commit = "\(.*\)"/\1/p' configs/engines/ladybug4j.toml)
DEST="$ROOT/servers/ladybug4j"
REPO=https://github.com/SemyonSinchenko/ladybug4j.git
mkdir -p "$DEST"

# --- JDK 25 (Temurin release from the Adoptium API, sha256-verified) -------------------
if [ ! -x "$DEST/jdk/bin/java" ]; then
  meta=$(curl -fsSL "https://api.adoptium.net/v3/assets/latest/25/hotspot?architecture=x64&image_type=jdk&os=linux&vendor=eclipse")
  url=$(python3 -c 'import json,sys; print(json.loads(sys.argv[1])[0]["binary"]["package"]["link"])' "$meta")
  sum=$(python3 -c 'import json,sys; print(json.loads(sys.argv[1])[0]["binary"]["package"]["checksum"])' "$meta")
  tmp=$(mktemp -d)
  curl -fsSL -o "$tmp/jdk.tar.gz" "$url"
  echo "$sum  $tmp/jdk.tar.gz" | sha256sum -c -
  mkdir -p "$DEST/jdk"
  tar -xzf "$tmp/jdk.tar.gz" -C "$DEST/jdk" --strip-components=1 --no-same-owner
  rm -rf "$tmp"
fi
export JAVA_HOME="$DEST/jdk"

# --- source at the pinned commit ------------------------------------------------------
SRC="$DEST/src"
if [ ! -d "$SRC/.git" ]; then
  git init -q "$SRC"
  git -C "$SRC" remote add origin "$REPO"
fi
git -C "$SRC" fetch -q --depth 1 origin "$COMMIT"
git -C "$SRC" checkout -q --force FETCH_HEAD
test "$(git -C "$SRC" rev-parse HEAD)" = "$COMMIT"
# Build from a pristine tree: outputs left by an earlier commit (e.g. generated kernel
# sources under */build) break an incremental Gradle build.
git -C "$SRC" clean -q -ffdx
# The regex engine (safere) is a submodule pinned by the commit; `ladybug` (the C++ engine,
# test fixtures only) is not needed for the build.
git -C "$SRC" submodule update -q --init --depth 1 safere

# --- build: Bolt server distribution + Python wheel (jar vendored) ---------------------
# `vendorPythonJar` puts this tree's jar into python/src/ladybug4j/jars; the wheel itself is
# plain hatchling, built with `uv build` (upstream's `pythonWheel` task needs its own
# pre-provisioned Python env for `pip wheel --no-build-isolation`).
(cd "$SRC" && ./gradlew --no-daemon -q :server:installDist vendorPythonJar)
rm -rf "$DEST/server"
cp -r "$SRC/server/build/install/ladybug4j-server" "$DEST/server"
rm -f "$DEST"/ladybug4j-*.whl
uv build -q --wheel -o "$DEST" "$SRC/python"

# --- Python package into the harness venv (JPype pinned as upstream pins it) -----------
uv pip install -q -p "$ROOT/.venv/bin/python" --no-deps --reinstall "$DEST"/ladybug4j-*.whl
uv pip install -q -p "$ROOT/.venv/bin/python" "JPype1==1.7.1"

{
  echo "commit=$COMMIT"
  echo "safere=$(git -C "$SRC/safere" rev-parse HEAD)"
  echo "built=$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "host=$(hostname)"
  echo "jdk=$("$JAVA_HOME/bin/java" -version 2>&1 | head -1)"
  echo "gradle=:server:installDist vendorPythonJar (defaults; no CPU-specific flags); wheel: uv build"
  echo "wheel=$(basename "$DEST"/ladybug4j-*.whl)"
} > "$DEST/BUILD_INFO"
cat "$DEST/BUILD_INFO"
