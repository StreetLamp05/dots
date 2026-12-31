#!/bin/bash
# Back to normal macOS. Everything stays installed; Option+Shift+E or resume.sh turns it on again.
. "$HOME/mac-rice/lib.sh"
if pgrep -x OmniWM >/dev/null; then
  # Asks it to quit without needing Automation permission.
  osascript -l JavaScript -e 'ObjC.import("AppKit"); $.NSRunningApplication.runningApplicationsWithBundleIdentifier("com.barut.OmniWM").js.forEach(a => a.terminate)' >/dev/null || true
  for _ in 1 2 3 4 5 6 7 8 9 10; do pgrep -x OmniWM >/dev/null || break; sleep 0.5; done
  pgrep -x OmniWM >/dev/null && echo "OmniWM is still running: quit it from its menu bar icon."
fi
disable_login; restore_settings; reload_system
echo "Original macOS settings restored. Trackpad changes may need a log out and in."
