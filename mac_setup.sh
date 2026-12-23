#!/bin/bash
set -euo pipefail                      # stop on errors and unset variables
DOTFILES="$(cd "$(dirname "$0")" && pwd)"   # the folder this script is in

# install Homebrew only if it's missing
if [ ! -x /opt/homebrew/bin/brew ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"
brew bundle --file="$DOTFILES/Brewfile"

link() {
  src="$DOTFILES/$1"
  dest="$HOME/$1"
  # already linked: nothing to do
  if [ "$(readlink "$dest")" = "$src" ]; then return; fi
  mkdir -p "$(dirname "$dest")"
  # something else is there: keep it as a backup
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mv "$dest" "$dest.backup.$(date +%s)"
  fi
  ln -s "$src" "$dest"
  echo "linked $1"
}

link .zshrc
link .zprofile
lint .vimrc
link .config/nvim
link .config/yazi
link .config/alacritty
link .config/karabiner
link .config/herdr/config.toml

bash "$DOTFILES/.macos"
