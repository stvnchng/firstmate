#!/bin/sh
# Copies these portable preferences into place on a new machine. Run from the root of this firstmate checkout.
# Existing files are never overwritten, so a machine's own preferences stay as they are.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/.." && pwd)

install_if_absent() {
  source_file=$1
  target_file=$2
  if [ -e "$target_file" ]; then
    echo "kept existing $target_file (compare with $source_file)"
    return
  fi
  mkdir -p "$(dirname "$target_file")"
  cp "$source_file" "$target_file"
  echo "installed $target_file"
}

install_if_absent "$here/captain.md" "$root/data/captain.md"
install_if_absent "$here/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
