#!/bin/bash

scrDir="$HOME/.config/hypr/scripts"

chosen=$(printf "  Lock\n  Logout\n  Suspend\n  Reboot\n  Shutdown" | rofi -dmenu \
  -p "Power" \
  -theme ~/.config/rofi/powermenu.rasi)

case "$chosen" in
"  Lock")
  swaylock -f -i ~/Pictures/wallpaper/wallhaven-qrgqyq.jpg
  ;;

"  Logout")
  if pgrep -x uwsm >/dev/null; then
    uwsm stop
  elif command -v hyprctl >/dev/null; then
    hyprctl dispatch exit
  else
    swaymsg exit
  fi
  ;;

"  Suspend")
  systemctl suspend
  ;;

"  Reboot")
  if [ -x "$scrDir/graceful-reboot" ]; then
    "$scrDir/graceful-reboot"
  else
    systemctl reboot
  fi
  ;;

"  Shutdown")
  if [ -x "$scrDir/graceful-shutdown" ]; then
    "$scrDir/graceful-shutdown"
  else
    systemctl poweroff
  fi
  ;;
esac
