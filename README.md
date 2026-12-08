# Ryoku Terminal (`.rpm` & `.deb`)

Portable open-source installer packages for a Ryoku-styled **Ghostty** terminal setup on Linux:

![Ryoku Terminal in Ghostty](assets/ryoku-preview.png)

- **Ghostty config:** Ryoku Dark palette (`#141212` / `#e6dccb` / `#e2342a`), `SpaceMono Nerd Font`, `adjust-cell-height = -10%`, seamless draggable titlebar, `100×34` window geometry, block cursor, and German QWERTZ / US QWERTY / Numpad zoom keybinds
- **Fastfetch dossier:** Ryoku Torii/力 PNG emblem (`kitty-direct` in Ghostty/Kitty, high-res `chafa` fallback elsewhere) + `VITALS` / `SYSTEM` / `SESSION` dossier
- **Prompt & Shell:** Floating-pill `λ` Starship prompt + Ryoku Fish shell configuration (`eza`, `fzf`, `zoxide`, `bat`, `fontsize` helper)
- **Bundled Font:** `SpaceMono Nerd Font` (`Regular`, `Bold`, `Italic`, `BoldItalic`)

## Screenshots

### Palette, Prompt & Keybinds
![Ryoku Dark Palette and Fish Prompt](assets/ryoku-palette.png)

## Install from GitHub Releases

### Fedora / RHEL / openSUSE (`.rpm`)
```bash
curl -LO https://github.com/aliheidari3650-arch/ryoku-terminal/releases/download/v1.0.0/ryoku-terminal-1.0.0-1.noarch.rpm
sudo dnf install ./ryoku-terminal-1.0.0-1.noarch.rpm
# On a fresh PC without Ghostty/Starship installed yet:
ryoku-terminal-setup --install-deps
```

### Debian / Ubuntu / Linux Mint (`.deb`)
```bash
curl -LO https://github.com/aliheidari3650-arch/ryoku-terminal/releases/download/v1.0.0/ryoku-terminal_1.0.0-1_all.deb
sudo apt install ./ryoku-terminal_1.0.0-1_all.deb
# On a fresh PC without Starship/CLI tools installed yet:
ryoku-terminal-setup --install-deps
```

*(Installing the package automatically refreshes the font cache and applies the configs to your user's `~/.config/` with timestamped `.bak` backups if files already exist. To apply configs to another user later, run `ryoku-terminal-setup`.)*

## Optional: `Ctrl + Mouse Wheel` Zoom in Ghostty
Ghostty 1.4.0 supports keyboard zoom natively (`Ctrl + +`, `Ctrl + -`, `Ctrl + 0`, `Ctrl + Numpad +/-`). If you want `Ctrl + Mouse Wheel` zoom on a fresh PC, install `input-remapper` and map `Ctrl + Wheel Up/Down` to `KEY_KPPLUS` / `KEY_KPMINUS`.

## Build from Source
```bash
chmod +x build.sh
./build.sh
```
Built packages (`.rpm`, `.deb`) and `SHA256SUMS` are written to `dist/`.

## Credits & License
- Packaging scripts, helper binaries, and configuration files are licensed under the [MIT License](LICENSE).
- Bundled `SpaceMono Nerd Font` (`src/fonts/SpaceMonoNerdFont-*.ttf`) is licensed under the **SIL Open Font License 1.1** ([OFL.txt](src/fonts/OFL.txt)).
- The Ryoku Dark palette, Torii/力 emblem, Fastfetch dossier layout, and floating-pill Starship prompt are adapted from **[Ryoku-dev/ryoku](https://github.com/Ryoku-dev/ryoku)**.
