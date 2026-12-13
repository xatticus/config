#!/bin/sh

cp $HOME/.zshrc $HOME/Projects/config/.zshrc
cp $HOME/.zshenv $HOME/Projects/config/.zshenv

cp $HOME/.bashrc $HOME/Projects/config/.bashrc

cp $HOME/.config/ghostty/config $HOME/Projects/config/ghostty/config

cp $HOME/.tmux.conf $HOME/Projects/config/tmux/.tmux.conf

rm -rf $HOME/Projects/config/nvim
cp -r $HOME/.config/nvim $HOME/Projects/config/
