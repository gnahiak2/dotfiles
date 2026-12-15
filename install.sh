#!/usr/bin/env bash
# Symlink dotfiles into $HOME (macOS + Linux). Existing files are moved to ~/.dotfiles-backup/<timestamp>.
#   ./install.sh          symlink only
#   ./install.sh --brew   also install packages from the Brewfile (Linux: casks skipped)
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
case "$(uname)" in Darwin) OS=mac ;; *) OS=linux ;; esac

# "os|repo path:target path"  (os = all | mac | linux)
LINKS=(
  "all|.zshrc:$HOME/.zshrc"
  "all|.zshenv:$HOME/.zshenv"
  "all|.zprofile:$HOME/.zprofile"
  "all|.bashrc:$HOME/.bashrc"
  "all|.bash_profile:$HOME/.bash_profile"
  "all|.profile:$HOME/.profile"
  "all|.gitconfig:$HOME/.gitconfig"
  "all|.hushlogin:$HOME/.hushlogin"
  "mac|.curlrc:$HOME/.curlrc"   # points at a macOS cert path
  "all|.config/btop:$HOME/.config/btop"
  "all|.config/fastfetch:$HOME/.config/fastfetch"
  "all|.config/git/ignore:$HOME/.config/git/ignore"
  "all|.config/zed/settings.json:$HOME/.config/zed/settings.json"
  "all|.config/zed/themes:$HOME/.config/zed/themes"
  "mac|.config/karabiner/karabiner.json:$HOME/.config/karabiner/karabiner.json"
  "mac|.config/karabiner/assets/complex_modifications:$HOME/.config/karabiner/assets/complex_modifications"
  "mac|ghostty/config.ghostty:$HOME/Library/Application Support/com.mitchellh.ghostty/config.ghostty"
  "linux|ghostty/config.ghostty:$HOME/.config/ghostty/config"
  # opencode: linked file by file so secrets/ and service.json stay local
  "all|opencode/opencode.json:$HOME/.config/opencode/opencode.json"
  "all|opencode/AGENTS.md:$HOME/.config/opencode/AGENTS.md"
  "all|opencode/plugins/helios.ts:$HOME/.config/opencode/plugins/helios.ts"
  # colon3code: only the settings files, not the 169M of caches/db
  "all|.colon3code/userdata/settings.json:$HOME/.colon3code/userdata/settings.json"
  "all|.colon3code/userdata/client-settings.json:$HOME/.colon3code/userdata/client-settings.json"
  "all|.colon3code/userdata/keybindings.json:$HOME/.colon3code/userdata/keybindings.json"
)

for entry in "${LINKS[@]}"; do
  want="${entry%%|*}"; pair="${entry#*|}"
  [ "$want" = all ] || [ "$want" = "$OS" ] || continue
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
echo "reminder: opencode needs ~/.config/opencode/secrets/coolify-token (not in repo)"

if [ "${1:-}" = "--brew" ]; then
  command -v brew >/dev/null || { echo "brew not found; install Homebrew first"; exit 1; }
  if [ "$OS" = mac ]; then brew bundle --file="$DIR/Brewfile"
  else T="$(mktemp -d)"; grep -v '^cask ' "$DIR/Brewfile" > "$T/Brewfile"; brew bundle --file="$T/Brewfile" || echo "some mac-only packages failed; that's expected on Linux"; fi
fi
