# Color Marker 4.0.0 — install

For Maya 2027 on Windows. Nothing to download: everything is in the zip.

## Install

1. Unzip `ColorMarker-v4.0.0.zip`.
2. Copy the `scripts` and `prefs` folders of `maya\2027` into your own `Documents\maya\2027`. Say yes if Windows
   asks to merge the folders.
3. Open Maya and drag `install_ColorMarker.mel` into the viewport. It:
   - adds the ColorMarker button to the **dt48plus** shelf (the shelf is made if you do not have it);
   - adds two lines to `Documents\maya\2027\scripts\userSetup.mel`, so that **Colour new objects by type** works
     from Maya's start. Your own lines are kept; the file is made if you have none.
4. Click **ColorMarker**.

**Old Design** (the original v3.01 window) needs `ColorMarker_v3_01.mel` by Klaudio Ladavac in the same `scripts`
folder. It is not in this zip: its author distributes it on his Gumroad page only (http://gumroad.com/klaudio2u).

## Update and uninstall

**Update:** copy the new `scripts` and `prefs` folders over the old ones, then drag the new
`install_ColorMarker.mel`.
**Uninstall:** delete `Documents\maya\2027\scripts\color_marker` and `Documents\maya\2027\prefs\icons\ColorMarker.png`,
remove the two Color Marker lines from `scripts\userSetup.mel`, then remove the shelf button. The settings are Maya
optionVars named `dt48ColorMarker*` and `dt48Ui_color_marker_*`.
