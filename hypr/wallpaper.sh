#!/bin/bash

wallpaper="~/.config/wallpaper/boogy_man.jpg"
echo "$wallpaper"
for monitor in $(hyprctl monitors | grep 'Monitor' | awk '{ print $2 }'); do
    hyprctl hyprpaper preload "$wallpaper"
done

for monitor in $(hyprctl monitors | grep 'Monitor' | awk '{ print $2 }'); do
    hyprctl hyprpaper wallpaper "$monitor,$wallpaper"
done

