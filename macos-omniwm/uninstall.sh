#!/bin/bash
# pause.sh, then remove OmniWM and the config links. Asks before removing the other apps.
# Keeps ~/mac-rice and Homebrew.
"$HOME/mac-rice/pause.sh"
. "$HOME/mac-rice/lib.sh"; disable_helpers
pgrep -x OmniWM >/dev/null && { echo "Quit OmniWM first, then run this again."; exit 1; }
for n in omniwm ghostty fish; do
  L="$HOME/.config/$n"
  [ -L "$L" ] && [ "$(readlink "$L")" = "$HOME/mac-rice/$n" ] && rm "$L"
done
[ -f "$HOME/.zshrc" ] && sed -i '' '/# mac-rice$/d' "$HOME/.zshrc"
B=/opt/homebrew/bin/brew
if [ -x "$B" ]; then
  "$B" list --cask omniwm >/dev/null 2>&1 && "$B" uninstall --cask --zap omniwm
  while read -r kind name <&3; do
    "$B" list "--$kind" "$name" >/dev/null 2>&1 || continue
    read -r -p "Also uninstall $name? [y/N] " a
    [ "$a" = y ] && "$B" uninstall "--$kind" "$name"
  done 3< "$HOME/mac-rice/apps-added.txt"
fi
echo "Left in place: ~/.oh-my-zsh and ~/.p10k.zsh (delete them if unwanted)."
echo "Done. Remove OmniWM under System Settings > Privacy & Security if it is still listed."
