# GNM 1.1.0 — install

For Maya 2027 on Windows.

## 1. The tool

1. Unzip `GNM-v1.1.0.zip`.
2. Copy the `scripts` and `prefs` folders of `maya\2027` into your own `Documents\maya\2027`. Say yes if Windows
   asks to merge the folders.
3. Open Maya and drag `install_GNM.mel` into the viewport. The GNM button appears on the **dt48plus** shelf
   (the shelf is made if you do not have it).
4. Click **GNM**. The rig and the expression presets work right away. The first time you make a head, Maya asks about
   the plugin `gnm_cmd.py` (GNM's undo): tick **Apply to all plugins in this location**, then **Allow**.

## 2. The capture engine (once, for capture from video or photo)

Capture runs GNM Prediction in its own Python 3.12 environment, outside Maya. To install it, either click
**Install engine** in the Capture tab of the GNM window, or right click `scripts\gnm_maya\engine\install.ps1` > **Run with PowerShell**.

It needs Internet and about 2.6 GB on disk, in `%USERPROFILE%\.gnm_maya`. Everything is pinned:

| What | Version | Checked by |
|---|---|---|
| uv | 0.11.29 | sha256 `a047d55651bc3e0ca24595b25ec4cfcb10f9dca9fb56514e661269b37d4fae68` |
| Python | 3.12.11 | uv |
| GNM Prediction | commit `201a9cf` of google/GNM | sha256 in `requirements.txt` |
| JAX, TensorFlow, NumPy and the other 147 packages | exact versions of `requirements.txt` | sha256 of every file (`--require-hashes`) |

Running it again rebuilds the environment from scratch. The GNM head and body models (Apache 2.0, Google) download on first
use into `%USERPROFILE%\.cache\gnm`.

## Update and uninstall

**Update:** copy the new `scripts` and `prefs` folders over the old ones, then drag the new `install_GNM.mel`.
**Uninstall:** delete `Documents\maya\2027\scripts\gnm_maya`, `Documents\maya\2027\prefs\icons\GNM.png` and
`%USERPROFILE%\.gnm_maya`, then remove the button from the shelf.
