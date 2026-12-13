#!/bin/bash

PROFILE_FILE="/sys/firmware/acpi/platform_profile"
CURRENT=$(cat "$PROFILE_FILE")

case "$CURRENT" in
    quiet)
        NEXT="balanced"
        MESSAGE="MODO EQUILIBRADO"
        ICON="preferences-system"
        PROGRESS="0.50"
        ;;
    balanced)
        NEXT="performance"
        MESSAGE="MODO DESEMPENHO"
        ICON="speedometer"
        PROGRESS="1.00"
        ;;
    performance)
        NEXT="quiet"
        MESSAGE="MODO SILENCIOSO"
        ICON="audio-volume-low"
        PROGRESS="0.15"
        ;;
    *)
        NEXT="balanced"
        MESSAGE="MODO EQUILIBRADO"
        ICON="preferences-system"
        PROGRESS="0.50"
        ;;
esac

if sudo -n /usr/local/bin/set-asus-profile "$NEXT"; then
    swayosd-client \
        --custom-message "$MESSAGE" \
        --custom-icon "$ICON" \
        --custom-progress "$PROGRESS" \
        --duration 2000
else
    notify-send "Modo térmico ASUS" "Não foi possível mudar o perfil"
fi
