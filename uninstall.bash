#!/bin/bash
set -euo pipefail

OC_ID="oc-kalico-update-fix"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/scripts/lib.sh"

[ ! -f "$CONFIG_DIR/moonraker.conf" ] || \
    run_as_owner python3 "$SCRIPT_DIR/scripts/cfgtool.py" remove-section \
    "$CONFIG_DIR/moonraker.conf" oc_kalico_runtime_patch "$OC_ID"

echo "$OC_ID removed."
