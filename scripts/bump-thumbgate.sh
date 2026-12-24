#!/usr/bin/env bash
# Point the Homebrew formula and the Scoop manifest at one ThumbGate release.
# Usage: scripts/bump-thumbgate.sh <version> <sha256>
set -euo pipefail
version="$1"; sha="$2"
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "bad version: $version" >&2; exit 1; }
[[ "$sha" =~ ^[0-9a-f]{64}$ ]] || { echo "bad sha256: $sha" >&2; exit 1; }
cd "$(dirname "$0")/.."
VERSION="$version" SHA="$sha" python3 - <<'PY'
import os, re
v, s = os.environ["VERSION"], os.environ["SHA"]
def sub(path, rules):
    with open(path, newline="") as f: text = f.read()
    for pattern, repl in rules:
        text, n = re.subn(pattern, repl, text)
        assert n == 1, f"{path}: {pattern} matched {n} times"
    with open(path, "w", newline="") as f: f.write(text)
sub("Formula/thumbgate.rb", [(r"thumbgate-\d+\.\d+\.\d+\.tgz", f"thumbgate-{v}.tgz"), (r'sha256 "[0-9a-f]{64}"', f'sha256 "{s}"')])
sub("bucket/thumbgate.json", [(r'"version": "[^"]+"', f'"version": "{v}"'), (r"thumbgate-\d+\.\d+\.\d+\.tgz", f"thumbgate-{v}.tgz"), (r'"hash": "[0-9a-f]{64}"', f'"hash": "{s}"')])
PY
