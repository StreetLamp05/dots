#!/bin/bash
# Turn the rice on.
. "$HOME/mac-rice/lib.sh"
[ -d /Applications/OmniWM.app ] || { echo "OmniWM is not installed yet."; exit 1; }
apply_settings; reload_system; enable_login; enable_helpers
open -a /Applications/OmniWM.app
echo "Rice on. Trackpad changes may need a log out and in."
