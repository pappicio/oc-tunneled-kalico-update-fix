#!/bin/bash
# Run at every start of moonraker (ExecStartPre, failures ignored): restores the link if an update dropped it.
set -euo pipefail
OC_ID="oc-kalico-update-fix"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/lib.sh"
FILE="oc_kalico_runtime_patch.py"
REPO="$MOONRAKER_DIR"
DST_REL="moonraker/components/oc_kalico_runtime_patch.py"
SERVICE="moonraker"
MAIN_CFG="moonraker.conf"
CFG_FILE="moonraker.conf"
SECTION="oc_kalico_runtime_patch"
link_file "$PLUGIN_DIR/$FILE" "$REPO/$DST_REL" "$REPO" "$DST_REL"
