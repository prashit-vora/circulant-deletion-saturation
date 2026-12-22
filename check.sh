#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for name in lower enumerate; do
  g++ -std=c++17 -O3 "$name.cpp" -o "$tmp/$name"
  "$tmp/$name" > "$tmp/$name.txt"
done
diff lower.txt "$tmp/lower.txt"
diff enumeration.txt "$tmp/enumerate.txt"
python3 verify.py > "$tmp/verified.txt"
python3 audit.py > "$tmp/audit.txt"
diff verified.txt "$tmp/verified.txt"
diff audit.txt "$tmp/audit.txt"
tail -1 "$tmp/lower.txt"
cat "$tmp/enumerate.txt" "$tmp/verified.txt" "$tmp/audit.txt"
