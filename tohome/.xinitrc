#!/bin/sh
export GTK_THEME=Breeze
export GTK2_RC_FILES="$HOME/.gtkrx-2.0"
export XDG_CURRENT_DESKTOP="dwm"
export QT_QPA_PLATFORMTHEME=gtk2
export QT_STYLE_OVERRIDE=Adwaita-dark
dunst &
picom &
(sleep 2 && unclutter -idle 2) & 
feh --bg-fill /home/lm/suckless/wallpaper.jpg &
while true; do
	BAT_CAP=$(cat /sys/class/power_supply/BAT1/capacity)
	BAT_STAT=$(cat /sys/class/power_supply/BAT1/status)
	DATE=$(date '+%H:%M %d/%m/%Y')
    xsetroot -name "$BAT_CAP% ($BAT_STAT) | $DATE"
    sleep 60
done &
exec dwm


