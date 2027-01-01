#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CACHE="$ROOT/.cache"
UPSTREAM="$CACHE/blood"
BLOOD_REF="${BLOOD_REF:-v0.0.30}"
BLOOD_VERSION="${BLOOD_REF#v}"

command -v git >/dev/null || { echo "git is required" >&2; exit 1; }
command -v clang >/dev/null || { echo "clang is required" >&2; exit 1; }
command -v rsync >/dev/null || { echo "rsync is required" >&2; exit 1; }

mkdir -p "$CACHE"
if [[ ! -d "$UPSTREAM/.git" ]]; then
  git clone --depth 1 --branch "$BLOOD_REF" https://github.com/anomalyco/blood.git "$UPSTREAM"
fi

if [[ ! -x "$HOME/.blood/bin/blood" ]] || ! "$HOME/.blood/bin/blood" --version 2>&1 | grep -Fq "$BLOOD_VERSION"; then
  (cd "$UPSTREAM" && sh tools/install/install.sh --version "$BLOOD_VERSION")
fi

export PATH="$HOME/.blood/bin:$PATH"
export BLOOD_CPU="${BLOOD_CPU:-generic}"

"$HOME/.blood/bin/blood" --version
BLOOD="$HOME/.blood/bin/blood" "$UPSTREAM/tools/ui-preview/build.sh" "$ROOT/src/dashboard.blood" "$ROOT/dist"
cp "$ROOT/web/index.html" "$ROOT/dist/index.html"

echo "Built NEXUS into $ROOT/dist"
