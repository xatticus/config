#!/bin/sh

set -e

cp $HOME/.zshrc $HOME/Projects/config/.zshrc
cp $HOME/.zshenv $HOME/Projects/config/.zshenv

cp $HOME/.bashrc $HOME/Projects/config/.bashrc

cp $HOME/.config/ghostty/config $HOME/Projects/config/ghostty/config

cp $HOME/.tmux.conf $HOME/Projects/config/tmux/.tmux.conf

rm -rf $HOME/Projects/config/nvim
cp -r $HOME/.config/nvim $HOME/Projects/config/

cd $HOME/Projects/config
git pull
git add .
git commit -m "update"
git push -u origin main

