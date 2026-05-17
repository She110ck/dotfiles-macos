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

## Git config

- Committed: [`git/config`](git/config) (shared defaults + include)
- Local (ignored): `git/config.local` (name, email, signing key)

## Doom Emacs

Not included yet. When reinstalling, add `doom/` to the repo and clone Doom into `emacs/`; keep `emacs/.local/` in `.gitignore`.

## Adding a new app

1. Create `appname/` (or `starship.toml`) in the repo root.
2. If the app writes cache or secrets there, add a `.gitignore` entry.
