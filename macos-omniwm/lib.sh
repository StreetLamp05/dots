# Shared helpers. Only touches the keys listed in touched-settings.txt.
RICE="${RICE:-$HOME/mac-rice}"
LIST="${LIST:-$RICE/touched-settings.txt}"
BACKUP="${BACKUP:-$RICE/backup}"
each_setting() { grep -vE '^[[:space:]]*(#|$)' "$LIST"; }
apply_settings() {
  each_setting | while IFS='|' read -r d k t v; do defaults write "$d" "$k" "-$t" "$v"; done
}
restore_settings() {
  each_setting | while IFS='|' read -r d k t v; do
    if [ ! -f "$BACKUP/$d.plist" ]; then echo "no backup for $d, left alone" >&2; continue; fi
    if old=$(plutil -extract "$k" raw -o - "$BACKUP/$d.plist" 2>/dev/null); then
      defaults write "$d" "$k" "-$t" "$old"
    else
      defaults delete "$d" "$k" 2>/dev/null || true   # was unset originally
    fi
  done
}
reload_system() {
  a=/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings
  [ -x "$a" ] && "$a" -u >/dev/null 2>&1
  killall Dock 2>/dev/null
  return 0
}
AGENT="$HOME/Library/LaunchAgents/local.mac-rice.omniwm.plist"
enable_login() {
  mkdir -p "$HOME/Library/LaunchAgents"
  cat > "$AGENT" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>Label</key><string>local.mac-rice.omniwm</string>
  <key>ProgramArguments</key><array><string>/usr/bin/open</string><string>-a</string><string>/Applications/OmniWM.app</string></array>
  <key>RunAtLoad</key><true/>
</dict></plist>
PLIST
}
disable_login() { rm -f "$AGENT"; }
