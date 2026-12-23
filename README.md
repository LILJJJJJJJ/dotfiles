# dotfiles

Personal shell, editor and terminal configs.

## Structure

```
.dotfiles/
|-- .config/
|   |-- alacritty/     # terminal
|   |-- herdr/         # agent multiplexer
|   |-- karabiner/     # key remapping (macOS)
|   |-- nvim/          # editor
|   +-- yazi/          # file manager
|-- .gitignore         # keeps app-generated files out
|-- .zshrc             # shell config
|-- .zprofile          # Homebrew path (macOS)
|-- .macos             # system preferences (macOS)
|-- Brewfile           # packages and apps (macOS)
|-- mac_setup.sh       # setup script (macOS)
+-- README.md
```

## Setup

### macOS

```sh
xcode-select --install    # provides git; wait for it to finish
git clone https://github.com/<your-username>/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./mac_setup.sh
```

#### Optional: set up pushing

```sh
git config --global user.name "Your Name"
git config --global user.email "you@example.com"

ssh-keygen -t ed25519 -C "you@example.com"
pbcopy < ~/.ssh/id_ed25519.pub   # add at GitHub → Settings → SSH and GPG keys

git -C ~/.dotfiles remote set-url origin git@github.com:<your-username>/dotfiles.git
ssh -T git@github.com            # test the connection
```
Then install [Alacritty](https://github.com/alacritty/alacritty/releases), grant any permissions macOS asks for, and restart.

### Linux

No setup script yet. Install `zsh`, `git`, `neovim`, `yazi`, `fzf`, `fastfetch` and any other tools you use, clone the repo to `~/.dotfiles`, then link what you need:

```sh
mkdir -p ~/.config
ln -s ~/.dotfiles/.zshrc ~/.zshrc
ln -s ~/.dotfiles/.config/nvim ~/.config/nvim
```
