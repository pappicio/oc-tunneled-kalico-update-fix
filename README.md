# OpenCreator Kalico Update Fix

Tunneled only: hides the Moonraker update-manager 'unofficial remote' warnings for the Creator 5 Kalico fork.

**Tunneled mode only** (`"tunneled": true`, `"soc": false` in `opencreator-plugin.json`): it runs on the SBC that hosts Klipper and Moonraker.

Loads as a Moonraker component (`[oc_kalico_runtime_patch]`) that filters those two warnings.

## What install does
- Links `oc_kalico_runtime_patch.py` into `~/moonraker/moonraker/components/` and hides it from git status (`.git/info/exclude`).
- Adds a `moonraker.service` drop-in (`oc-kalico-update-fix.conf`) that restores the link at every start, in case an update removed it.
- Adds an empty `[oc_kalico_runtime_patch]` section to `~/printer_data/config/moonraker.conf`. Files are backed up before any change.
- Restarts `moonraker`.

Uninstall reverses exactly that (the shared `[include my-printer.cfg]` line stays).

Needs Moonraker with `update_manager` and the FlashForge-C5-Modding-Group Kalico repo. If the old combined `oc_c5_patches` is installed, uninstall it first: the installer refuses otherwise.

All paths come from the installing user's `$HOME`. Set `OC_NO_RESTART=1` to skip the service restart.
