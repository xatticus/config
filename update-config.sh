#!/bin/sh

set -e

if [ -f "$HOME/.zshrc" ]; then
	cp $HOME/.zshrc $HOME/Projects/config/env/.zshrc
fi

if [ -f "$HOME/.zshenv" ]; then
	cp $HOME/.zshenv $HOME/Projects/config/env/.zshenv
fi

if [ -f "$HOME/.bashrc" ]; then
	cp $HOME/.bashrc $HOME/Projects/config/env/.bashrc
fi

if [ -f "$HOME/.config/ghostty/config" ]; then
	cp $HOME/.config/ghostty/config $HOME/Projects/config/ghostty/config
fi

if [ -f "$HOME/.tmux.conf" ]; then
	cp $HOME/.tmux.conf $HOME/Projects/config/tmux/.tmux.conf
fi

if [ -d "$HOME/.config/nvim" ]; then
	rm -rf $HOME/Projects/config/nvim
	cp -r $HOME/.config/nvim $HOME/Projects/config/
fi

cd $HOME/Projects/config
git pull
git add .
git commit -m "update"
git push -u origin main

