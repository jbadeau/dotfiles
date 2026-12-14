# dotfiles

My Mac setup, managed with [chezmoi](https://www.chezmoi.io). No secrets are stored in this repo.

## Restore a wiped Mac

```sh
bash -c "$(curl -fsSL https://raw.githubusercontent.com/jbadeau/dotfiles/main/bootstrap.sh)"
```

This installs Homebrew and chezmoi, then clones this repo to `~/git/dotfiles` and applies it.
It asks for your name and email.

Then finish by hand (these are secrets, so they are never stored here):

1. `gh auth login`
2. SSH key: keep it in 1Password and turn on the 1Password SSH agent
   (1Password > Settings > Developer), or create a new one with `ssh-keygen -t ed25519 -C "<label>"`.
3. Lock the screen immediately on sleep (needs your password, so it can't be scripted):
   System Settings > Lock Screen > "Require password after screen saver begins or display is
   turned off" > **Immediately**, then quit Settings with ⌘Q. Check with `sysadminctl -screenLock status`.
4. Anything machine-specific or private for git (e.g. a work email) goes in `~/.gitconfig.local`,
   which `~/.gitconfig` includes but this repo never contains.
5. Log out and back in so the macOS settings take effect.

## What's in here

| Path | Becomes |
|---|---|
| `.chezmoidata/packages.yaml` | Homebrew formulae and casks (CLI tools and apps). Containers run on OrbStack, not Docker Desktop. |
| `dot_zshrc`, `dot_bashrc` | `~/.zshrc` (history, starship prompt, zoxide, fzf, eza/bat aliases), `~/.bashrc` |
| `dot_gitconfig.tmpl` | `~/.gitconfig` (settings, a few aliases; includes `~/.gitconfig.local`) |
| `empty_dot_hushlogin` | `~/.hushlogin` (hides the "Last login" line in new terminals) |
| `dot_homebrew/brew.env` | `~/.homebrew/brew.env`: Homebrew settings (no analytics, no hints) |
| `private_dot_config/git/ignore` | `~/.config/git/ignore` |
| `dot_zprofile` | `~/.zprofile` (puts Homebrew on PATH) |
| `private_dot_config/private_gh/private_config.yml` | `~/.config/gh/config.yml` (settings only; the login token lives in `hosts.yml`, which is not managed) |
| `private_dot_ssh/config` | `~/.ssh/config` (OrbStack include only; SSH keys are never in this repo) |
| `dot_claude/settings.json` | `~/.claude/settings.json` |
| `.chezmoiscripts/run_onchange_before_10-install-packages.sh.tmpl` | installs everything in `packages.yaml` |
| `.chezmoiscripts/run_onchange_after_20-macos-defaults.sh` | macOS settings (keyboard, typing, dialogs, Finder, screenshots, Terminal font); re-runs when edited |
| `.chezmoiscripts/run_onchange_after_30-default-apps.sh` | default apps (VLC for video), via `utiluti`; re-runs when edited |

**No secrets:** tokens, SSH keys and `.env` files never go in this repo. `.gitignore` blocks the common ones as a safety net.

## Day to day

```sh
chezmoi edit ~/.zshrc      # edit a managed file
chezmoi add ~/.some/file   # start managing a file
chezmoi diff               # preview changes
chezmoi apply              # apply changes
chezmoi update             # pull from GitHub and apply
```

- **New CLI tool or app:** add it under `brews:` or `casks:` in `.chezmoidata/packages.yaml`, then `chezmoi apply`.
- **Project tools** (runtimes, build tools) belong in each project's own `mise.toml`, not here.