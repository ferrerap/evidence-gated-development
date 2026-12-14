#!/usr/bin/env sh
# Copy the four skills into your Claude Code personal skills folder.
# Stops if any of the four is already installed. With --force, moves the existing folders
# to a timestamped backup beside the skills folder first. Nothing else is changed.
#
#   sh install.sh [--force] [destination]
set -eu

force=0
dest="$HOME/.claude/skills"
for arg in "$@"; do
  case "$arg" in
    --force) force=1 ;;
    -*) echo "Unknown option: $arg" >&2; exit 2 ;;
    *) dest="$arg" ;;
  esac
done

source_dir="$(cd "$(dirname "$0")" && pwd)/skills"
names="repo-review feature inspect closeout"

existing=""
for n in $names; do
  if [ -e "$dest/$n" ]; then existing="$existing $n"; fi
done
if [ -n "$existing" ] && [ "$force" -ne 1 ]; then
  echo "Already installed in $dest:$existing"
  echo "Nothing was changed. Run again with --force to back those up and replace them."
  exit 1
fi

mkdir -p "$dest"
if [ -n "$existing" ]; then
  backup="$(dirname "$dest")/skills-backup-$(date +%Y%m%d-%H%M%S)"
  mkdir "$backup"
  for n in $existing; do mv "$dest/$n" "$backup/$n"; done
  echo "Backed up to $backup"
fi
for n in $names; do cp -R "$source_dir/$n" "$dest/$n"; done
echo "Installed $names into $dest"
echo "Start a new Claude Code session, then type /repo-review <repository>."
