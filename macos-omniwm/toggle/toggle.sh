#!/bin/bash
# Option+Shift+E: switch between OmniWM and normal macOS.
R="${RICE:-$HOME/mac-rice}"
if pgrep -x OmniWM >/dev/null; then "$R/pause.sh"; else "$R/resume.sh"; fi
