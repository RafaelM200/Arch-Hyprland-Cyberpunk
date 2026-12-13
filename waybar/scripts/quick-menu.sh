#!/bin/bash

choice=$(printf '%s\n' \
    '󰤨  Rede e Wi-Fi' \
    '󰍛  Monitor do sistema' \
    '󰉋  Gestor de ficheiros' \
    '󰒓  Configuração do Hyprland' \
    '󰌾  Bloquear sessão' \
    '󰕾  Áudio e brilho' \
    '󰂛  Silenciar / ativar notificações' \
    '󰎟  Limpar notificações visíveis' \
    '󰋼  Ver notificações recentes' \
    '󰗼  Cancelar' |
    wofi --dmenu --prompt "AÇÕES RÁPIDAS" --width 410 --height 400)

case "$choice" in
    *"Rede e Wi-Fi"*) kitty -e nmtui ;;
    *"Monitor do sistema"*) kitty -e btop ;;
    *"Gestor de ficheiros"*) thunar ;;
    *"Configuração do Hyprland"*) kitty -e nano ~/.config/hypr/hyprland.conf ;;
    *"Bloquear sessão"*) hyprlock ;;

    *"Áudio e brilho"*)
        while true; do
            action=$(printf '%s\n' \
                'Aumentar volume (+5%)' \
                'Diminuir volume (-5%)' \
                'Silenciar / ativar som' \
                'Silenciar / ativar microfone' \
                'Aumentar brilho (+5%)' \
                'Diminuir brilho (-5%)' \
                'Aumentar luz do teclado' \
                'Diminuir luz do teclado' \
                'Abrir controlo de áudio' \
                'Voltar ao menu principal' |
                wofi --dmenu --prompt "ÁUDIO E BRILHO" --width 410 --height 400)

            case "$action" in
                "Aumentar volume (+5%)") pactl set-sink-volume @DEFAULT_SINK@ +5% ;;
                "Diminuir volume (-5%)") pactl set-sink-volume @DEFAULT_SINK@ -5% ;;
                "Silenciar / ativar som") pactl set-sink-mute @DEFAULT_SINK@ toggle ;;
                "Silenciar / ativar microfone") pactl set-source-mute @DEFAULT_SOURCE@ toggle ;;
                "Aumentar brilho (+5%)") brightnessctl -d intel_backlight set +5% ;;
                "Diminuir brilho (-5%)") brightnessctl -d intel_backlight set 5%- ;;
                "Aumentar luz do teclado") brightnessctl -d asus::kbd_backlight set +1 ;;
                "Diminuir luz do teclado") brightnessctl -d asus::kbd_backlight set 1- ;;
                "Abrir controlo de áudio") pavucontrol ;;
                "Voltar ao menu principal") break ;;
                *) break ;;
            esac
        done
        ;;

    *"Silenciar / ativar notificações"*)
        if makoctl mode | grep -Fxq "do-not-disturb"; then
            makoctl mode -r do-not-disturb
            notify-send "Mako" "Notificações ativadas"
        else
            makoctl mode -a do-not-disturb
            notify-send "Mako" "Modo Não Incomodar ativado"
        fi
        ;;
    *"Limpar notificações visíveis"*)
        makoctl dismiss -a
        notify-send "Mako" "Notificações visíveis limpas"
        ;;
    *"Ver notificações recentes"*)
        kitty -e sh -c 'makoctl history; printf "\nPrima Enter para fechar."; read -r'
        ;;
    *) exit 0 ;;
esac
