#!/usr/bin/env bash

set -euo pipefail

cp -r "$IN/@src"/. .

export RUSTUP_HOME="$PWD/.rustup"
export RUSTUP_TOOLCHAIN="nightly"

cargo test --offline -- --nocapture
