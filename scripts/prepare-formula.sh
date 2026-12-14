#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
# Run from the tap root. Generate a proposal locally without pushing or publishing.
set -euo pipefail

tag=${1:-}
[[ "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo 'Expected a stable vX.Y.Z tag' >&2; exit 1; }
repo=nico97118/git-ez
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
gh release view "$tag" --repo "$repo" --json isDraft,isPrerelease,publishedAt \
  --jq 'if .isDraft or .isPrerelease or (.publishedAt == null) then error("Expected a published stable release") else .publishedAt end'
gh release download "$tag" --repo "$repo" --dir "$work/dist"
python3 "${GIT_EZ_SOURCE:-../git-ez}/scripts/homebrew-formula.py" "$work/dist" --output "$work/Formula/git-ez.rb"
grep -Fxq "  version \"${tag#v}\"" "$work/Formula/git-ez.rb"
mkdir -p Formula
cp "$work/Formula/git-ez.rb" Formula/git-ez.rb
echo 'Review Formula/git-ez.rb and open a pull request.'
