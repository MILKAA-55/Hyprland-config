#!/bin/sh
 
STYLE="$HOME/.config/hypr/scripts/bleu/bleu.css"
 
notifier() {
    notify-send -a "Bleu" "Bleu" "$1"
}
 
menu() {
    wofi --dmenu --prompt "$1" --style "$STYLE"
}
 
allume() {
    bluetoothctl show | grep -q "Powered: yes"
}
 
choix=$(printf 'Enable\nDisable\nScan!\n' | menu "MILKAA")
 
case "$choix" in
    Enable)
        rfkill unblock bluetooth
        if bluetoothctl power on >/dev/null; then
            notifier "Bluetooth Enable!"
        else
            notifier "Impossible to enable the Bluetooth..."
        fi
        ;;
    Disable)
        if bluetoothctl power off >/dev/null; then
            notifier "Bluetooth disabled"
        else
            notifier "Impossible to disabled the Bluetooth"
        fi
        ;;
    "Scan!")
        if ! allume; then
            notifier "Bluetooth shutdown: first, choose Enable"
            exit 1
        fi
 
        notifier "Scan loading (8s)..."
        bluetoothctl --timeout 8 scan on >/dev/null
        resultScan=$(bluetoothctl devices | cut -d ' ' -f 2-)
 
        if [ -z "$resultScan" ]; then
            notifier "None appareil found"
            exit 0
        fi
 
        appareil=$(printf '%s\n' "$resultScan" | menu "Appareils")
        [ -z "$appareil" ] && exit 0
 
        mac=${appareil%% *}
        nom=${appareil#* }
        notifier "Connexion to $nom..."
 
        bluetoothctl pair "$mac" >/dev/null
        bluetoothctl trust "$mac" >/dev/null
 
        if bluetoothctl connect "$mac" >/dev/null; then
            notifier "Connect to $nom"
        else
            notifier "Error connexion to $nom"
        fi
        ;;
esac
