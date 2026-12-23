#!/bin/bash
choice=$(printf "󰖩\n󰂯\n󰜉\n󰐥" | rofi -dmenu -theme ~/.config/rofi/menu.rasi)

case "$choice" in
  "󰖩") foot -e nmtui ;;
  "󰂯") ~/.config/hypr/scripts/waybar-reload.sh ;;
  "󰜉") systemctl reboot ;;
  "󰐥") ~/.config/hypr/shutdown.sh ;;
esac