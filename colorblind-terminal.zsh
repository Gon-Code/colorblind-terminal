# ─── colorblind-terminal ──────────────────────────────────────────────────────────
# Colorblind-friendly GNOME Terminal themes (Wong palette)
# Usage: theme default | theme cb-dark | theme cb-light
# https://github.com/gonzalo/colorblind-terminal

theme() {
  # Detect GNOME Terminal default profile UUID dynamically
  local PROFILE
  PROFILE=$(gsettings get org.gnome.Terminal.ProfilesList default 2>/dev/null | tr -d "'")

  if [[ -z "$PROFILE" ]]; then
    echo "Error: could not detect GNOME Terminal profile. Is GNOME Terminal installed?"
    return 1
  fi

  local P="/org/gnome/terminal/legacy/profiles:/:${PROFILE}"

  case "$1" in

    # ── 1. DEFAULT ─────────────────────────────────────────────────────────────
    default)
      # Restores standard GNOME Terminal colors (Tango Dark)
      dconf write "${P}/use-theme-colors" "true"
      dconf write "${P}/bold-color-same-as-fg" "true"
      dconf write "${P}/cursor-colors-set" "false"
      dconf write "${P}/palette" "['#2E3436','#CC0000','#4E9A06','#C4A000','#3465A4','#75507B','#06989A','#D3D7CF','#555753','#EF2929','#8AE234','#FCE94F','#729FCF','#AD7FA8','#34E2E2','#EEEEEC']"

      # Standard LS_COLORS
      unset LS_COLORS

      # Standard zsh-syntax-highlighting
      typeset -A ZSH_HIGHLIGHT_STYLES
      ZSH_HIGHLIGHT_STYLES[command]='fg=green,bold'
      ZSH_HIGHLIGHT_STYLES[builtin]='fg=green,bold'
      ZSH_HIGHLIGHT_STYLES[function]='fg=green,bold'
      ZSH_HIGHLIGHT_STYLES[alias]='fg=green,bold'
      ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=red,bold'
      ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=yellow'
      ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=yellow'
      ZSH_HIGHLIGHT_STYLES[path]='underline'
      ZSH_HIGHLIGHT_STYLES[comment]='fg=black,bold'

      echo "🖥  Theme: DEFAULT (GNOME standard)"
      ;;

    # ── 2. COLORBLIND DARK ─────────────────────────────────────────────────────
    cb-dark)
      # Wong palette for deuteranomaly — dark background
      dconf write "${P}/use-theme-colors" "false"
      dconf write "${P}/background-color" "'#1C1C1C'"
      dconf write "${P}/foreground-color" "'#F0F0F0'"
      dconf write "${P}/bold-color" "'#FFFFFF'"
      dconf write "${P}/bold-color-same-as-fg" "false"
      dconf write "${P}/cursor-background-color" "'#F0E442'"
      dconf write "${P}/cursor-foreground-color" "'#1C1C1C'"
      dconf write "${P}/cursor-colors-set" "true"
      dconf write "${P}/palette" "['#1C1C1C','#D55E00','#0072B2','#F0E442','#56B4E9','#CC79A7','#009E73','#BBBBBB','#666666','#E69F00','#4BA3D3','#F5F069','#89CFF0','#E8A0C8','#00B894','#FFFFFF']"

      # LS_COLORS — blues/oranges, avoids red/green confusion
      export LS_COLORS="rs=0:di=1;38;5;33:ln=1;38;5;37:mh=00:pi=40;38;5;11:so=1;38;5;13:do=1;38;5;5:bd=40;38;5;11:cd=40;38;5;11:or=40;38;5;202:mi=00:su=37;41:sg=30;43:ca=30;41:tw=30;42:ow=34;42:st=37;44:ex=1;38;5;202:*.tar=38;5;202:*.tgz=38;5;202:*.zip=38;5;202:*.gz=38;5;202:*.bz2=38;5;202:*.xz=38;5;202:*.jpg=38;5;170:*.jpeg=38;5;170:*.png=38;5;170:*.gif=38;5;170:*.mp4=38;5;170:*.mp3=38;5;170:*.pdf=38;5;214:*.md=38;5;81:*.txt=38;5;252:*.json=38;5;227:*.yaml=38;5;227:*.yml=38;5;227:*.py=38;5;81:*.js=38;5;227:*.ts=38;5;81:*.rb=38;5;202:*.sh=1;38;5;202:"

      # zsh-syntax-highlighting — blue=valid, orange=error, yellow=string
      typeset -A ZSH_HIGHLIGHT_STYLES
      ZSH_HIGHLIGHT_STYLES[command]='fg=33,bold'
      ZSH_HIGHLIGHT_STYLES[builtin]='fg=75,bold'
      ZSH_HIGHLIGHT_STYLES[function]='fg=75,bold'
      ZSH_HIGHLIGHT_STYLES[alias]='fg=75,bold'
      ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=202,bold'
      ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=81'
      ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=214'
      ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=214'
      ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=214'
      ZSH_HIGHLIGHT_STYLES[back-quoted-argument]='fg=214'
      ZSH_HIGHLIGHT_STYLES[path]='fg=252,underline'
      ZSH_HIGHLIGHT_STYLES[globbing]='fg=227'
      ZSH_HIGHLIGHT_STYLES[comment]='fg=242'
      ZSH_HIGHLIGHT_STYLES[precommand]='fg=81,underline'
      ZSH_HIGHLIGHT_STYLES[arg0]='fg=33,bold'

      echo "🌙 Theme: CB-DARK (background #1C1C1C)"
      ;;

    # ── 3. COLORBLIND LIGHT ────────────────────────────────────────────────────
    cb-light)
      # Wong palette for deuteranomaly — light background
      dconf write "${P}/use-theme-colors" "false"
      dconf write "${P}/background-color" "'#FAFAFA'"
      dconf write "${P}/foreground-color" "'#1C1C1C'"
      dconf write "${P}/bold-color" "'#000000'"
      dconf write "${P}/bold-color-same-as-fg" "false"
      dconf write "${P}/cursor-background-color" "'#0072B2'"
      dconf write "${P}/cursor-foreground-color" "'#FAFAFA'"
      dconf write "${P}/cursor-colors-set" "true"
      # Darker Wong palette for contrast on light background
      dconf write "${P}/palette" "['#F0F0F0','#C04000','#004F8C','#7A7000','#2478B0','#8C3D6A','#006B52','#606060','#AAAAAA','#E07000','#2A8AB0','#6B6000','#5599CC','#B06090','#008060','#1C1C1C']"

      # LS_COLORS — dark variant for light background
      export LS_COLORS="rs=0:di=1;38;5;27:ln=1;38;5;30:mh=00:pi=40;38;5;130:so=1;38;5;127:do=1;38;5;5:bd=40;38;5;130:cd=40;38;5;130:or=40;38;5;166:mi=00:su=37;41:sg=30;43:ca=30;41:tw=30;42:ow=34;42:st=37;44:ex=1;38;5;166:*.tar=38;5;166:*.tgz=38;5;166:*.zip=38;5;166:*.gz=38;5;166:*.bz2=38;5;166:*.xz=38;5;166:*.jpg=38;5;127:*.jpeg=38;5;127:*.png=38;5;127:*.gif=38;5;127:*.mp4=38;5;127:*.mp3=38;5;127:*.pdf=38;5;130:*.md=38;5;25:*.txt=38;5;238:*.json=38;5;136:*.yaml=38;5;136:*.yml=38;5;136:*.py=38;5;25:*.js=38;5;136:*.ts=38;5;25:*.rb=38;5;166:*.sh=1;38;5;166:"

      # zsh-syntax-highlighting — dark variant for light background
      typeset -A ZSH_HIGHLIGHT_STYLES
      ZSH_HIGHLIGHT_STYLES[command]='fg=27,bold'
      ZSH_HIGHLIGHT_STYLES[builtin]='fg=25,bold'
      ZSH_HIGHLIGHT_STYLES[function]='fg=25,bold'
      ZSH_HIGHLIGHT_STYLES[alias]='fg=25,bold'
      ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=166,bold'
      ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=30'
      ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=130'
      ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=130'
      ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=130'
      ZSH_HIGHLIGHT_STYLES[back-quoted-argument]='fg=130'
      ZSH_HIGHLIGHT_STYLES[path]='fg=238,underline'
      ZSH_HIGHLIGHT_STYLES[globbing]='fg=136'
      ZSH_HIGHLIGHT_STYLES[comment]='fg=245'
      ZSH_HIGHLIGHT_STYLES[precommand]='fg=25,underline'
      ZSH_HIGHLIGHT_STYLES[arg0]='fg=27,bold'

      echo "☀️  Theme: CB-LIGHT (background #FAFAFA)"
      ;;

    # ── HELP ───────────────────────────────────────────────────────────────────
    *)
      echo "Usage: theme <mode>"
      echo ""
      echo "  theme default   →  Standard GNOME Terminal colors"
      echo "  theme cb-dark   →  Colorblind-friendly, dark background  (#1C1C1C)"
      echo "  theme cb-light  →  Colorblind-friendly, light background (#FAFAFA)"
      ;;
  esac
}

# Tab completion for 'theme'
_theme_completions() { compadd default cb-dark cb-light; }
compdef _theme_completions theme
