[[ -f ~/.bashrc ]] && . ~/.bashrc
. "$HOME/.cargo/env"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"


# Added by Antigravity CLI installer
export PATH="/Users/kaihang/.local/bin:$PATH"

# Vite+ bin (https://viteplus.dev)
. "/Users/kaihang/.config/vite-plus/env"
