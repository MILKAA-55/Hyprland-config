


Bleu
 · SH
#!/bin/sh
 
STYLE="$HOME/.config/hypr/scripts/bleu/bleu.css"
 
notifier() {
    notify-send -a "Bleu" "Bleu" "$1"
}
 
menu() {
    wofi --dmenu --prompt "$1" --style "$STYLE"
}
 
connectes() {
    bluetoothctl devices Connected | grep '^Device ' | cut -d ' ' -f 3- | sed 's/^/Device Connect! /'
}
 
choix=$({ connectes; printf 'Enable\nDisable\nScan!\n'; } | menu "MILKAA")
 
case "$choix" in
    Enable)
        rfkill unblock bluetooth
        if bluetoothctl power on >/dev/null; then
            notifier "Bluetooth enabled!"
        else
            notifier "Impossible to enable Bluetooth"
        fi
        ;;
 
    Disable)
        if bluetoothctl power off >/dev/null; then
            notifier "Bluetooth disabled"
        else
            notifier "Impossible to disable Bluetooth"
        fi
        ;;
 
    "Scan!")
        if ! bluetoothctl show | grep -q "Powered: yes"; then
            notifier "Bluetooth is off: choose Enable first"
            exit 1
        fi
 
        notifier "Scanning (8s)..."
        bluetoothctl --timeout 8 scan on >/dev/null
 
        liste=$(bluetoothctl devices | grep '^Device ' | cut -d ' ' -f 2-)
        if [ -z "$liste" ]; then
            notifier "No device found"
            exit 0
        fi
 
        appareil=$(echo "$liste" | menu "Devices")
        if [ -z "$appareil" ]; then
            exit 0
        fi
 
        mac=$(echo "$appareil" | cut -d ' ' -f 1)
        nom=$(echo "$appareil" | cut -d ' ' -f 2-)
 
        notifier "Connecting to $nom..."
        bluetoothctl pair "$mac" >/dev/null
        bluetoothctl trust "$mac" >/dev/null
 
        if bluetoothctl connect "$mac" >/dev/null; then
            notifier "Device Connect! $nom"
        else
            notifier "Connection error: $nom"
        fi
        ;;
esac
