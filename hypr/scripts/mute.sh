#!/bin/bash
pamixer -t
if [ "$(pamixer --get-mute)" = "true" ]; then
    amixer -c 0 -q sset Master mute
else
    amixer -c 0 -q sset Master unmute
fi