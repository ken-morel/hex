#!/usr/bin/env bash

set -euo pipefail

cp -pr "$IN/@src"/. .

export RUSTUP_HOME="$PWD/.rustup"
export RUSTUP_TOOLCHAIN="1.100"

if [[ "$WEFT_PIPELINE" == *"fetch"* ]]; then
    rustup toolchain install $RUSTUP_TOOLCHAIN --profile minimal
    cargo fetch
else
    cargo build --release --offline
    cp -pr target/release/hex "$OUT/build/"
fi
