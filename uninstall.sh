#!/usr/bin/env bash
set -euo pipefail

target="${XDG_CONFIG_HOME:-$HOME/.config}/void-orb-rice"
rm -rf "$target"
echo "Removed $target"
