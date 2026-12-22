# Color Marker for Maya

**v4.0.0 · Maya 2027 · Windows · free** — by [dt48plus](https://ilhanturan.fr)

[English](#english) · [Français](#français)

![Color Marker: By type](images/colormarker_by_type.png) ![Color Marker: By hand](images/colormarker_by_hand.png)

## English

Colours in the Outliner and the viewport, by hand or by type. A Python rework of Color Marker v3.01 by Klaudio
Ladavac.

- **By hand:** select objects and click a colour (Compact 10, Broad 120 or Supersize 200 palettes, or any colour).
  Remove colour, Select same colour, Copy first to others, Pick from object. One Ctrl+Z undoes an action.
- **By type:** each kind of object has its colour (groups, geometry, curves, NURBS surfaces, lights, cameras, and
  more kinds). Colour the selection, or the whole scene when nothing is selected.
- **Colour in** the Outliner, the viewport, or both.
- **Colour new objects by type:** every object created or imported takes the colour of its kind, from Maya's start.
- **Settings and UI Design:** palette size, viewport colour mode, default kind colours, window colour and corners.

### Install

1. Download `ColorMarker-v4.0.0.zip` from the [release](../../../../releases/tag/ColorMarker-v4.0.0) and unzip it.
2. Copy the `scripts` and `prefs` folders of `maya\2027` into your own `Documents\maya\2027`. Say yes if Windows
   asks to merge the folders.
3. Open Maya and drag `install_ColorMarker.mel` into the viewport. The ColorMarker button appears on the
   **dt48plus** shelf, and two lines are added to your `userSetup.mel` (your own lines are kept).

```
Documents\maya\2027\
  scripts\color_marker\          the tool
  prefs\icons\ColorMarker.png    the shelf icon
```

**Update:** copy the new folders over the old ones, then drag the new `install_ColorMarker.mel`. **Uninstall:** see
[INSTALL.md](INSTALL.md).

### Licence

Free under the [dt48plus Freeware Licence](LICENSE.md). Credits of the original: [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## Français

Des couleurs dans l'Outliner et le viewport, à la main ou par type. Une reprise en Python de Color Marker v3.01 de
Klaudio Ladavac.

- **À la main :** sélectionne des objets et clique sur une couleur (palettes Compact 10, Broad 120 ou Supersize
  200, ou n'importe quelle couleur). Retirer la couleur, sélectionner la même couleur, copier la première sur les
  autres, prendre la couleur d'un objet. Un Ctrl+Z annule une action.
- **Par type :** chaque sorte d'objet a sa couleur (groupes, géométrie, courbes, surfaces NURBS, lumières, caméras,
  et d'autres sortes). Colore la sélection, ou toute la scène si rien n'est sélectionné.
- **Colorer dans** l'Outliner, le viewport, ou les deux.
- **Colorer les nouveaux objets par type :** chaque objet créé ou importé prend la couleur de sa sorte, dès le
  démarrage de Maya.
- **Réglages et UI Design :** taille de palette, mode de couleur du viewport, couleurs par défaut, couleur et coins
  de la fenêtre.

### Installation

1. Télécharge `ColorMarker-v4.0.0.zip` depuis la [release](../../../../releases/tag/ColorMarker-v4.0.0) et dézippe-le.
2. Copie les dossiers `scripts` et `prefs` de `maya\2027` dans ton `Documents\maya\2027`. Réponds oui si Windows
   propose de fusionner les dossiers.
3. Ouvre Maya et glisse `install_ColorMarker.mel` dans le viewport. Le bouton ColorMarker apparaît sur le shelf
   **dt48plus**, et deux lignes sont ajoutées à ton `userSetup.mel` (tes propres lignes sont gardées).

```
Documents\maya\2027\
  scripts\color_marker\          l'outil
  prefs\icons\ColorMarker.png    l'icône du shelf
```

**Mise à jour :** copie les nouveaux dossiers par-dessus les anciens, puis glisse le nouveau `install_ColorMarker.mel`.
**Désinstallation :** voir [INSTALL.md](INSTALL.md).

### Licence

Gratuit, sous la [licence freeware dt48plus](LICENSE.md). Crédits de l'original : [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
