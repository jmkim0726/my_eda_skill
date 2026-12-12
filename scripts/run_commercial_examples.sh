#!/bin/bash
# Run the four examples on one commercial simulator.
# Usage: SIMULATOR=vcs|questa|xcelium ./scripts/run_commercial_examples.sh
# Not yet verified in a commercial environment.
set -u
SIMULATOR="${SIMULATOR:-vcs}"
case "$SIMULATOR" in
  vcs|questa|xcelium) ;;
  *) echo "Usage: SIMULATOR=vcs|questa|xcelium $0"; exit 1 ;;
esac
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SIMULATOR="$SIMULATOR" "$SCRIPT_DIR/run_all.sh"
