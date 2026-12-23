#!/bin/sh
# Sets up a firstmate checkout cloned from this fork with my preferences, in one step:
#   git clone https://github.com/stvnchng/firstmate.git && cd firstmate && personal/install.sh
#
# 1. Installs captain.md as data/captain.md, CLAUDE.md as ~/.claude/CLAUDE.md and brief-include.md as
#    config/brief-include.md (standing rules added to every worker's instructions). An existing file
#    is kept unless you pass --update, which saves it as <file>.bak-<time> before replacing it.
# 2. Points the checkout at upstream firstmate so /updatefirstmate keeps working: this fork's main
#    carries the personal/ folder on top of upstream, so a checkout that followed it could never
#    fast-forward to upstream. The fork stays reachable as the "personal" remote.
#
# Safe to run again. To refresh preferences later, from the checkout:
#   git fetch personal && git show personal/main:personal/install.sh | sh -s -- --update
set -eu

fork_url_pattern='stvnchng/firstmate'
upstream_url='https://github.com/kunchenguid/firstmate.git'

update=no
for argument in "$@"; do
  case $argument in
    --update) update=yes ;;
    *) echo "usage: personal/install.sh [--update]" >&2; exit 2 ;;
  esac
done

root=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "run this from inside the firstmate checkout" >&2; exit 1; }
cd "$root"

origin_url=$(git remote get-url origin 2>/dev/null || true)
personal_url=$(git remote get-url personal 2>/dev/null || true)

# Read the preference files from the working tree when they are there, otherwise from the fork.
if [ -f personal/captain.md ]; then
  source_ref=
elif [ -n "$personal_url" ]; then
  git fetch -q personal main
  source_ref=personal/main
else
  echo "no personal/ folder here and no \"personal\" remote to read it from" >&2
  exit 1
fi

read_source() {
  if [ -z "$source_ref" ]; then cat "personal/$1"; else git show "$source_ref:personal/$1"; fi
}

install_file() {
  source_name=$1
  target_file=$2
  staged=$(mktemp)
  read_source "$source_name" > "$staged"
  if [ -e "$target_file" ] && cmp -s "$staged" "$target_file"; then
    echo "up to date: $target_file"
  elif [ -e "$target_file" ] && [ "$update" = no ]; then
    echo "kept existing $target_file (differs; rerun with --update to replace it, keeping a backup)"
  else
    if [ -e "$target_file" ]; then
      backup="$target_file.bak-$(date +%Y%m%d%H%M%S)"
      cp "$target_file" "$backup"
      echo "backed up $target_file to $backup"
    fi
    mkdir -p "$(dirname "$target_file")"
    cp "$staged" "$target_file"
    echo "installed $target_file"
  fi
  rm -f "$staged"
}

install_file captain.md "$root/data/captain.md"
install_file CLAUDE.md "$HOME/.claude/CLAUDE.md"
install_file brief-include.md "$root/config/brief-include.md"

# Follow upstream for updates. Only a checkout still sitting exactly on the fork's main with no local
# changes is moved; anything else is left alone with a note.
case $origin_url in
  *"$fork_url_pattern"*)
    if [ -n "$personal_url" ]; then
      echo "both origin and personal point at the fork; fix the remotes by hand" >&2
      exit 1
    fi
    branch=$(git symbolic-ref --quiet --short HEAD || true)
    if [ "$branch" != main ] || [ -n "$(git status --porcelain)" ] || [ "$(git rev-parse HEAD)" != "$(git rev-parse origin/main)" ]; then
      echo "left the remotes alone: this checkout has its own changes or is not on the fork's main"
      exit 0
    fi
    git remote rename origin personal
    git remote add origin "$upstream_url"
    git fetch -q origin main
    git reset -q --hard origin/main
    git branch -q --set-upstream-to=origin/main main
    echo "now following upstream ($upstream_url) for updates; the fork is the \"personal\" remote"
    ;;
  *)
    echo "remotes unchanged (origin is $origin_url)"
    ;;
esac
