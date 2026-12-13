#!/bin/sh

# Overwrite ~/.zshrc
cp env/.zshrc $HOME/.zshrc

# Overwrite ~/.zshenv
cp env/.zshenv $HOME/.zshenv

# Overwrite ~/.bashrc
cp env/.bashrc $HOME/.bashrc

echo "Updating package manager repositories..."
sudo pacman -Syu # Arch Linux
sudo apt update && sudo apt upgrade # Ubuntu

echo "Installing developer tools..."
xcode-select --install # macOS
sudo pacman -S base-devel # Arch Linux
sudo apt install build-essential # Ubuntu
sudo pacman -S git # Arch Linux
sudo apt install git # Ubuntu

echo "Installing Homebrew"
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

echo "Installing ghostty"
brew install --cask ghostty # macOS
sudo pacman -S ghostty # Arch Linux
sudo apt install ghostty # Ubuntu

# Overwrite ghostty config files
mkdir -p $HOME/.config/ghostty
cp ghostty/config $HOME/.config/ghostty/config

echo "Installing tmux..."
brew install tmux # macOS
sudo pacman -S tmux # Arch Linux
sudo apt install tmux # Ubuntu

# Overwrite tmux config files
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
cp tmux/.tmux.conf $HOME/.tmux.conf

echo "Installing neovim..."
brew install neovim # macOS
brew install tree-sitter-cli # macOS
sudo pacman -S neovim # Arch Linux
sudo apt install neovim # Ubuntu

# Overwrite neovim config files
cp -r nvim $HOME/.config

echo "Installing Firefox..."
brew install --cask firefox # macOS
sudo pacman -S firefox # Arch Linux
sudo apt install firefox # Ubuntu

echo "Setup complete!"

