## Setup process for macos

### Install basic stuff in cli 
```bash
# comes with gcc, clang, git, swift, make
xcode-select --install

# homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv zsh)"

```

### Install Apps
```
# Generic Stuff
# font needs to restart mac to register font to be used
brew install --cask font-code-new-roman-nerd-font 

# Standard Apps
brew install --cask karabiner-elements
brew install --cask winc
brew install --cask alacritty
brew install --cask shottr
brew install --cask spotify
brew install --cask telegram



# cli apps
brew install macmon
brew install herdr
brew install neovim
brew install yazi
brew install fzf
brew install fastfetch
brew install uv
```


### MacOS configs
- Sound: turn off Alert Volume
- Appearance: Theme to Light
- Appearance: Theme/Color to Pink
- Accessibility: Turn on Reduce Motion
- Desktop & Dock: 
  - Auto hide and show Dock
  - click wallpaper to show desktop -> only in stage manager
  - dim widgets -> Never
  - Mission Control, turn off auto rearrange spaces
- Displays: 
  - More Space
  - audo adjust brightness -> Off
  - true tone -> Off
- Menu Bar:
  - auto hide -> Never
- Keyboard:
  - Press global key to do nothing
  - in keyboard shortcut use f1, f2.. as standard function keys-> On
- Battery: turn off slightly dim when on batt, and set charge to 80%