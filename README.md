[English](README.md) | [فارسی (Persian)](README.fa.md)

# Ryoku Terminal (`.rpm` & `.deb`)

Portable open-source installer packages for a Ryoku-styled **Ghostty** terminal setup on Linux.

![Ryoku Terminal in Ghostty](assets/ryoku-preview.png)

## Features
- **Ghostty Theme & Layout:** Exact Ryoku Dark palette (`#141212` background, `#e6dccb` cream foreground, `#e2342a` vermilion accents), seamless draggable titlebar, `100×34` default geometry, non-blinking block cursor, and balanced padding.
- **Font:** Bundled **SpaceMono Nerd Font** (`Regular`, `Bold`, `Italic`, `BoldItalic`) with `-10%` cell height adjustment.
- **Fastfetch Dossier:** Ryoku Torii/力 emblem (`kitty-direct` in Ghostty/Kitty, high-resolution `chafa` fallback in VTE terminals) with structured `VITALS`, `SYSTEM`, and `SESSION` sections.
- **Starship Floating-Pill Prompt:** `mythos` palette with rounded directory, Git branch, and command duration pills plus the `λ` prompt symbol.
- **Fish Shell Ergonomics:** Matching Ryoku syntax colors (`eza`, `fzf`, `zoxide`, `bat`/`batcat`, `fd`/`fdfind`), portable OS detection, and a built-in `fontsize` command.
- **Universal Zoom Keybinds:** Works out of the box on both US QWERTY and German QWERTZ keyboards, plus Numpad shortcuts.

![Ryoku Dark Palette and Fish Prompt](assets/ryoku-palette.png)

## Install from GitHub Releases

### Fedora / RHEL / openSUSE (`.rpm`)
```bash
curl -LO https://github.com/aliheidari3650-arch/ryoku-terminal/releases/download/v1.0.0/ryoku-terminal-1.0.0-1.noarch.rpm
sudo dnf install ./ryoku-terminal-1.0.0-1.noarch.rpm

# On a fresh PC without Ghostty, Fish, Starship, or Fastfetch installed yet:
ryoku-terminal-setup --install-deps
```

### Debian / Ubuntu / Linux Mint (`.deb`)
```bash
curl -LO https://github.com/aliheidari3650-arch/ryoku-terminal/releases/download/v1.0.0/ryoku-terminal_1.0.0-1_all.deb
sudo apt install ./ryoku-terminal_1.0.0-1_all.deb

# On a fresh PC without Fish, Starship, or CLI tools installed yet:
ryoku-terminal-setup --install-deps
```
*(Note: On Debian/Ubuntu releases where `ghostty` is not in the default APT repositories, install Ghostty first from [ghostty.org/docs/install/linux](https://ghostty.org/docs/install/linux).)*

### Verify Download Integrity (Optional)
```bash
curl -LO https://github.com/aliheidari3650-arch/ryoku-terminal/releases/download/v1.0.0/SHA256SUMS
sha256sum --ignore-missing -c SHA256SUMS
```

### Setup Helper Options (`ryoku-terminal-setup`)
Installing the `.rpm` or `.deb` package automatically refreshes the font cache and applies the configuration to your user's `~/.config/` (creating timestamped `.bak.<timestamp>` backups if any config already exists). You can also run:

```bash
ryoku-terminal-setup                 # Re-apply configs for the current user
ryoku-terminal-setup --user <name>   # Apply configs for another local user
ryoku-terminal-setup --force         # Also overwrite user-editable ~/.config/ghostty/user.conf
ryoku-terminal-setup --install-deps  # Install Ghostty, Fish, Starship, Fastfetch, and CLI tools
ryoku-terminal-setup --quiet         # Suppress status output
```

## Zoom & Font Resizing

### Keyboard Shortcuts (US QWERTY, German QWERTZ & Numpad)
| Action | Shortcuts |
| --- | --- |
| Zoom In | `Ctrl + +`, `Ctrl + =`, `Ctrl + ]`, `Ctrl + Shift + ]`, `Ctrl + Shift + 0`, `Ctrl + Numpad +` |
| Zoom Out | `Ctrl + -`, `Ctrl + /`, `Ctrl + Shift + /`, `Ctrl + Numpad -` |
| Reset Font Size | `Ctrl + 0`, `Ctrl + Numpad 0` |

### `fontsize` Fish CLI Helper
Inside Fish on Ghostty, you can resize or inspect the font size directly from the command line:
```fish
fontsize         # Show current font size and auto-scale state
fontsize 12      # Set font size to 12pt
fontsize +       # Step up by 1pt
fontsize -       # Step down by 1pt
fontsize auto    # Enable automatic font scaling when resizing the window
fontsize off     # Disable automatic window-resize scaling (default)
fontsize reset   # Reset font size to window geometry
```

### Optional: `Ctrl + Mouse Wheel` Zoom in Ghostty
Ghostty 1.4.0 supports keyboard zoom natively. If you also want `Ctrl + Mouse Wheel` zooming on Wayland/X11, install `input-remapper` and map `Ctrl + Wheel Up` -> `KEY_KPPLUS` and `Ctrl + Wheel Down` -> `KEY_KPMINUS`.

## How to Change Colors

Each component reads its colors from a clean, standalone configuration file:

### 1. Terminal Background, Foreground, Cursor & Palette (Ghostty)
For personal overrides that **survive package upgrades**, edit `~/.config/ghostty/user.conf`:
```ini
background = #141212
foreground = #e6dccb
cursor-color = #e2342a
selection-background = #2a2118
background-opacity = 0.96
```

To use one of Ghostty's built-in themes instead, list available themes and set `theme` in `~/.config/ghostty/user.conf`:
```bash
ghostty +list-themes
```
```ini
theme = TokyoNight
```

To customize all 16 ANSI colors (`palette = 0=...` through `15=...`), edit `~/.config/ghostty/ryoku-colors`. Press **`Ctrl + Shift + ,`** in Ghostty to reload colors immediately.

### 2. Floating-Pill Prompt & `λ` Color (Starship)
Edit `[palettes.mythos]` in `~/.config/starship.toml`:
```toml
[palettes.mythos]
dir_bg = "#23252E"   # Directory pill background
git_bg = "#1A272D"   # Git branch pill background
time_bg = "#2B1E22"  # Command duration pill background

dir_fg = "#ECA75B"   # Directory text & λ prompt color
git_fg = "#70C2A3"   # Git branch text
time_fg = "#E27B75"  # Duration text
crimson = "#E64553"  # Error λ color
```
Changes apply automatically on the next shell prompt.

### 3. Command Syntax Highlighting (Fish Shell)
Create or edit `~/.config/fish/user.fish` (automatically sourced last by `~/.config/fish/config.fish`):
```fish
set -g fish_color_command        e2342a
set -g fish_color_keyword        e83b30
set -g fish_color_param          F1F3E4
set -g fish_color_quote          A3C293
set -g fish_color_error          FF6B6B
set -g fish_color_autosuggestion 949699
```
Apply immediately with `source ~/.config/fish/config.fish`.

### 4. Fastfetch Banner Accent Colors
Edit `~/.config/fastfetch/config.jsonc` and change the RGB `38;2;R;G;B` escape sequences (for example, `38;2;226;52;42` is `#e2342a` vermilion) and `display.color.keys`.

## Installed Files & Locations

| Component | System Package Path | User Config Path |
| --- | --- | --- |
| Helper binaries | `/usr/bin/ryoku-fastfetch`, `/usr/bin/ryoku-terminal-setup` | — |
| Ghostty configs | `/usr/share/ryoku-terminal/config/ghostty/` | `~/.config/ghostty/{config,ryoku-colors,user.conf,autoscale.py}` |
| Fastfetch dossier & logo | `/usr/share/ryoku-terminal/config/fastfetch/` | `~/.config/fastfetch/{config.jsonc,fastfetch-emblem.png}` |
| Fish shell config | `/usr/share/ryoku-terminal/config/fish/config.fish` | `~/.config/fish/config.fish` (+ optional `user.fish`) |
| Starship prompt | `/usr/share/ryoku-terminal/config/starship.toml` | `~/.config/starship.toml` |
| Bundled font | `/usr/share/fonts/ryoku-spacemono-nerd/` | Loaded system-wide via `fontconfig` |

## Build from Source & Uninstall

### Rebuild `.rpm` and `.deb` Packages
Requires `rpmbuild`, `dpkg-deb`, `tar`, and `sha256sum`:
```bash
git clone https://github.com/aliheidari3650-arch/ryoku-terminal.git
cd ryoku-terminal
chmod +x build.sh
./build.sh
```
Built `.rpm`, `.deb`, and `SHA256SUMS` files are written to `dist/`.

### Uninstall
```bash
# Fedora / RHEL / openSUSE
sudo dnf remove ryoku-terminal

# Debian / Ubuntu / Linux Mint
sudo apt remove ryoku-terminal
```
*(Removing the system package leaves your `~/.config/` backup files intact so your personal setup is never unexpectedly deleted.)*

## Credits & License
- Packaging scripts, helper binaries, and configuration files are licensed under the [MIT License](LICENSE).
- Bundled `SpaceMono Nerd Font` (`src/fonts/SpaceMonoNerdFont-*.ttf`) is licensed under the **SIL Open Font License 1.1** ([OFL.txt](src/fonts/OFL.txt)).
- The Ryoku Dark palette, Torii/力 emblem, Fastfetch dossier layout, and floating-pill Starship prompt are adapted from **[Ryoku-dev/ryoku](https://github.com/Ryoku-dev/ryoku)**.
