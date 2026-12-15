# dotfiles

My macOS **and Linux** setup: shell, terminal, system monitor configs, editor and keyboard remaps. Everything in `~` that's listed below is a **symlink into this repo**, so editing a config edits the repo.

## Quick start (new machine)

```sh
git clone https://github.com/gnahiak2/dotfiles ~/dotfiles
~/dotfiles/install.sh          # symlink everything; existing files are backed up
~/dotfiles/install.sh --brew   # same, plus install everything in the Brewfile
```

`install.sh` detects macOS vs Linux. On Linux it skips the mac-only links (Karabiner, `.curlrc`), puts Ghostty at `~/.config/ghostty/config`, and `--brew` uses Linuxbrew with casks skipped (some mac-only formulae will fail, which is fine). Shell files use `$HOME` and have Homebrew fallbacks for both OSes.

Old files get moved to `~/.dotfiles-backup/<timestamp>/`. Then put your API keys in `~/.secrets` (see below) and open a new terminal.

## What's in here

| Path in repo | Links to | What it is |
|---|---|---|
| `.zshrc`, `.zshenv`, `.zprofile` | `~/` | zsh config: aliases, PATH, runs `hyfetch` on startup, `clear` re-runs it |
| `.bashrc`, `.bash_profile`, `.profile` | `~/` | bash equivalents (runs `fastfetch`) |
| `.gitconfig`, `.config/git/ignore` | `~/` | git identity and global ignore |
| `.curlrc`, `.hushlogin` | `~/` | curl defaults; silences the "last login" banner |
| `.config/fastfetch/` | `~/.config/` | fastfetch layout |
| `.config/btop/` | `~/.config/` | btop settings and themes |
| `.config/karabiner/` | `~/.config/` | Karabiner remaps, including the `f4-t3code` rule |
| `.config/zed/` | `~/.config/` | Zed settings and themes |
| `ghostty/config.ghostty` | `~/Library/Application Support/com.mitchellh.ghostty/` | Ghostty terminal config |
| `opencode/` | `~/.config/opencode/` | opencode config, `AGENTS.md`, `helios.ts` plugin (linked file by file) |
| `.colon3code/userdata/` | `~/.colon3code/userdata/` | colon3code settings, client settings, keybindings |
| `Brewfile` | n/a | all brew formulae, casks, taps, cargo and npm packages |

hyfetch has no config file of its own (it runs on defaults). If I ever run `hyfetch --config`, add the generated `~/.config/hyfetch.json` here and to the `LINKS` list in `install.sh`.

## Secrets

**Never commit keys or tokens.** They live in `~/.secrets` (gitignored, mode 600), and `.zshrc`/`.bashrc` source it:

```sh
# ~/.secrets
export COMMANDCODE_API_KEY="..."
export CLAUDE_CODE_OAUTH_TOKEN="..."
export COOLIFY_API_KEY="..."
```

### Encrypted secrets bundle

`secrets.tar.gz.age` holds the files listed in `secrets.list` (`~/.secrets`, opencode token/auth, `.npmrc`, `.wakatime.cfg`), encrypted with [age](https://github.com/FiloSottile/age) and a passphrase.

```sh
./secrets.sh encrypt          # re-bundle after changing a secret, then commit + push
./secrets.sh decrypt          # restore on a new machine (skips files that already exist)
./secrets.sh decrypt --force  # overwrite existing
```

Need `age` (`brew install age` / `apt install age`). **Use a long random passphrase and store it in a password manager.** If you lose it, the bundle is unrecoverable. Every pushed version stays in git history forever, so rotate the keys if the passphrase ever leaks. To include your SSH key, uncomment it in `secrets.list`.

Also needed on a new machine (restored by the bundle above): `~/.config/opencode/secrets/coolify-token` (opencode's `opencode.json` reads it).

Deliberately **not** in the repo: `.npmrc`, `.wakatime.cfg`, `gh/hosts.yml`, `.ssh`, opencode's `secrets/`, `service.json` (password), `auth.json` and `opencode.db`, colon3code's caches/scratch/db, shell history, the Zed prompts database, and tool state folders (`.claude`, `.cursor`, `.cargo`, `.nvm`, ...).

## Everyday reminders

- **Change a config:** just edit it in `~`, then `cd ~/dotfiles && git add -A && git commit -m "..." && git push`.
- **Add a new config file:** move it into the repo, add a `"repo/path:target/path"` line to `LINKS` in `install.sh`, run `./install.sh`.
- **Refresh the Brewfile** after installing or removing stuff: `brew bundle dump --force --file=~/dotfiles/Brewfile`
- **Before pushing**, a quick secret check: `grep -rnEI 'sk-|ghp_|gho_|_KEY=|_TOKEN=' ~/dotfiles --exclude-dir=.git`
- **`.claude`:** there's no personal config in it right now (only caches/history). To track one, create `~/.claude/CLAUDE.md` or `settings.json`, move it into the repo, and add it to `LINKS`.
- **Apps that rewrite configs** (colon3code, opencode, Karabiner, btop): if one replaces a symlink with a real file, `git status` won't show the change. Copy the new file into the repo *before* re-running `install.sh`, or it gets backed up and the old repo copy relinked.
- Karabiner or btop may rewrite their files. The symlink survives, but check `git status` to see what changed.
