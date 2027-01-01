# Kalico Update Fix (tunneled)

Cleaner update page: hides Moonraker's warnings 'Unofficial remote url' and 'Repo not on official remote/branch' for the Creator 5 Kalico, and 'untracked source files' for the .py files that OpenCreator and the plugins link into Moonraker and Klipper. Updates work as before; real problems are still shown.

> **Disclaimer**
>
> This plugin is provided "as is", without warranty of any kind, express or implied. Whoever installs or uses it does so entirely at
> their own risk and under their own full responsibility. To the maximum extent permitted by law, the author accepts no
> liability of any kind for any damage, loss or injury, direct or indirect, to the printer, to prints, to property, to data or
> to people, arising from installing it, using it or not being able to use it. By installing it you accept these terms.

```sh
oc-plugin install https://github.com/pappicio/oc-tunneled-kalico-update-fix
```

It is installed **on the SBC** and works in **tunneled mode**, where Klipper and Moonraker run on the SBC. In SoC mode they run on the printer: there the same is done by [oc-kalico-update-fix](https://github.com/pappicio/oc-kalico-update-fix). With both modes in use, install both.

## What it does

| Message of Moonraker's update manager | What the plugin does |
|---|---|
| `Unofficial remote url: ...` and `Repo not on official remote/branch, expected: ...` | hidden, **only** for the repository `FlashForge-C5-Modding-Group/kalico`: it is the right one for this printer, Moonraker does not know it |
| `Repo has untracked source files: [...]` | hidden for files that are **links**: this is how OpenCreator and the plugins add their `.py` to Moonraker and Klipper, whatever plugin they come from |
| The same, for a real file left in the repository | still shown |
| Modified files, a repository that has diverged or is damaged, missing updates | still shown |

It only hides messages: it does not update anything, change the repositories or delete files. Updates work as before. It is a
Moonraker component, in memory only: nothing of Moonraker is changed.

## What install does

- `oc-plugin` links `oc_kalico_runtime_patch.py` into Moonraker, and puts the link back at every start.
- Adds an empty section `[oc_kalico_runtime_patch]` to `moonraker.conf`, after a backup. Removing the plugin takes it away.
- Restarts Moonraker.

Disabling or removing the plugin takes all of it away, and the printer works as before.

## What it installs or checks

The OpenCreator plugins work together, so installing or updating any of them checks that these are present on both
machines, and installs the missing ones:

| Machine | Plugin | What it is for |
|---|---|---|
| Creator 5 (SoC) | [api-server](https://github.com/pappicio/api-server) | dashboard of the Creator, SoC / tunneled switch, sync with the SBC |
| SBC | [oc-plugin manager for SBC](https://github.com/pappicio/oc-plugin-manager-for-SBC-) | `oc-plugin` on the SBC: installs and starts its plugins |
| SBC | [oc-tunneled-mode-monitor](https://github.com/pappicio/oc-tunneled-mode-monitor) | dashboard of the SBC, SoC / tunneled switch, sync with the Creator |

The two machines find each other with OpenCreator's own link ([oc-plugin link](https://opencreatorcfw.github.io/cfw/rpi-klipper/link/)): mDNS is not needed any more. The plugins opencreator-mdns and oc-tunneled-mdns are removed when all the plugins on both machines are up to date.

For itself, this plugin also installs or checks:

- its section in `moonraker.conf`

- **At install** it asks the IP address of the Creator (suggested when the two are linked), user `[opencreator]`,
  SSH port `[22]` and password.
- What is already there is updated only when its repository has a newer version; its settings stay. The password goes to `ssh` only and is not stored.
- **An update** asks for the other machine only if something is missing there or too old.
- If the other machine is off or the password is wrong, this plugin is installed all the same.
- During a print nothing of this is installed. To run the check later, from the plugin folder: `sh scripts/oc-peer.sh`
- **Uninstalling** removes only this plugin, never the ones in the table.
