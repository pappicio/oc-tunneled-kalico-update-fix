#!/bin/bash
set -euo pipefail

OC_ID="oc-kalico-update-fix"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/scripts/lib.sh"

remove_legacy_c5_patch_manager

[ -f "$PLUGIN_DIR/oc_kalico_runtime_patch.py" ] || {
    echo "ERROR: missing $PLUGIN_DIR/oc_kalico_runtime_patch.py" >&2
    exit 1
}

run_as_owner python3 "$SCRIPT_DIR/scripts/cfgtool.py" add-section \
    "$CONFIG_DIR/moonraker.conf" oc_kalico_runtime_patch "$OC_ID"

echo "$OC_ID installed."
