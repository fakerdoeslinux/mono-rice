# MonoRice (`mono-rice`)

My KDE Plasma 6 Linux rice (CachyOS / Wayland) — monochrome **BlackGlass** + **MonochromeBlur** aesthetic with **Iosevka Nerd Font**, **YAMIS** icons, **volantes_cursors**, and matching terminal/shell configs.

## Setup Overview

| Component | Value |
| --- | --- |
| **Desktop** | KDE Plasma 6.8.4 (Wayland) |
| **Distro** | CachyOS Linux |
| **Color Scheme** | `BlackGlass` (also included: `Monochrome`, `103332-TragedyBlack`) |
| **Window Decoration** | Aurorae `MonochromeBlur` (also included: `Monochrome`, `blackglass`) |
| **Plasma Themes Included** | `Balis`, `Monochrome`, `ObsidianSigil` (active: `default`) |
| **Panel Layout** | Bottom panel, 38px thick, centered icon task manager with CachyOS Kickoff, system tray & digital clock (`2560x1080`) |
| **Icon Theme** | `YAMIS` *(not bundled — ~30 MB, install separately)* |
| **Cursor Theme** | `volantes_cursors` *(install separately)* |
| **Font** | `Iosevka Nerd Font` / `Iosevka Nerd Font Mono` *(bundled in `fonts/iosevka/`)* |
| **Terminal** | Ghostty (pure `#000000` background) |
| **Shell** | Fish + Fastfetch (`cachyos_small` logo) |

## Repository Structure

```text
.
├── aurorae/          # Aurorae v2 window decorations (MonochromeBlur, Monochrome, blackglass)
├── color-schemes/    # KDE color schemes (BlackGlass, Monochrome, TragedyBlack)
├── fastfetch/        # Fastfetch config.jsonc
├── fish/             # Fish shell config.fish (excludes fish_variables)
├── fontconfig/       # Fontconfig rules (fonts.conf)
├── fonts/            # Bundled Iosevka Nerd Font Mono (Regular, Bold, Italic, BoldItalic)
├── ghostty/          # Ghostty terminal config
├── gtk-3.0/          # GTK 3 settings, CSS, and assets
├── gtk-4.0/          # GTK 4 settings and CSS
├── kde/              # Plasma, KWin, Dolphin, Konsole, and input configs
├── plasma-themes/    # Plasma desktop themes (Balis, Monochrome, ObsidianSigil)
├── wallpapers/       # Desktop wallpapers
├── install.sh        # Automated installer (backs up existing configs first)
└── README.md
```

## Installation

> **Tip:** Back up your own dotfiles or let `install.sh` create a timestamped backup automatically in `~/.local/share/kde-rice-backup-<timestamp>/`.

```bash
git clone https://github.com/fakerdoeslinux/mono-rice.git
cd mono-rice
chmod +x install.sh
./install.sh
```

After installing, **log out and log back in** (or run `plasmashell --replace &` and reload KWin) for all changes to apply cleanly.

## External Dependencies (Not Bundled)

To match the setup completely, install:

1. **YAMIS icon theme** (from KDE Store / GitHub — not bundled, ~30 MB)
2. **volantes_cursors** (from KDE Store / AUR `volantes-cursors-git`)
3. **Ghostty**, **Fish**, and **Fastfetch** (optional, for the terminal/shell configs)

## Related

- My MangoWM rice: [fakerdoeslinux/faker-rice-mango](https://github.com/fakerdoeslinux/faker-rice-mango)
