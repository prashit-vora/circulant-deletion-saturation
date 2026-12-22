#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export LEAN_PATH="$tmp"
lean -o "$tmp/Reduction.olean" Reduction.lean
lean -o "$tmp/Lower.olean" Lower.lean
lean Bridge.lean
