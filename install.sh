#!/usr/bin/env bash
# Symlink dotfiles from this repo into $HOME. Existing files are backed up.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP="$HOME/.dotfiles_backup/$(date +%Y%m%d%H%M%S)"

# repo path -> target in $HOME
LINKS=(
  "bash/bashrc:.bashrc"
  "bash/bash_profile:.bash_profile"
  "bash/bash_logout:.bash_logout"
  "vim/vimrc:.vimrc"
  "git/gitconfig:.gitconfig"
)

for entry in "${LINKS[@]}"; do
  src="$DOTFILES/${entry%%:*}"
  dst="$HOME/${entry##*:}"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    echo "ok       $dst"
    continue
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mkdir -p "$BACKUP"
    mv "$dst" "$BACKUP/"
    echo "backup   $dst -> $BACKUP/"
  fi
  ln -s "$src" "$dst"
  echo "link     $dst -> $src"
done
