#!/bin/bash
# Like `dms screenshot region`: drag a box, done. No toolbar.
# Saves to ~/Pictures/Screenshots and copies to the clipboard. Esc cancels, Space picks a window.
pgrep -x screencapture >/dev/null && exit 0
dir="$HOME/Pictures/Screenshots"; mkdir -p "$dir"
f="$dir/Screenshot from $(date '+%Y-%m-%d %H-%M-%S').png"
/usr/sbin/screencapture -i -o "$f"
[ -s "$f" ] || exit 0
osascript -l JavaScript - "$f" >/dev/null <<'JS'
ObjC.import('AppKit')
function run(a) {
  const p = $.NSPasteboard.generalPasteboard
  p.clearContents
  p.setDataForType($.NSData.dataWithContentsOfFile(a[0]), 'public.png')
}
JS
