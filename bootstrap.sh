#!/bin/bash
# Restore a freshly wiped Mac:
#   bash -c "$(curl -fsSL https://raw.githubusercontent.com/jbadeau/dotfiles/main/bootstrap.sh)"
set -euo pipefail

DOTFILES_DIR="$HOME/git/dotfiles"

# 1. Homebrew (also installs the Xcode Command Line Tools / git)
if ! command -v brew >/dev/null 2>&1 && [ ! -x /opt/homebrew/bin/brew ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

# 2. chezmoi
brew install chezmoi

# 3. Clone this repo and apply everything (asks name/email on first run)
chezmoi init --apply --source "$DOTFILES_DIR" jbadeau

echo
echo "==> Done. Remaining manual steps:"
echo "    - gh auth login"
echo "    - SSH key: restore it from 1Password (SSH agent) or run ssh-keygen -t ed25519"
echo "    - Log out and back in (macOS settings), then open a new terminal"
