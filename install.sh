#!/usr/bin/env bash
# nocturne — установка конфигов (Arch Linux + niri)
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$REPO/config"
DEST="${XDG_CONFIG_HOME:-$HOME/.config}"
APPLY=1
[[ "${1:-}" == "--no-apply" ]] && APPLY=0

say() { printf '\033[38;5;183m·\033[0m %s\n' "$*"; }
die() { printf '\033[38;5;203m!\033[0m %s\n' "$*" >&2; exit 1; }

# --- зависимости ------------------------------------------------------------
missing=0
for bin in niri waybar alacritty fuzzel mako python3; do
    command -v "$bin" >/dev/null || { echo "  нет: $bin"; missing=1; }
done
python3 - <<'PY' 2>/dev/null || missing=1
import PIL, numpy  # noqa: F401
PY
[[ $missing -eq 0 ]] || die "установите: niri waybar alacritty fuzzel mako python-pillow python-numpy"

command -v awww >/dev/null || command -v swww >/dev/null || say "awww/swww не найден — обои будет рисовать swaybg"
command -v matugen >/dev/null || say "matugen не найден — M3-палитры будут недоступны (опционально)"

# --- бэкап ------------------------------------------------------------------
TS="$(date +%Y%m%d-%H%M%S)"
BACKUP="$DEST/nocturne-dotfiles-backup-$TS"
mkdir -p "$BACKUP"
for d in niri waybar fuzzel mako alacritty helix gtk-3.0 gtk-4.0 nocturne; do
    if [ -e "$DEST/$d" ]; then
        mkdir -p "$BACKUP/$d"
        cp -a "$DEST/$d/." "$BACKUP/$d/" 2>/dev/null || true
    fi
done
say "бэкап: $BACKUP"

# --- копирование ------------------------------------------------------------
for d in niri waybar fuzzel mako alacritty helix gtk-3.0 gtk-4.0 nocturne; do
    mkdir -p "$DEST/$d"
    cp -a "$SRC/$d/." "$DEST/$d/"
done

# подставить домашний путь вместо __HOME__
for d in niri waybar; do
    grep -rlZ '__HOME__' "$DEST/$d" 2>/dev/null | xargs -0 -r sed -i "s|__HOME__|$HOME|g"
done
say "конфиги: $DEST"

# --- исполняемый файл и симлинк --------------------------------------------
chmod +x "$DEST/nocturne/bin/nocturne"
mkdir -p "$HOME/.local/bin"
ln -sfn "$DEST/nocturne/bin/nocturne" "$HOME/.local/bin/nocturne"
say "nocturne: $HOME/.local/bin/nocturne"

# --- первичная тема ---------------------------------------------------------
if [[ $APPLY -eq 1 ]]; then
    "$DEST/nocturne/bin/nocturne" apply violet || true
    say "тема violet применена — перелогиньтесь в niri"
else
    say "тема не применялась (--no-apply)"
fi

cat <<EOF

Готово.

  дальше:  перелогиниться в niri (Mod+Shift+E)
  темы:    Mod+Shift+T / Mod+Shift+Y
  обои:    Mod+Shift+W / Mod+Shift+G / Mod+Shift+N
  откат:   cp -a "$BACKUP/." "$DEST/"

EOF
