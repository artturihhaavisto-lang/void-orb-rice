#!/usr/bin/env bash
set -euo pipefail

src_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
target="${XDG_CONFIG_HOME:-$HOME/.config}/void-orb-rice"

mkdir -p "$target"
cp -a "$src_dir/quickshell" "$target/"
cp -a "$src_dir/hypr" "$target/"

cat <<EOF
Installed Void Orb Rice into:
  $target

Preview:
  qs -p "$target/quickshell" --no-duplicate

Optional Hyprland include:
  source = $target/hypr/void-orb.conf
EOF
