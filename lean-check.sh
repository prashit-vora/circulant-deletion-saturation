#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
lean --version
lean -o "$tmp/Reduction.olean" Reduction.lean
LEAN_PATH="$tmp" lean Lower.lean
