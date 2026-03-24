#!/usr/bin/env bash
# ─── colorblind-terminal uninstaller ───────────────────────────────────────────────

set -e

ZSHRC="$HOME/.zshrc"
TARGET="$HOME/.colorblind-terminal.zsh"
MARKER="# ─── colorblind-terminal ───────────────────────────────────────────────────────────"

GREEN='\033[0;34m'
ORANGE='\033[0;33m'
NC='\033[0m'

ok()   { echo -e "${GREEN}  ✔ $1${NC}"; }
warn() { echo -e "${ORANGE}  ! $1${NC}"; }

echo ""
echo "  colorblind-terminal — uninstaller"
echo "  ────────────────────────────"
echo ""

# ── 1. Backup .zshrc ──────────────────────────────────────────────────────────
BACKUP="$ZSHRC.bak.$(date +%Y%m%d%H%M%S)"
cp "$ZSHRC" "$BACKUP"
ok "Backup of .zshrc saved → $BACKUP"

# ── 2. Remove block from .zshrc ───────────────────────────────────────────────
if grep -q "colorblind-terminal.zsh" "$ZSHRC"; then
  # Remove the block between the marker and the init line
  sed -i "/^${MARKER}/,/theme cb-dark > \/dev\/null 2>&1/d" "$ZSHRC"
  # Remove leftover blank line at end if any
  sed -i -e '/^$/N;/^\n$/d' "$ZSHRC"
  ok "Removed colorblind-terminal block from .zshrc"
else
  warn "colorblind-terminal not found in .zshrc — nothing to remove"
fi

# ── 3. Remove script file ─────────────────────────────────────────────────────
if [[ -f "$TARGET" ]]; then
  rm "$TARGET"
  ok "Removed $TARGET"
else
  warn "$TARGET not found — already removed?"
fi

echo ""
echo "  Uninstall complete. Reload your shell:"
echo ""
echo "    source ~/.zshrc"
echo ""
