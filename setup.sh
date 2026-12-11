#!/bin/sh
cd "$(dirname "$0")" || exit 1
source ./config.sh

# macOS
echo "Setting macOS"
source $dotfiles_folder/.macos

# zsh
echo "Symlinking .zshrc file"
rm -rf $HOME/.zshrc
ln -s $dotfiles_folder/zsh/.zshrc $HOME/.zshrc
rm -rf $HOME/.zprofile
ln -s $dotfiles_folder/zsh/.zprofile $HOME/.zprofile

# Homebrew
echo "Installing Homebrew"
if ! command -v brew >/dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

brew update

echo "Installing Brew packages"
brew bundle --file=$dotfiles_folder/homebrew/Brewfile

# Git
echo "Symlinking .gitconfig file"
rm -rf $HOME/.gitconfig
ln -s $dotfiles_folder/git/.gitconfig $HOME/.gitconfig

echo "Symlinking .gitignore file"
rm -rf $HOME/.gitignore
ln -s $dotfiles_folder/git/.gitignore $HOME/.gitignore

# mise
echo "Symlinking mise config"
mkdir -p $HOME/.config/mise
rm -rf $HOME/.config/mise/config.toml
ln -s $dotfiles_folder/mise/config.toml $HOME/.config/mise/config.toml

echo "Installing mise tools"
/opt/homebrew/bin/mise install

# Hammerspoon
echo "Symlinking Hammerspoon config"
mkdir -p $HOME/.hammerspoon
rm -rf $HOME/.hammerspoon/init.lua
ln -s $dotfiles_folder/hammerspoon/init.lua $HOME/.hammerspoon/init.lua
