# Le corps galaxie — v3

Une expérience de réalité virtuelle artistico-scientifique : un corps humain fait de points lumineux, à taille réelle,
qu'on explore de l'organisme jusqu'aux quarks, accompagné par un guide vocal.

Version 1.0.0, pour Meta Quest 3, en préparation pour le Meta Horizon Store (voir `store/PLAN-STORE.md`). Projet
Godot 4.4.1 (OpenXR), conçu pour être porté sur d'autres casques.

## Ce que fait la v3

- **Introduction** : une animation de poussière d'étoiles avec la voix du guide (on peut la passer), puis le menu de
  départ : corps féminin ou masculin, public (Enfant, Curieux, Scientifique), Démarrer.
- **Corps construit par systèmes**, à l'échelle 1:1 : peau, squelette, muscles, artères (rouges), veines (bleues),
  nerfs (jaunes) et une trentaine d'organes. 148 objets en tout, jusqu'aux quarks.
- **Viser et cliquer** : gâchette de l'index (manette) ou pincement bref (main). L'élément visé porte un anneau et son
  nom ; un clic le fait venir devant soi et le guide le présente. Le voisinage s'estompe pour le détacher.
- **Saisir** : gâchette du majeur ou pincement tenu ; deux mains pour agrandir et tourner ; joystick pour zoomer.
- **Recentrer** à tout moment : bouton du menu, clic sur le joystick, ou « recentre ». « Revenir au corps » (bouton,
  appui bref sur B ou Y) remet tout au point de départ, instantanément. B ou Y tenu ouvre le menu : la manette
  droite suffit à tout faire.
- **Filtres** : sang, nerfs, oxygène, digestion, squelette, muscles, hormones, défenses… avec animation des flux.
- **Sept visites narrées** (sommeil, sang, nerfs, oxygène, digestion, défenses, échelles), avec les boutons
  « Étape précédente », « Étape suivante », « Quitter la visite ».
- **Étiquettes** : le nom des éléments visibles, en option.
- **Guide vocal embarqué** : « montre-moi un neurone », « c'est quoi ? », « montre le sang », « étape suivante »,
  « lance la visite de la digestion », « recentre »… La voix est comprise dans le casque : rien n'est enregistré,
  rien n'en sort. Le micro n'est demandé qu'à l'usage, après une phrase qui dit pourquoi.
- **Trois publics** : un conte scientifique pour les enfants, un texte précis et élégant pour les curieux, le détail des
  mécanismes pour les scientifiques. Sur le store, l'application est déclarée « Mixed Ages » : tous les âges que Meta
  admet, soit 10 ans et plus.
- **Tranche d'âge du compte** (version du store seulement) : au lancement, l'application demande à Meta si le compte
  est celui d'un enfant (10–12 ans), d'un adolescent ou d'un adulte. La réponse ne sert qu'à présélectionner le
  public du menu de départ (« Enfant » pour un enfant, ou faute de réponse) ; elle n'est ni conservée ni transmise.
- **Réalité mixte**, paysage sonore par échelle, avertissements de représentation sur chaque carte.
- **À propos** (menu → Réglages) : avertissement, crédits et licences.

## Dossiers

| Dossier | Contenu |
|---|---|
| `godot/` | Le projet Godot. `main.gd` (rendu, pointeur, gestes, voyage, visites, filtres), `intro.gd` (introduction et menu de départ), `panneau.gd` (boutons au doigt ou au pointeur), `guide.gd` (compréhension), `voix.gd`, `sons.gd`, `age.gd` (tranche d'âge du compte Meta, inerte hors du store), `guide_api.gd` (mode en ligne, inactif), `contenus.json` (textes) |
| `godot/voix/clips/` | Les enregistrements de la voix du guide |
| `model.js`, `outils/exporter-modele.js` | Le générateur du modèle 3D et sa conversion pour Godot |
| `plugin-voix/` | Sources de l'extension Android de reconnaissance vocale (sherpa-onnx) |
| `science/` | Registre du comité scientifique : `validation.md`, `corrections.json`, `enfants.json` |
| `serveur/` | Relais du mode en ligne (préparé, non déployé) |
| `outils/` | Scripts de fabrication (APK, voix, sons, modèle, icône, essai du guide, vérification de l'APK et de la fiche) |
| `store/` | Publication sur le Meta Horizon Store : plan, exigences relevées et sourcées, fiche, signature, liste d'essai au casque |
| `docs/` | Pages web publiées par GitHub Pages : présentation, politique de confidentialité (français, anglais), licences |
| `version-web-2d/`, `index.html`, `vr.js` | La v1 web, conservée |
| `.toolchain/` | Outils de build installés en local (Godot, Java 17, SDK Android, Piper, sherpa-onnx). Non versionné |

## Fabriquer

```powershell
powershell -ExecutionPolicy Bypass -File outils\fabriquer.ps1 -Installer
```

Lance l'essai automatique (zoom jusqu'aux quarks, voyage guidé vers chaque objet, compréhension de demandes types),
fabrique `godot\build\corps-galaxie.apk`, puis l'installe sur le casque branché.

Après une modification du modèle : `node outils\exporter-modele.js`.

Après une modification des textes (`godot/contenus.json` ou les phrases de `main.gd`) :

```powershell
.toolchain\godot\Godot_v4.4.1-stable_win64_console.exe --headless --xr-mode off --path godot --quit-after 200 -- --exporter-textes
```

```powershell
node outils\fabriquer-voix.js
```

Seuls les textes modifiés sont réenregistrés.

**Version du store** : elle ne se fabrique pas sur le PC mais par GitHub Actions (« Fabriquer la version du store »,
`.github/workflows/store.yml`), qui lit la clé de signature dans les secrets du dépôt, refait les enregistrements
de la voix, ajoute l'extension Godot Meta Toolkit (Platform SDK de Meta, jamais commitée), inscrit l'identifiant de
l'application (secret `META_APP_ID` ; le réglage `galaxie/meta/id_application` de `project.godot` reste vide dans le
dépôt), lance les essais, vérifie l'APK et l'envoie sur le canal ALPHA de Meta, dans le groupe d'âge « Mixed Ages ».
Marche à suivre : `store/SIGNATURE.md`. Le préréglage d'export correspondant s'appelle « Store » (non débogable, sans
permission INTERNET) ; « Quest » reste celui des versions de test, sans Platform SDK : la tranche d'âge n'y est
jamais demandée, pas plus que sur ordinateur ou pendant les essais.

## Rigueur scientifique

Chaque texte affiché ou prononcé passe par `science/`. La voix est enregistrée à partir de ces textes : ce qui est
entendu est exactement ce qui a été relu.

**Limites à connaître**

- La relecture a été faite par des agents IA. Les textes de la v3 (33 nouveaux objets, visites, filtres, introduction,
  narration pour enfants) reposent sur des valeurs de manuel, sans vérification en ligne. `science/validation.md`
  liste ce qu'un spécialiste humain doit confirmer avant la mise en vente.
- Le modèle 3D assume des simplifications : corps féminin dérivé du gabarit masculin, organes pairs en miroir,
  poumons sans lobes, pas de nœud « muscle lisse », côtes et bassin stylisés, échelles internes non strictes.
- Atomes, protéines et quarks gardent leurs formes schématiques de la v1 ; les cartes le disent.

## Mode en ligne (préparé, désactivé)

Le guide local ne répond qu'aux commandes et aux objets du modèle. Le mode en ligne ajoutera les questions libres :
seules celles-ci partiront, en texte, vers un relais (`serveur/relais.mjs`) qui interroge Claude Haiku 5.5 avec les
fiches du comité en préfixe mis en cache. Coût estimé : 0,2 à 0,3 USD par utilisateur sur la durée de vie (estimation,
pas une mesure). Le relais n'a jamais été essayé contre l'API réelle.

La version 1 du store sort **sans** ce mode : le préréglage « Store » n'a pas la permission INTERNET et, sur le
casque, l'adresse du relais reste vide (`_adresse_relais` dans `main.gd`) ; le code est là mais injoignable. Le
préréglage de test « Quest » déclare encore la permission, sans que rien ne s'en serve. Avant d'activer le mode en
ligne (version 1.1) : déployer le relais, vérifier l'achat et tenir un quota côté serveur, remettre la permission,
recueillir le consentement, choisir une voix de synthèse en ligne, mettre à jour la politique de confidentialité.

## Autres casques

Le code ne dépend d'aucun fabricant : session, mains, manettes et réalité mixte passent par OpenXR. La reconnaissance
vocale est une extension Android (elle fonctionnera sur tout casque Android arm64).

- **HTC Vive Focus** : ajouter un préréglage d'export (chargeur Khronos, profil Vive Focus 3). Non fait, faute d'appareil.
- **Android XR** : premier candidat pour un portage, mais demande Godot 4.6 et l'extension Vendors 5.x.
- **Pico** : plus tard. **Apple Vision Pro, lunettes AR grand public** : non pour l'instant.

## Crédits et licences

Ils figurent dans l'application (menu → Réglages → À propos) et sur la page `docs/licences.html`.

- Voix du guide : synthèse Piper, voix « fr_FR-siwis-medium » (corpus SIWIS, Université d'Édimbourg et Idiap), CC-BY 4.0.
- Reconnaissance vocale : sherpa-onnx (k2-fsa, Apache 2.0), ONNX Runtime (Microsoft, MIT), Silero VAD (MIT), modèle
  français « sherpa-onnx-streaming-zipformer-fr-kroko-2025-08-06 » (Kroko ASR / Banafo, CC BY-SA : distribution
  permise, même payante, avec attribution et partage à l'identique du modèle ; numéro de version de la licence non
  confirmé, voir `store/EXIGENCES.md`).
- Moteur : Godot Engine (MIT), extension Godot OpenXR Vendors (MIT).
- Version du store : extension Godot Meta Toolkit (Meta Platforms, maintenue par W4 Games, MIT), qui embarque le
  chargeur du Platform SDK de Meta. Les conditions de licence de ce SDK n'ont pas été relues : non confirmé
  (`store/EXIGENCES.md`).

## Suite

1. Relecture des textes par des spécialistes humains ; relecture des fiches « reproduction » par un pédagogue.
2. Atomes en nuages de probabilité, protéines tracées d'après la PDB, organes encore absents.
3. Version anglaise, voix masculine en option, démo gratuite, mode kiosque pour musées et classes.
4. Publication sur le store : le dépôt est prêt (phases 1 à 3 de `store/PLAN-STORE.md`). Restent, côté humain :
   réenregistrer la voix (`node outils\fabriquer-voix.js` : une phrase nouvelle, l'explication du micro), compte
   développeur et vérification d'identité chez Meta, clé de signature et secrets GitHub (`store/SIGNATURE.md`), nom
   d'éditeur et adresse de contact dans `docs/confidentialite.html` et `docs/privacy.html`, activation de GitHub
   Pages, essais au casque (`store/ESSAI-CASQUE.md`, Quest 3 et Quest 3S), images et vidéo de la fiche, informations
   bancaires et fiscales (application payante, 6,99 USD), dépôt en privé avant la mise en vente. Groupe d'âge
   « Mixed Ages » : App ID déposé dans les secrets avant la fabrication, Data Use Checkup (« User ID » et « User Age
   Group », à renouveler chaque année), essai de la tranche d'âge au casque, relecture juridique pour les 10–12 ans
   (`store/PLAN-STORE.md`, phase 4 ; `store/EXIGENCES.md` § 8).
