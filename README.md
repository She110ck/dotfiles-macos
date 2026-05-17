# dotfiles-macos

macOS dotfiles stored as the XDG config directory.

## Layout

`~/.config` is a symlink to this repository:

```bash
~/.config -> ~/dotfiles-macos
```

App configs live at the repo root (`kitty/`, `ghostty/`, `yabai/`, …). Local-only paths are listed in [`.gitignore`](.gitignore).

## Setup

```bash
git clone https://github.com/YOUR_USER/dotfiles-macos.git ~/dotfiles-macos
cd ~/dotfiles-macos
./install.sh
```

Before `install.sh`, merge your existing `~/.config` into the clone if needed.

### Bootstrap files in `$HOME`

- `~/.zshenv` — sets `ZDOTDIR` and `GIT_CONFIG_GLOBAL`
- Copy [`examples/git/config.local.example`](examples/git/config.local.example) to `git/config.local`
- Copy [`examples/git/config.work.example`](examples/git/config.work.example) to `git/config.work`
- Copy [`examples/git/config.personal.example`](examples/git/config.personal.example) to `git/config.personal`

## Git config

- Committed: [`git/config`](git/config) — only `push.autoSetupRemote` and `include config.local`
- Local (ignored): [`git/config.local`](git/config.local) — `includeIf` rules for work and personal trees
- Local (ignored): `git/config.work`, `git/config.personal` — identities per directory tree

## Doom Emacs

Not included yet. When reinstalling, add `doom/` to the repo and clone Doom into `emacs/`; keep `emacs/.local/` in `.gitignore`.

## Adding a new app

1. Create `appname/` (or `starship.toml`) in the repo root.
2. If the app writes cache or secrets there, add a `.gitignore` entry.
