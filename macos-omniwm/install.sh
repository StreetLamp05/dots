#!/bin/bash
# install.sh: set up the OmniWM config on a Mac (Apple Silicon, Homebrew required).
#
# Copies everything to ~/mac-rice, links ~/.config/{omniwm,kitty,fish} to it, and
# saves the current macOS settings so pause.sh can restore them.
# It does not turn anything on: run ~/mac-rice/resume.sh for that.
#
# Usage:
#   ./install.sh            # install apps and config
#   ./install.sh --no-apps  # config only
#   ./install.sh --dry-run  # show what would happen, change nothing
set -euo pipefail
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/mac-rice"
STAMP="$(date +%Y%m%d-%H%M%S)"
DRY_RUN=0; APPS=1
for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=1 ;;
    --no-apps) APPS=0 ;;
    -h|--help) sed -n '2,/^set /p' "$0" | grep '^#' | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "unknown option: $arg" >&2; exit 1 ;;
  esac
done
run() { if [ "$DRY_RUN" = 1 ]; then echo "would: $*"; else "$@"; fi; }

if [ "$APPS" = 1 ]; then
  B=/opt/homebrew/bin/brew
  [ -x "$B" ] || { echo "Install Homebrew first: https://brew.sh" >&2; exit 1; }
  run "$B" install --cask omniwm kitty google-chrome
  run "$B" install fish
fi

# Save the original settings once. Never overwrite: later values may be ours.
run mkdir -p "$DEST/backup"
grep -vE '^[[:space:]]*(#|$)' "$SRC/touched-settings.txt" | cut -d'|' -f1 | sort -u | while read -r d; do
  if [ -e "$DEST/backup/$d.plist" ]; then echo "kept existing backup: $d"
  else run defaults export "$d" "$DEST/backup/$d.plist"; fi
done

for f in omniwm/init.luau omniwm/settings.luau kitty fish lib.sh pause.sh resume.sh uninstall.sh touched-settings.txt apps-added.txt; do
  if [ -e "$DEST/$f" ]; then
    diff -rq "$SRC/$f" "$DEST/$f" >/dev/null && continue
    run mkdir -p "$DEST/replaced-$STAMP/$(dirname "$f")"
    run mv "$DEST/$f" "$DEST/replaced-$STAMP/$f"
  fi
  run mkdir -p "$DEST/$(dirname "$f")"
  run cp -R "$SRC/$f" "$DEST/$f"
done

run mkdir -p "$HOME/.config"
for n in omniwm kitty fish; do
  l="$HOME/.config/$n"
  [ -L "$l" ] && [ "$(readlink "$l")" = "$DEST/$n" ] && continue
  if [ -e "$l" ] || [ -L "$l" ]; then run mv "$l" "$l.bak-$STAMP"; fi
  run ln -s "$DEST/$n" "$l"
done
echo "Done. Turn it on with: ~/mac-rice/resume.sh"
