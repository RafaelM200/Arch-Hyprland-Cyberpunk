#!/bin/bash

STATE="$HOME/.config/hypr/touchpad-state"

if [ ! -f "$STATE" ]; then
    echo "on" > "$STATE"
fi

if [ "$(cat "$STATE")" = "on" ]; then
    hyprctl keyword "device[asue1306:00-04f3:3284-touchpad]:enabled" false
    echo "off" > "$STATE"
    notify-send "Touchpad" "Desativado"
else
    hyprctl keyword "device[asue1306:00-04f3:3284-touchpad]:enabled" true
    echo "on" > "$STATE"
    notify-send "Touchpad" "Ativado"
fi
