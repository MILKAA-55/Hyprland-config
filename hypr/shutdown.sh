#!/bin/sh


hyprshutdown -t 'Bye...' --post-cmd 'shutdown -P 0'

# Make sure you have write 'chmod +x ~/.config/hypr/shutdown.sh'