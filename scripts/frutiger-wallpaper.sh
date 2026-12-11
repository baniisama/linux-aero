#!/bin/sh
flag="$HOME/.config/.frutiger-wp-done"
[ -e "$flag" ] && exit 0
sleep 6
plasma-apply-wallpaperimage /usr/share/wallpapers/FrutigerAero/contents/images/1920x1080.jpg && touch "$flag"
