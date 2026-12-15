
for b in /opt/homebrew/bin/brew /home/linuxbrew/.linuxbrew/bin/brew /usr/local/bin/brew; do [ -x "$b" ] && eval "$($b shellenv zsh)" && break; done

export PATH=$HOME/.mcuxpressotools/cmake-3.30.0-macos10.10-universal/CMake.app/Contents/bin:${PATH}

export PATH=$HOME/.mcuxpressotools/ninja-1.13.2:${PATH}

export PATH=$HOME/.mcuxpressotools/dtc-1.6.1-macos:${PATH}

export PATH=$HOME/.mcuxpressotools/gn-mac-arm64-2239:${PATH}

export PATH=/opt/homebrew/opt/curl/bin:${PATH}


# Added by Antigravity CLI installer
export PATH="$HOME/.local/bin:$PATH"
