#!/usr/bin/env bash
# Symlink dotfiles into $HOME. Existing files are moved to ~/.dotfiles-backup/<timestamp>.
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

# repo path -> target path
LINKS=(
  ".zshrc:$HOME/.zshrc"
  ".zshenv:$HOME/.zshenv"
  ".zprofile:$HOME/.zprofile"
  ".bashrc:$HOME/.bashrc"
  ".bash_profile:$HOME/.bash_profile"
  ".profile:$HOME/.profile"
  ".gitconfig:$HOME/.gitconfig"
  ".curlrc:$HOME/.curlrc"
  ".hushlogin:$HOME/.hushlogin"
  ".config/btop:$HOME/.config/btop"
  ".config/fastfetch:$HOME/.config/fastfetch"
  ".config/git/ignore:$HOME/.config/git/ignore"
  ".config/karabiner/karabiner.json:$HOME/.config/karabiner/karabiner.json"
  ".config/karabiner/assets/complex_modifications:$HOME/.config/karabiner/assets/complex_modifications"
  ".config/zed/settings.json:$HOME/.config/zed/settings.json"
  ".config/zed/themes:$HOME/.config/zed/themes"
  "ghostty/config.ghostty:$HOME/Library/Application Support/com.mitchellh.ghostty/config.ghostty"
)

for pair in "${LINKS[@]}"; do
  src="$DIR/${pair%%:*}"; dst="${pair#*:}"
  [ -e "$src" ] || { echo "skip (missing in repo): $src"; continue; }
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then echo "ok:     $dst"; continue; fi
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mkdir -p "$BACKUP"; mv "$dst" "$BACKUP/$(echo "$dst" | tr '/' '_')"; echo "backup: $dst"
  fi
  ln -s "$src" "$dst"; echo "link:   $dst"
done

[ -f "$HOME/.secrets" ] || { touch "$HOME/.secrets"; chmod 600 "$HOME/.secrets"; echo "created empty ~/.secrets: add your API keys there"; }

if [ "${1:-}" = "--brew" ] && command -v brew >/dev/null; then brew bundle --file="$DIR/Brewfile"; fi
