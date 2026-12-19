#!/usr/bin/env bash
# Install the GitHub CLI (gh) from its official release into ~/.local/bin.
# Needs no sudo or package manager, and does not edit any shell rc file.

set -euo pipefail

DEST="$HOME/.local/bin"
mkdir -p "$DEST"

# Linux ships tar.gz, macOS ships zip.
case "$(uname -s)" in
  Linux)  plat=linux; ext=tar.gz ;;
  Darwin) plat=macOS; ext=zip ;;
  *) echo "Unsupported OS: $(uname -s)"; exit 1 ;;
esac
case "$(uname -m)" in
  x86_64|amd64)  arch=amd64 ;;
  aarch64|arm64) arch=arm64 ;;
  *) echo "Unsupported arch: $(uname -m)"; exit 1 ;;
esac

# Default to the latest release. Reading the redirect avoids the GitHub API rate limit.
if [[ -z "${version:-}" ]]; then
  latest="$(curl -fsSLo /dev/null -w '%{url_effective}' https://github.com/cli/cli/releases/latest)"
  version="${latest##*/v}"
fi

name="gh_${version}_${plat}_${arch}"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
curl -fsSL "https://github.com/cli/cli/releases/download/v$version/$name.$ext" -o "$tmp/$name.$ext"
if [[ "$ext" == zip ]]; then
  unzip -q "$tmp/$name.$ext" -d "$tmp"
else
  tar -xzf "$tmp/$name.$ext" -C "$tmp"
fi

# Remove first so a symlink from an older install is replaced, not written through.
rm -f "$DEST/gh"
install -m 0755 "$tmp/$name/bin/gh" "$DEST/gh"
"$DEST/gh" --version
