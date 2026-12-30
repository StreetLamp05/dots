#!/bin/bash
# Back to normal macOS. Everything stays installed; resume.sh turns it on again.
. "$HOME/mac-rice/lib.sh"
if pgrep -x OmniWM >/dev/null; then
  osascript -e 'quit app id "com.barut.OmniWM"' || true
  for _ in 1 2 3 4 5 6 7 8 9 10; do pgrep -x OmniWM >/dev/null || break; sleep 0.5; done
  pgrep -x OmniWM >/dev/null && echo "OmniWM is still running: quit it from its menu bar icon."
fi
disable_login; restore_settings; reload_system
echo "Original macOS settings restored. Trackpad changes may need a log out and in."
