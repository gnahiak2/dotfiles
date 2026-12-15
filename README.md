# dotfiles

Shell, git, terminal and app configs (zsh/bash, hyfetch/fastfetch, btop, Ghostty, Zed, Karabiner).

```sh
git clone https://github.com/gnahiak2/dotfiles ~/dotfiles
~/dotfiles/install.sh          # symlink everything (backs up existing files)
~/dotfiles/install.sh --brew   # also install everything in the Brewfile
```

Secrets (API keys and tokens) are not in the repo. Put `export FOO=...` lines in `~/.secrets` (gitignored, mode 600), which `.zshrc`/`.bashrc` source.
