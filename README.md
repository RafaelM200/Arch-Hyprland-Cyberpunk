# Arch Linux + Hyprland, tema cyberpunk

As minhas configurações de um ambiente de trabalho **Arch Linux** com **Hyprland**, num tema cyberpunk (cyan e rosa neon sobre fundo escuro), feitas para um portátil **ASUS**. Funciona bem em conjunto com o [CyberCore](https://github.com/RafaelM200/cybercore).

## Capturas de ecrã

### Ambiente de trabalho
![Desktop](Imagens/captura-desktop.png)

### Com o Firefox
![Firefox](Imagens/captura-firefox.png)

### Com o terminal
![Terminal](Imagens/captura-terminal.png)

### Ecrã de bloqueio
![Bloqueio](Imagens/captura-bloqueio.png)

### Ecrã de login
![Login](Imagens/captura-login.png)

## O que inclui

| Pasta | Conteúdo |
| --- | --- |
| `hypr/` | `hyprland.conf` (atalhos, animações, desfoque, fundo animado), `hyprlock.conf` (ecrã de bloqueio) e scripts |
| `hypr/scripts/` | `show-desktop.sh` (mostrar o ambiente de trabalho), `toggle-touchpad.sh` (ligar/desligar o touchpad), `toggle-profile.sh` (alternar o perfil térmico ASUS) |
| `waybar/` | Barra superior (`config.jsonc`, `style.css`) e o menu de ações rápidas (`scripts/quick-menu.sh`) |
| `kitty/` | Tema do terminal Kitty |
| `asus/` | `set-asus-profile` (muda o perfil térmico) e um exemplo de regra `sudoers` |

## Atalhos principais

| Atalho | Ação |
| --- | --- |
| `Super + Enter` | Abrir o terminal (Kitty) |
| `Super + D` | Lançador de aplicações (Wofi) |
| `Super + E` | Gestor de ficheiros (Thunar) |
| `Super + Q` | Fechar a janela ativa |
| `Alt + Tab` | Alternar entre janelas |
| `Super + ←` / `→` | Mover o foco entre janelas |
| `Super + M` | Mostrar o ambiente de trabalho / restaurar as janelas |
| `Super + C` | Abrir o CyberCore |
| `Fn + F6` (`XF86TouchpadToggle`) | Ligar ou desligar o touchpad |
| Volume, brilho e microfone | Teclas multimédia, com indicador no ecrã (SwayOSD) |

## Requisitos

- Arch Linux com Hyprland
- Barra e ecrã: `waybar`, `hyprlock`, `swayidle`, `mako`, `swayosd`, `wofi`, `mpvpaper`
- Aplicações: `kitty`, `thunar`, `btop`, `yad`, `pavucontrol`, `networkmanager` (`nmtui`), `upower`
- Utilitários: `jq`, `brightnessctl`, `libnotify`, `libpulse` (`pactl`)
- Tipo de letra: **JetBrainsMono Nerd Font**
- Cursor (opcional): [Bibata](https://github.com/ful1e5/Bibata_Cursor), tema *Modern Classic*

Alguns pacotes estão no AUR (por exemplo `mpvpaper` e o tema Bibata). Confirma os nomes com `pacman -Ss` ou o teu auxiliar de AUR.

## Instalação

Faz primeiro uma cópia das tuas configurações atuais:

```bash
cp -r ~/.config/hypr ~/.config/hypr.bak
cp -r ~/.config/waybar ~/.config/waybar.bak
cp -r ~/.config/kitty ~/.config/kitty.bak
```

Depois copia as configurações:

```bash
git clone https://github.com/RafaelM200/arch-hyprland-cyberpunk.git
cd arch-hyprland-cyberpunk
mkdir -p ~/.config/hypr ~/.config/waybar ~/.config/kitty
cp -r hypr/* ~/.config/hypr/
cp -r waybar/* ~/.config/waybar/
cp -r kitty/* ~/.config/kitty/
chmod +x ~/.config/hypr/scripts/*.sh ~/.config/waybar/scripts/quick-menu.sh
```

## Adaptar ao teu computador

Algumas linhas dependem do hardware e do ambiente:

- **Nome (ecrã de bloqueio):** em `hypr/hyprlock.conf`, troca `NOME` e `APELIDO` pelos teus.
- **Fundo animado:** `hyprland.conf` usa o `mpvpaper` com o ficheiro `~/Pictures/wallpaper.mp4`, no ecrã `eDP-1`. Coloca lá um vídeo teu (o vídeo não está incluído) ou apaga essa linha. O nome do ecrã vê-se com `hyprctl monitors`.
- **Layout do teclado:** está `pt`. Altera em `input { kb_layout = ... }`.
- **Touchpad:** `toggle-touchpad.sh` usa o nome de dispositivo `asue1306:00-04f3:3284-touchpad`. O teu aparece em `hyprctl devices`.
- **Brilho:** usa `intel_backlight` e, para o teclado, `asus::kbd_backlight`. Vê os teus com `brightnessctl --list`.
- **SwayOSD:** `hyprland.conf` carrega `~/.config/swayosd/config.toml` e `style.css`, que **não** estão neste repositório. Cria os teus ou remove os argumentos.

## Perfil térmico ASUS

`toggle-profile.sh` alterna entre silencioso, equilibrado e desempenho, escrevendo em `/sys/firmware/acpi/platform_profile`, e precisa de `sudo` sem palavra-passe para um único script:

1. Instala o script:
   ```bash
   sudo install -m 755 asus/set-asus-profile /usr/local/bin/set-asus-profile
   ```
2. Cria a regra `sudoers` (substitui `o_teu_utilizador` pelo teu nome de utilizador):
   ```bash
   sudo visudo -f /etc/sudoers.d/asus-profile
   ```
   e escreve lá a linha de `asus/sudoers-asus-profile.example`.

O `set-asus-profile` só aceita `quiet`, `balanced` e `performance`. Mesmo assim, só dá esta permissão se perceberes o que faz.

## Licença

[MIT](LICENSE). Os temas Bibata e o `mpvpaper` são de outros autores e não estão incluídos aqui.
