if [ "$USER" = "root" ]; then
    # Red prompt for root user [root@hostname:~/full/path]#
    PS1='\[\033[01;31m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    # Green prompt for regular users [user@hostname:~/full/path]$
    PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
fi

if [ -z "$ZED_TERM" ] && command -v fastfetch &> /dev/null; then
    fastfetch
fi

export PATH=$HOME/.local/bin:$PATH

# terminal-wakatime setup
export PATH="$HOME/.wakatime:$PATH"
eval "$(terminal-wakatime init)"
. "$HOME/.cargo/env"

export HOMEBREW_NO_ENV_HINTS=1
export EDITOR="nano"
export PATH="/opt/homebrew/bin:$PATH"

# pnpm
case "$(uname)" in Darwin) export PNPM_HOME="$HOME/Library/pnpm" ;; *) export PNPM_HOME="$HOME/.local/share/pnpm" ;; esac
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end
export PATH="$HOME/.rustup/toolchains/esp/xtensa-esp-elf/esp-15.2.0_20250920/xtensa-esp-elf/bin:$PATH"
export LIBCLANG_PATH="$HOME/.rustup/toolchains/esp/xtensa-esp32-elf-clang/esp-20.1.1_20250829/esp-clang/lib"

# cli aliases
alias oc='opencode'
export CMD_ZDR=1
export MOLE_ENABLE_DISK_VERIFY=1


# Added by Antigravity CLI installer
export PATH="$HOME/.local/bin:$PATH"

# Vite+ bin (https://viteplus.dev)
[ -f "$HOME/.config/vite-plus/env" ] && . "$HOME/.config/vite-plus/env"

# Secrets (API keys/tokens) live outside the repo
[ -f ~/.secrets ] && source ~/.secrets
