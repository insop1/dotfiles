#!/bin/bash
set -euo pipefail
mkdir -p ~/dotfiles/.config/ ~/dotfiles/.local/share/color-schemes/

rsync -av --delete \
    ~/.config/{pipewire,easyeffects,fuzzel,hypr,kitty,mako,nvim,lvim,waybar,yazi,uwsm,niri,foot} \
    ~/dotfiles/.config/

rsync -av --delete ~/.local/share/color-schemes/ ~/dotfiles/.local/share/color-schemes/

echo "synced"
