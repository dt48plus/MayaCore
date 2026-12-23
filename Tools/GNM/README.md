# GNM for Maya

**v1.1.1 · Maya 2027 · Windows · free** — by [dt48plus](https://ilhanturan.fr)

[English](#english) · [Français](#français)

![A GNM head and its body with their controllers, in the viewport of Maya](images/gnm_hero.png)

![GNM window: Head, Body, Face and Capture tabs](images/gnm_ui.png)

![GNM demo: head sliders, presets, face controls, capture, body](images/gnm_demo.gif)

![GNM head, the same head with its body, and the body posed](images/gnm_body.png)

[Demo video (MP4, 1080p)](images/gnm_demo.mp4)

## English

GNM for Maya brings [Google's GNM](https://github.com/google/GNM), head and body, into Maya as a rig.

### What is GNM?

GNM (Generative aNthropometric Model, said "genome") is Google's open model of the human head and body. A few numbers
describe a person: who they are (identity), their expression and their pose, and the model turns them into a 3D mesh.
Google made GNM and gives it under Apache 2.0. This tool is the Maya side: it builds the rig, the controllers and the
window, so you use GNM without writing code.

| From Google | From this tool |
|---|---|
| The head and body models, the expressions, the 68 OpenXR shapes | The Maya rig, the face board, the controllers and FK/IK |
| GNM Head Prediction, which reads a face in a video or a photo | The window, the presets, and the keys put on the rig |

**Google's pages:** [code on GitHub](https://github.com/google/GNM) · [project site](https://google.github.io/GNM/) ·
[GNM Body](https://google.github.io/GNM/body/) · [models](https://huggingface.co/google/gnm-v4) ·
[paper](https://arxiv.org/abs/2607.23687)

GNM Body is still a preview at Google: it has no pose correctives yet, so strong bends of the joints can lose volume.
This is an independent tool, not made or endorsed by Google.

### What it does

- **Head:** make a head from identity sliders (sex, origin, 10 shape components and more), or average them.
- **Face:** blend expressions (surprise, happy, wink, snarl and more), 10 presets included, and drive the 68 OpenXR
  face shapes one by one.
- **Body:** a whole body with its controllers: FK/IK arms and legs, spine, feet, fingers. **New body** takes the place of
  the head and keeps its face, expression, pose, keys and materials; **Delete body** goes back to the head. The skin of
  the body has its own UVs: a skin texture made for the head does not fit it.
- **Capture:** fit the head and its expression to a video or a photo of a face, on the GPU or the CPU, and key the
  result on the rig. Head only: on a body, the arms, torso and legs are not captured.
- **Key, Pose, Face** buttons to animate, with the 383 GNM targets and the 68 OpenXR targets on the head.

### Install

1. Download `GNM-v1.1.1.zip` from the [release](../../../../releases/tag/GNM-v1.1.1) and unzip it.
2. Copy the `scripts` and `prefs` folders of `maya\2027` into your own `Documents\maya\2027`. Say yes if Windows
   asks to merge the folders.
3. Open Maya and drag `install_GNM.mel` into the viewport. The GNM button appears on the **dt48plus** shelf.
4. Click **GNM**. The rig and the presets work right away.
5. For capture only, once: click **Install engine** in the Capture tab, or right click
   `scripts\gnm_maya\engine\install.ps1` > **Run with PowerShell**. It needs Internet and about 2.6 GB in `%USERPROFILE%\.gnm_maya`; every package is
   pinned by version and checksum ([INSTALL.md](INSTALL.md)).

```
Documents\maya\2027\
  scripts\gnm_maya\          the tool
    engine\install.ps1       installs the capture engine (step 5)
  prefs\icons\GNM.png        the shelf icon
```

**Update:** copy the new files over the old ones and drag the new `install_GNM.mel`. **Uninstall:** delete
`scripts\gnm_maya`, `prefs\icons\GNM.png` and `%USERPROFILE%\.gnm_maya`, then remove the shelf button.

### Licence

The tool is free under the [dt48plus Freeware Licence](LICENSE.md). [GNM](https://github.com/google/GNM), its models and the
capture engine are Google's, under Apache 2.0: see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). If you use GNM in
research, Google asks you to cite its paper, *GNM Head: A Generative aNthropometric Model of the human head*
([arXiv:2607.23687](https://arxiv.org/abs/2607.23687)).

## Français

GNM for Maya amène [GNM, le modèle de Google](https://github.com/google/GNM), tête et corps, dans Maya sous forme de rig.

### C'est quoi, GNM ?

GNM (Generative aNthropometric Model, prononcé « genome ») est le modèle ouvert de Google pour la tête et le corps
humains. Quelques nombres décrivent une personne : qui elle est (l'identité), son expression et sa pose, et le modèle
en fait un maillage 3D. C'est Google qui a créé GNM et qui le donne sous licence Apache 2.0. Cet outil est la partie
Maya : il construit le rig, les contrôleurs et la fenêtre, pour se servir de GNM sans écrire de code.

| De Google | De cet outil |
|---|---|
| Les modèles de tête et de corps, les expressions, les 68 formes OpenXR | Le rig Maya, le tableau du visage, les contrôleurs et le FK/IK |
| GNM Head Prediction, qui lit un visage dans une vidéo ou une photo | La fenêtre, les presets et les clés posées sur le rig |

**Les pages de Google :** [code sur GitHub](https://github.com/google/GNM) · [site du projet](https://google.github.io/GNM/) ·
[GNM Body](https://google.github.io/GNM/body/) · [modèles](https://huggingface.co/google/gnm-v4) ·
[article](https://arxiv.org/abs/2607.23687)

GNM Body est encore un aperçu chez Google : il n'a pas encore de correctifs de pose, donc les fortes pliures des
articulations peuvent perdre du volume. Cet outil est indépendant : il n'est ni fait ni approuvé par Google.

### Ce qu'il fait

- **Head :** crée une tête avec les curseurs d'identité (sexe, origine, 10 composantes de forme et d'autres), ou
  fais-en la moyenne.
- **Face :** mélange des expressions (surprise, joie, clin d'œil, rictus et d'autres), avec 10 presets fournis, et
  règle une à une les 68 formes de visage OpenXR.
- **Body :** un corps entier avec ses contrôleurs : bras et jambes FK/IK, dos, pieds, doigts. **New body** prend la place
  de la tête et garde son visage, son expression, sa pose, ses clés et ses matériaux ; **Delete body** revient à la
  tête. La peau du corps a ses propres UV : une texture de peau faite pour la tête ne lui va pas.
- **Capture :** ajuste la tête et son expression sur une vidéo ou une photo d'un visage, sur le GPU ou le CPU, et
  pose les clés sur le rig. Tête seulement : sur un corps, les bras, le torse et les jambes ne sont pas capturés.
- Boutons **Key, Pose, Face** pour animer, avec les 383 cibles GNM et les 68 cibles OpenXR sur la tête.

### Installation

1. Télécharge `GNM-v1.1.1.zip` depuis la [release](../../../../releases/tag/GNM-v1.1.1) et dézippe-le.
2. Copie les dossiers `scripts` et `prefs` de `maya\2027` dans ton `Documents\maya\2027`. Réponds oui si Windows
   propose de fusionner les dossiers.
3. Ouvre Maya et glisse `install_GNM.mel` dans le viewport. Le bouton GNM apparaît sur le shelf **dt48plus**.
4. Clique sur **GNM**. Le rig et les presets marchent tout de suite.
5. Pour la capture seulement, une fois : clique sur **Install engine** dans l'onglet Capture, ou fais un clic droit
   sur `scripts\gnm_maya\engine\install.ps1` > **Exécuter avec PowerShell**. Il faut Internet et environ 2,6 Go dans
   `%USERPROFILE%\.gnm_maya` ; chaque paquet est figé par version et par somme de contrôle
   ([INSTALL.md](INSTALL.md)).

```
Documents\maya\2027\
  scripts\gnm_maya\          l'outil
    engine\install.ps1       installe le moteur de capture (étape 5)
  prefs\icons\GNM.png        l'icône du shelf
```

**Mise à jour :** copie les nouveaux fichiers par-dessus les anciens et glisse le nouveau `install_GNM.mel`.
**Désinstallation :** supprime `scripts\gnm_maya`, `prefs\icons\GNM.png` et `%USERPROFILE%\.gnm_maya`, puis retire
le bouton du shelf.

### Licence

L'outil est gratuit, sous la [licence freeware dt48plus](LICENSE.md). [GNM](https://github.com/google/GNM), ses modèles et le
moteur de capture sont de Google, sous Apache 2.0 : voir [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). Pour un
travail de recherche avec GNM, Google demande de citer son article, *GNM Head: A Generative aNthropometric Model of the
human head* ([arXiv:2607.23687](https://arxiv.org/abs/2607.23687)).
