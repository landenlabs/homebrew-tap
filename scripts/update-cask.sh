#!/bin/bash
# Copyright (c) 2026 LanDen Labs - Dennis Lang
#
# Point a cask at a published GitHub release: sets `version` and `sha256`
# from the release's <App>-v<version>.dmg.sha256 asset (uploaded by the app
# repo's release workflow), so the hash always matches what CI built.
# For command-line tool casks (a `pkg` stanza) the release has no .sha256
# asset, so the <cask>-<version>-macos.pkg is downloaded and hashed.
#
# Usage:  scripts/update-cask.sh <cask> [version]
#   cask     mac-net-tool | mac-widget-battery | mac-widget-perf | mac-widget-time | mac-widget-timer
#            lldu | lldupdir | llrename | llreplace
#   version  e.g. 6.11.30 (default: the repo's latest GitHub release)
set -euo pipefail
cd "$(dirname "$0")/.."

CASK="${1:?usage: $0 <cask> [version]}"
FILE="Casks/$CASK.rb"
[ -f "$FILE" ] || { echo "no such cask: $FILE" >&2; exit 1; }

REPO="landenlabs/$CASK"
if [ -n "${2:-}" ]; then
    VERSION="${2#v}"
else
    VERSION=$(gh release view -R "$REPO" --json tagName -q .tagName)
    VERSION="${VERSION#v}"
fi

if grep -q '^  pkg "' "$FILE"; then
    # Command-line tool casks (ll*): <cask>-<version>-macos.pkg, no .sha256 asset - hash the download.
    ASSET="$CASK-$VERSION-macos.pkg"
    SHA_URL="https://github.com/$REPO/releases/download/v$VERSION/$ASSET"
    SHA=$(curl -fsSL "$SHA_URL" | shasum -a 256 | cut -d' ' -f1)
else
    # App casks (mac-widget-*): <App>-v<version>.dmg with a published .sha256 asset.
    APP=$(sed -n 's/^ *app "\(.*\)\.app"$/\1/p' "$FILE")
    ASSET="$APP-v$VERSION.dmg"
    SHA_URL="https://github.com/$REPO/releases/download/v$VERSION/$ASSET.sha256"
    SHA=$(curl -fsSL "$SHA_URL" | cut -d' ' -f1)
fi
[[ "$SHA" =~ ^[0-9a-f]{64}$ ]] || { echo "bad sha256 from $SHA_URL: '$SHA'" >&2; exit 1; }

sed -i '' -E \
    -e "s/^  version \".*\"/  version \"$VERSION\"/" \
    -e "s/^  sha256 \".*\"/  sha256 \"$SHA\"/" \
    "$FILE"

echo "$CASK -> $VERSION ($SHA)"
git diff --stat -- "$FILE" 2>/dev/null || true
