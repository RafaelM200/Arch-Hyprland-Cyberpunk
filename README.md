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

A imagem foi editada com IA para ocultar o meu nome de utilizador.

## O que inclui

| Pasta | Conteúdo |
| --- | --- |
| `hypr/` | `hyprland.conf` (atalhos, animações, desfoque, fundo animado), `hyprlock.conf` (ecrã de bloqueio) e scripts |
| `hypr/scripts/` | `show-desktop.sh` (mostrar o ambiente de trabalho), `toggle-touchpad.sh` (ligar/desligar o touchpad), `toggle-profile.sh` (alternar o perfil térmico ASUS) |
| `waybar/` | Barra superior (`config.jsonc`, `style.css`) e o menu de ações rápidas (`scripts/quick-menu.sh`) |
| `kitty/` | Tema do terminal Kitty |
| `mako/` | Notificações (`config`) |
| `swayosd/` | Indicador no ecrã para volume e brilho (`config.toml`, `style.css`) |
| `wofi/` | Estilo do lançador de aplicações (`style.css`) |
| `sddm/` | Configuração do ecrã de login (tema Sugar Candy) e a imagem de fundo |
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
| `Print` | Capturar o ecrã todo (guarda em `~/Pictures`) |
| `Shift + Print` | Capturar uma área escolhida com o rato |
| `Fn + F6` (`XF86TouchpadToggle`) | Ligar ou desligar o touchpad |
| Volume, brilho e microfone | Teclas multimédia, com indicador no ecrã (SwayOSD) |

## Requisitos

- Arch Linux com Hyprland
- Pacotes dos repositórios oficiais:

```bash
sudo pacman -S --needed hyprland hyprlock swayidle waybar mako swayosd wofi kitty thunar \
  btop yad pavucontrol networkmanager upower jq brightnessctl libnotify pipewire-pulse \
  ttf-jetbrains-mono-nerd grim slurp
```

- Do AUR: `mpvpaper` (fundo animado), por exemplo com `yay -S mpvpaper`
- Opcionais, para o aspeto: `fastfetch`, `adw-gtk-theme`, `papirus-icon-theme`
- Cursor (opcional): [Bibata](https://github.com/ful1e5/Bibata_Cursor), tema *Modern Classic*. Descarrega o `.tar.xz` da versão e extrai-o para `~/.icons`.

## Instalação

Faz primeiro uma cópia das tuas configurações atuais:

```bash
cp -r ~/.config/hypr ~/.config/hypr.bak
cp -r ~/.config/waybar ~/.config/waybar.bak
cp -r ~/.config/kitty ~/.config/kitty.bak
cp -r ~/.config/mako ~/.config/mako.bak
cp -r ~/.config/swayosd ~/.config/swayosd.bak
cp -r ~/.config/wofi ~/.config/wofi.bak
```

Depois copia as configurações:

```bash
git clone https://github.com/RafaelM200/arch-hyprland-cyberpunk.git
cd arch-hyprland-cyberpunk
mkdir -p ~/.config/hypr ~/.config/waybar ~/.config/kitty ~/.config/mako ~/.config/swayosd ~/.config/wofi
cp -r hypr/* ~/.config/hypr/
cp -r waybar/* ~/.config/waybar/
cp -r kitty/* ~/.config/kitty/
cp -r mako/* ~/.config/mako/
cp -r swayosd/* ~/.config/swayosd/
cp -r wofi/* ~/.config/wofi/
chmod +x ~/.config/hypr/scripts/*.sh ~/.config/waybar/scripts/quick-menu.sh
```

## Adaptar ao teu computador

Algumas linhas dependem do hardware e do ambiente:

- **Nome (ecrã de bloqueio):** em `hypr/hyprlock.conf`, troca `NOME` e `APELIDO` pelos teus.
- **Fundo animado:** `hyprland.conf` usa o `mpvpaper` com o ficheiro `~/Pictures/wallpaper.mp4`, no ecrã `eDP-1`. O vídeo que uso foi feito por mim e está na secção [Releases](https://github.com/RafaelM200/Arch-Hyprland-Cyberpunk/releases): descarrega-o e guarda-o com esse nome, ou usa um vídeo teu. O nome do ecrã vê-se com `hyprctl monitors`.
- **Layout do teclado:** está `pt`. Altera em `input { kb_layout = ... }`.
- **Touchpad:** `toggle-touchpad.sh` usa o nome de dispositivo `asue1306:00-04f3:3284-touchpad`. O teu aparece em `hyprctl devices`.
- **Brilho:** usa `intel_backlight` e, para o teclado, `asus::kbd_backlight`. Vê os teus com `brightnessctl --list`.
- **SwayOSD:** o `hyprland.conf` carrega `~/.config/swayosd/config.toml` e `style.css`, que vêm na pasta `swayosd/`. A posição do indicador é definida pelo argumento `--top-margin`.

## Ecrã de login (SDDM)

O ecrã de login usa o tema [Sugar Candy](https://github.com/Kangie/sddm-sugar-candy) (GPL-3.0), que **não** está incluído aqui. A pasta `sddm/` tem só a minha configuração e a imagem de fundo, que gerei com IA (ideia no ChatGPT e acabamento no Gemini).

1. Instala o SDDM, as dependências Qt e o tema (por exemplo, pelo pacote do AUR):
   ```bash
   sudo pacman -S --needed sddm qt5-graphicaleffects qt5-quickcontrols2 qt5-svg
   yay -S sddm-sugar-candy-git
   sudo systemctl enable sddm
   ```
2. Copia a configuração e a imagem de fundo:
   ```bash
   sudo cp sddm/theme.conf /usr/share/sddm/themes/sugar-candy/theme.conf
   sudo cp sddm/Backgrounds/login-cyberpunk.jpg /usr/share/sddm/themes/sugar-candy/Backgrounds/
   sudo mkdir -p /etc/sddm.conf.d
   sudo cp sddm/sddm.conf.d/theme.conf /etc/sddm.conf.d/theme.conf
   ```
3. Para ver o resultado sem reiniciar:
   ```bash
   sddm-greeter --test-mode --theme /usr/share/sddm/themes/sugar-candy
   ```

No `sddm/theme.conf`, `ScreenWidth` e `ScreenHeight` estão a `1920` e `1200`. Ajusta-os à resolução do teu ecrã.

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

[MIT](LICENSE). Os temas Bibata e Sugar Candy e o `mpvpaper` são de outros autores e não estão incluídos aqui.
