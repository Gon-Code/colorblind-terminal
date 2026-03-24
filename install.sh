#!/usr/bin/env bash
# ─── colorblind-terminal installer ─────────────────────────────────────────────────

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="$HOME/.colorblind-terminal.zsh"
ZSHRC="$HOME/.zshrc"
SOURCE_LINE="source ~/.colorblind-terminal.zsh"
INIT_LINE="theme cb-dark > /dev/null 2>&1"
MARKER="# ─── colorblind-terminal ───────────────────────────────────────────────────────────"

# ── Colors for output ──────────────────────────────────────────────────────────
GREEN='\033[0;34m'   # blue (colorblind-friendly)
ORANGE='\033[0;33m'
NC='\033[0m'

ok()   { echo -e "${GREEN}  ✔ $1${NC}"; }
warn() { echo -e "${ORANGE}  ! $1${NC}"; }
info() { echo -e "  → $1"; }

echo ""
echo "  colorblind-terminal — colorblind-friendly GNOME Terminal themes"
echo "  ────────────────────────────────────────────────────────────"
echo ""

# ── 1. Check dependencies ──────────────────────────────────────────────────────
info "Checking dependencies..."

if ! command -v zsh &>/dev/null; then
  echo "  Error: zsh is not installed. Please install it first."
  exit 1
fi
ok "zsh found"

if ! command -v dconf &>/dev/null; then
  echo "  Error: dconf is not installed. Install it with: sudo apt install dconf-cli"
  exit 1
fi
ok "dconf found"

if ! command -v gsettings &>/dev/null; then
  echo "  Error: gsettings is not installed. Is GNOME installed?"
  exit 1
fi
ok "gsettings found"

PROFILE=$(gsettings get org.gnome.Terminal.ProfilesList default 2>/dev/null | tr -d "'")
if [[ -z "$PROFILE" ]]; then
  echo "  Error: could not detect GNOME Terminal profile. Is GNOME Terminal installed?"
  exit 1
fi
ok "GNOME Terminal profile detected ($PROFILE)"

# ── 2. Backup .zshrc ──────────────────────────────────────────────────────────
BACKUP="$ZSHRC.bak.$(date +%Y%m%d%H%M%S)"
cp "$ZSHRC" "$BACKUP"
ok "Backup of .zshrc saved → $BACKUP"

# ── 3. Copy script ────────────────────────────────────────────────────────────
cp "$SCRIPT_DIR/colorblind-terminal.zsh" "$TARGET"
ok "Script installed → $TARGET"

# ── 4. Add to .zshrc (only if not already present) ────────────────────────────
if grep -q "colorblind-terminal.zsh" "$ZSHRC"; then
  warn "colorblind-terminal already present in .zshrc — skipping"
else
  cat >> "$ZSHRC" << EOF

$MARKER
# Usage: theme default | theme cb-dark | theme cb-light
$SOURCE_LINE

# Load cb-dark theme by default (silent, compatible with p10k instant prompt)
$INIT_LINE
EOF
  ok "Added to .zshrc"
fi

# ── 5. Done ───────────────────────────────────────────────────────────────────
echo ""
echo "  Installation complete!"
echo ""
echo "  Reload your shell to activate:"
echo ""
echo "    source ~/.zshrc"
echo ""
echo "  Available commands:"
echo ""
echo "    theme default   →  Standard GNOME Terminal colors"
echo "    theme cb-dark   →  Colorblind-friendly, dark background"
echo "    theme cb-light  →  Colorblind-friendly, light background"
echo ""
