#!/bin/sh

set -e

# Generate SSH Keys
ssh-keygen -t ecdsa -b 384 -f $HOME/.ssh/github -C "github"

eval "$(ssh-agent -s)"

touch $HOME/.ssh/config # macOS

printf "Host github.com\n  AddKeysToAgent yes\n  UseKeychain yes\n  IdentityFile ~/.ssh/github\n" > $HOME/.ssh/config # macOS

ssh-add --apple-use-keychain $HOME/.ssh/github # macOS
ssh-add ~/.ssh/github # Linux

printf "Copy and paste the following public key to create a new SSH pair on github.com/settings/keys\n"
cat $HOME/.ssh/github.pub

read -n 1 -s -r -p "Press any key to continue . . ."
echo ""

ssh -T git@github.com

mkdir -p $HOME/Projects/
git clone git@github.com:xatticus/config.git $HOME/Projects/

echo "Updating package manager repositories..."
sudo pacman -Syu # Arch Linux
sudo apt update && sudo apt upgrade # Ubuntu

echo "Installing zsh..."
sudo pacman -S zsh # Arch Linux
sudo apt install zsh -y # Ubuntu
chsh -s $(which zsh) # Linux

printf "# .zshrc\n# This file is run each time an interactive shell is started\n\nPROMPT='%F{yellow}[%f%F{magenta}%n%f%F{yellow}@%f%F{cyan}macos%f%F{yellow}]%f %F{yellow}>%f '\n\n" > $HOME/.zshrc # macOS

printf "# .zshrc\n# This file is run each time an interactive shell is started\n\nPROMPT='%F{yellow}[%f%F{magenta}%n%f%F{yellow}@%f%F{cyan}arch%f%F{yellow}]%f %F{yellow}>%f '\n\n" > $HOME/.zshrc # Arch Linux

printf "# .zshrc\n# This file is run each time an interactive shell is started\n\nPROMPT='%F{yellow}[%f%F{magenta}%n%f%F{yellow}@%f%F{cyan}ubuntu%f%F{yellow}]%f %F{yellow}>%f '\n\n" > $HOME/.zshrc # Ubuntu

echo "Installing Homebrew"
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" # macOS
echo 'export PATH="$PATH:/opt/homebrew/bin"' >> $HOME/.zshrc # macOS

echo "Installing developer tools..."
xcode-select --install # macOS
sudo pacman -S base-devel # Arch Linux
sudo apt install build-essential # Ubuntu
sudo pacman -S git # Arch Linux
sudo apt install git # Ubuntu

echo "Installing ghostty"
brew install --cask ghostty # macOS
sudo pacman -S ghostty # Arch Linux
sudo apt install ghostty # Ubuntu

# Overwrite ghostty config files
mkdir -p $HOME/.config/ghostty
cp $HOME/Projects/config/ghostty/config $HOME/.config/ghostty/config

echo "Installing tmux..."
brew install tmux # macOS
sudo pacman -S tmux # Arch Linux
sudo apt install tmux # Ubuntu

# Overwrite tmux config files
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
cp $HOME/Projects/config/tmux/.tmux.conf $HOME/.tmux.conf

echo "Installing neovim..."
brew install neovim # macOS
brew install tree-sitter-cli # macOS
sudo pacman -S neovim # Arch Linux
sudo apt install neovim # Ubuntu

# Overwrite neovim config files
cp -r $HOME/Projects/config/nvim $HOME/.config

echo "Installing C/C++ tools..."
brew install cmake # macOS
brew install llvm # macOS
brew install lldb # macOS
echo 'export PATH="$PATH:'"$(brew --prefix llvm)"'/bin"' >> $HOME/.zshrc # macOS
sudo pacman -S clang # Arch Linux
sudo apt install clang-tools # Ubuntu
mkdir -p $HOME/.ccxx
git clone https://github.com/microsoft/vcpkg.git $HOME/.ccxx
cd $HOME/.ccxx/vcpkg && ./bootstrap-vcpkg.sh
echo 'export VCPKG_ROOT="$HOME/.ccxx/vcpkg"' >> $HOME/.zshrc
echo 'export PATH="$PATH:$VCPKG_ROOT"' >> $HOME/.zshrc

echo "Installing rust..."
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
rm -rf .tcshrc .bashrc .profile

echo "Installing go..."
brew install go # macOS
sudo pacman -S go # Arch Linux
sudo pacman -S gocode # Arch Linux
sudo apt install golang-go # Ubuntu

echo "Installing Firefox..."
brew install --cask firefox # macOS
sudo pacman -S firefox # Arch Linux
sudo apt install firefox # Ubuntu

# Add update-config.sh to PATH
echo 'export PATH="$PATH:$HOME/Projects/config"' >> $HOME/.zshrc

echo "Setup complete!"

