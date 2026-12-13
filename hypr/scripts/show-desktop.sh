#!/bin/bash

STATE="$HOME/.cache/hypr-hidden-windows"
mkdir -p "$HOME/.cache"

if [ -f "$STATE" ]; then
    while IFS=$'\t' read -r address workspace; do
        hyprctl dispatch movetoworkspacesilent "$workspace,address:$address" >/dev/null
    done < "$STATE"
    rm -f "$STATE"
else
    hyprctl -j clients | jq -r '
        .[] | select(.mapped == true and .workspace.id > 0)
        | [.address, .workspace.id] | @tsv
    ' > "$STATE"

    while IFS=$'\t' read -r address workspace; do
        hyprctl dispatch movetoworkspacesilent "special:minimizado,address:$address" >/dev/null
    done < "$STATE"
fi
