#!/usr/bin/env bash
# Runs the installer for this OS. Options are passed through (try --dry-run).
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
case "$(uname -s)" in
  Darwin) exec bash "$here/macos-omniwm/install.sh" "$@" ;;
  Linux)  exec bash "$here/linux-niri-mango-dms/install.sh" "$@" ;;
  *) echo "unsupported OS: $(uname -s)" >&2; exit 1 ;;
esac
