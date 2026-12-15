# Prompt configuration (Converted from Bash PS1 to Zsh)
if [ "$USER" = "root" ]; then
    # Red prompt for root user: root@hostname:~/full/path#
    PROMPT='%F{red}%n@%m%f:%F{blue}%~%f%# '
else
    # Green prompt for regular users: user@hostname:~/full/path$
    PROMPT='%F{green}%n@%m%f:%F{blue}%~%f%# '
fi

# Run hyfetch if not inside Zed terminal
if [ -z "$ZED_TERM" ] && command -v fastfetch &> /dev/null; then
    hyfetch
fi

# Base paths
export PATH=$HOME/.local/bin:$PATH

# terminal-wakatime
export PATH="$HOME/.wakatime:$PATH"
eval "$(terminal-wakatime init)"
. "$HOME/.cargo/env"

# pnpm setup
case "$(uname)" in Darwin) export PNPM_HOME="$HOME/Library/pnpm" ;; *) export PNPM_HOME="$HOME/.local/share/pnpm" ;; esac
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

# Rust / ESP Toolchain paths
export PATH="$HOME/.rustup/toolchains/esp/xtensa-esp-elf/esp-16.1.0_20260609/xtensa-esp-elf/bin:$PATH"
export LIBCLANG_PATH="$HOME/.rustup/toolchains/esp/xtensa-esp32-elf-clang/esp-21.1.3_20260408/esp-clang/lib"

# CLI Aliases
alias oc='opencode'
alias homelab='ssh kaihang@ssh.gnahiak2.dev'
alias ls='ls -a -G'
alias clear='clear && hyfetch'
alias q="exit"

# Environment Variables
export MOLE_ENABLE_DISK_VERIFY=1
export HOMEBREW_CURLRC=1
export PATH="/opt/homebrew/opt/python/libexec/bin:$PATH"
export HOMEBREW_NO_ENV_HINTS=1
export EDITOR="nano"
export PATH="/opt/homebrew/bin:$PATH"
export TS_BASH_COMPACT=1     # compact git/pytest/cargo/gh/... outputs
export TS_BASH_REWRITE=1     # rewrite commands to denser variants
export DO_NOT_TRACK=1
export DISABLE_TELEMETRY=1
export T3CODE_TELEMETRY_ENABLED=false

# opencode
export PATH=$HOME/.opencode/bin:$PATH

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# karios
export PATH="$HOME/Library/Application Support/Kairos/bin:$PATH" 

# custom jokes and stuff
alias cheese='echo "let us cheese"'
alias iwanttocheese='echo "let us cheese"'
alias zrl='echo "i want to cheese"'

# Vite+ bin (https://viteplus.dev)
[ -f "$HOME/.config/vite-plus/env" ] && . "$HOME/.config/vite-plus/env"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Secrets (API keys/tokens) live outside the repo
[ -f ~/.secrets ] && source ~/.secrets
