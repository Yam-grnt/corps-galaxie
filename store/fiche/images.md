# Images et vidéo de la fiche

Dimensions relues le 5 décembre 2026 sur `https://developers.meta.com/horizon/resources/asset-guidelines/`
(mise à jour du 25 novembre 2026). Les captures et la vidéo se font au casque (étape 5.4 du plan).

## Images de marque (elles portent le titre)

| Image | Rapport | Dimensions | Format |
|---|---|---|---|
| Hero Cover | 10:3 | 3000 × 900 px | PNG 24 bits |
| Cover Landscape | 16:9 | 2560 × 1440 px | PNG 24 bits |
| Cover Square | 1:1 | 1440 × 1440 px | PNG 24 bits |
| Cover Portrait | 7:10 | 1008 × 1440 px | PNG 24 bits |
| Mini Landscape | 3:1 | 1080 × 360 px | PNG 24 bits |
| Logo (facultatif) | libre | 9000 × 1440 px au plus | PNG 32 bits, fond transparent |
| Icon | 1:1 | 512 × 512 px | PNG 24 bits |
| Spatialized Icon | 1:1 | 180 × 180 px | PNG 24 bits (transparent) |

Règles lues sur la même page :

- le **titre exact** « Le corps galaxie » figure sur chaque image de marque, sauf l'icône ; il est le texte le plus
  visible, bien contrasté, dans la zone sûre (gabarits « Bleed Area Template » à télécharger depuis la page) ;
- les images de marque se ressemblent entre elles (même visuel) ;
- ni badge, ni bandeau, ni slogan, ni prix, ni texte dans les coins ; aucun matériel d'une autre plateforme ;
- conseillé : pas de texte dans les 20 % du haut et du bas des couvertures (VRC.Quest.Asset.3), titre centré sur
  le Hero Cover (Asset.4), aucun texte sous 24 pt (Asset.8), éviter « VR » dans le titre.

Une icône provisoire est fournie : `icone-512.png` (le corps en points, 512 × 512, PNG 24 bits). Elle se refait avec
`python3 outils/fabriquer-icone.py`. L'icône « spatialisée » 180 × 180 et les couvertures restent à dessiner.

## Captures d'écran

- **5 captures, toutes différentes**, 16:9, 2560 × 1440 px, PNG 24 bits ;
- non retouchées : ni logo, ni texte, ni pictogramme ajouté (VRC.Quest.Asset.5) ;
- une ou deux captures en réalité mixte ou à la troisième personne sont admises.

Suggestions : le corps entier ; un organe détaché de son voisinage, avec sa carte ; une cellule ; l'ADN ou un
atome ; le corps dans la pièce en réalité mixte. Choisir des vues neutres (pas de gros plan sur l'appareil
reproducteur : les images de la fiche sont vues par tous).

## Bande-annonce

- MP4, H.264, son AAC ; 16:9 ; 1080p au moins, 2k au plus ;
- de 30 secondes à 2 minutes (VRC.Quest.Asset.7) ;
- image de couverture de la vidéo : 2560 × 1440 px, PNG 24 bits.

Que la bande-annonce soit obligatoire pour soumettre : **non confirmé** (la page donne ses caractéristiques, pas
son caractère obligatoire ; le tableau de bord le dira).

## Aperçu à 360° (facultatif)

Bande de cube 12288 × 2048 px (6:1) ou image équirectangulaire 7680 × 3840 px (2:1) ; JPEG (qualité 80 au moins),
PNG ou KTX.
