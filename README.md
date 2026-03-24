# colorblind-terminal

Colorblind-friendly GNOME Terminal themes based on the [Wong color palette](https://www.nature.com/articles/nmeth.1618) — designed for people with **deuteranomaly / deuteranopia** (red-green color blindness).

Replaces red/green with blue/orange across the terminal palette, `ls` colors, and `zsh-syntax-highlighting`.

> **This project is built and tested for [Zsh](https://www.zsh.org/) + [Oh My Zsh](https://ohmyz.sh/).** See [Other shells](#other-shells) for notes on Bash and Fish.

---

## Themes

| Command | Background | Description |
|---------|------------|-------------|
| `theme default` | system | Standard GNOME Terminal colors (Tango Dark) |
| `theme cb-dark` | `#1C1C1C` | Colorblind-friendly, dark background |
| `theme cb-light` | `#FAFAFA` | Colorblind-friendly, light background |

---

## Requirements

- Ubuntu / any GNOME-based Linux distro
- [GNOME Terminal](https://help.gnome.org/users/gnome-terminal/stable/)
- [Zsh](https://www.zsh.org/) + [Oh My Zsh](https://ohmyz.sh/)
- [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting) plugin
- `dconf-cli` — install with:
  ```bash
  sudo apt install dconf-cli
  ```

---

## Installation (Zsh + Oh My Zsh)

```bash
git clone https://github.com/YOUR_USERNAME/colorblind-terminal.git
cd colorblind-terminal
chmod +x install.sh
./install.sh
```

Then reload your shell:

```bash
source ~/.zshrc
```

The installer will:
1. Check all dependencies
2. Back up your current `.zshrc`
3. Copy `colorblind-terminal.zsh` to `~/.colorblind-terminal.zsh`
4. Add the `theme` function to your `.zshrc`
5. Activate `cb-dark` by default on every new terminal session

---

## Usage

```bash
theme cb-dark    # Dark background, colorblind-friendly
theme cb-light   # Light background, colorblind-friendly
theme default    # Restore standard GNOME Terminal colors
```

Tab completion is included — press `Tab` after `theme ` to see all options.

---

## What changes per theme

Each theme adjusts three things simultaneously:

- **GNOME Terminal palette** — the 16 ANSI colors used by all terminal apps
- **LS_COLORS** — file/directory colors in `ls` output
- **zsh-syntax-highlighting** — colors shown while typing commands

### Color mapping (cb-dark / cb-light)

| Role | Standard | CB themes |
|------|----------|-----------|
| Valid command | green | **blue** |
| Unknown command | red | **orange** |
| String | yellow | orange |
| Directory | blue | bright blue |
| Executable | green | **orange** |
| Symlink | cyan | cyan |

---

## Other shells

The `theme` function and the GNOME Terminal palette changes (`dconf`) work independently of the shell. However, some parts need manual adaptation:

### Bash

The `theme()` function syntax is fully compatible with Bash. To use it:

1. Copy the file manually:
   ```bash
   cp colorblind-terminal.zsh ~/.colorblind-terminal.sh
   ```

2. Add to your `~/.bashrc`:
   ```bash
   source ~/.colorblind-terminal.sh
   theme cb-dark
   ```

3. Replace the tab completion block at the bottom of the file — `compdef` is Zsh-only. Use this instead:
   ```bash
   complete -W "default cb-dark cb-light" theme
   ```

4. The `zsh-syntax-highlighting` styles (`ZSH_HIGHLIGHT_STYLES`) won't apply in Bash since it's a Zsh plugin. The GNOME Terminal palette and `LS_COLORS` will still work.

### Fish

Fish uses a completely different syntax and configuration model. To adapt this project for Fish:

- Define the `theme` function in `~/.config/fish/functions/theme.fish`
- Replace `export LS_COLORS=...` with `set -x LS_COLORS ...`
- Replace `typeset -A ZSH_HIGHLIGHT_STYLES` with Fish's own highlighting config at `~/.config/fish/config.fish`
- The `dconf` commands for GNOME Terminal palette work unchanged

---

## Uninstall

```bash
chmod +x uninstall.sh
./uninstall.sh
source ~/.zshrc
```

---

## Why Wong palette?

The [Wong (2011)](https://www.nature.com/articles/nmeth.1618) palette is specifically designed to be distinguishable by people with the most common forms of color vision deficiency. It avoids red/green pairs and uses high-contrast blue/orange combinations instead.

---

## Compatibility

Tested on:
- Ubuntu 22.04 / 24.04
- GNOME Terminal 3.x
- Zsh + Oh My Zsh + Powerlevel10k
