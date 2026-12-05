# Plan — publier « Le corps galaxie » sur le Meta Horizon Store

Point de départ : la v3 du 22 novembre 2026 (commit `a221ead`), application Godot 4.4.1 pour Quest 3,
identifiant `io.github.yamgrnt.corpsgalaxie`, version 0.3.0. Branche de travail : `claude/preparation-store`.

Chaque étape porte une étiquette :

- **[AGENT]** : faisable dans le dépôt, sans casque ni compte Meta.
- **[YAM]** : demande ta connexion, ton identité ou ton casque. Personne d'autre ne peut le faire.
- **[META]** : attente d'une réponse de Meta.

Les exigences de Meta changent souvent. Celles marquées « à vérifier » doivent être relues dans la documentation
officielle (developers.meta.com) avant d'être appliquées ; l'agent note la date et la page lue dans
`store/EXIGENCES.md`.

## Décision de départ : une première version sans connexion

La v1 du store sort **sans le guide en ligne** : pas de permission INTERNET, l'application n'ouvre aucune connexion.
Raisons : le relais n'a jamais été essayé contre l'API réelle, l'identifiant du casque part en clair, et le public
« Enfant » imposerait un consentement parental.
Le guide local (260 phrases comprises sur 260) reste. Le guide en ligne revient dans une version 1.1.

Confirmé le 5 décembre 2026, avec trois autres décisions :

- **application payante, 6,99 USD** (voir 4.7 et 6.1) ;
- **groupe d'âge « Mixed Ages »** (tous les âges admis par Meta : 10 ans et plus), décidé le même jour à la place de
  « Teens and Adults (13+) ». Le niveau « Enfant » garde son nom. Conséquences (`store/EXIGENCES.md` § 8) :
  l'application demande à Meta la tranche d'âge du compte (Platform SDK, étape 2.11), un Data Use Checkup devient
  nécessaire (4.4), et l'identifiant de l'application doit exister avant la fabrication (4.3, 4.6) ;
- **Quest 3 et Quest 3S** visés (extension OpenXR Vendors 4.2.2) ; Quest 2 et Quest Pro seulement après un essai sur
  ce matériel.

## Phase 1 — Corriger ce qu'un testeur de Meta verra en dix minutes [AGENT]

Défauts relevés par la revue du 5 décembre. Chacun est corrigé puis couvert par un essai automatique
(`--essai`, `outils/essai-guide.gd`).

| N° | Défaut | Correctif |
|---|---|---|
| 1.1 | Des questions sont exécutées comme des commandes (« pourquoi le cœur ne s'arrête jamais » coupe la voix) | Dans `guide.gd`, n'accepter les mots-commandes que sur une phrase courte ou sans marqueur de question ; exiger un verbe pour « sommeil » et « corps humain ». Ajouter ces phrases aux 260 de l'essai |
| 1.2 | Recentrer pendant une étape de visite la bloque 30 s | `_recentrer` relance `_etape_visite(visite.i)` si l'étape n'est pas arrivée |
| 1.3 | Image fausse (cellule géante) après « Revenir au corps » | Numéro de génération passé au fil de calcul ; `_appliquer` jette un résultat périmé |
| 1.4 | Une pause système fait sauter l'étape de visite | Mettre le lecteur en pause au lieu de le taire, ou rejouer l'étape au retour |
| 1.5 | Un pincement dans le vide attrape le corps | Rebrancher `_a_portee` au début d'une saisie |
| 1.6 | « Revenir au corps » ne remet pas tout au départ | `_interrompre()`, proposition et annonce d'arrivée remises à zéro, filtre remis à « tout » |
| 1.7 | Quatre filtres et la visite des échelles inaccessibles à la voix | Compléter `FILTRES` et `THEMES` depuis `contenus.json` ; retirer les entrées mortes de `PROCHES` |
| 1.8 | Un « oui » pendant une visite part hors itinéraire ; le tutoriel reste ouvert | `_arreter_visite(false)` dans « oui » ; `tuto = null` dans `_lancer_visite` |
| 1.9 | Écran noir au lancement tant que la tête n'est pas immobile | Afficher un message d'attente dès la première image, délai maximal de 3 s |
| 1.10 | Menu inaccessible avec la seule manette droite | Ouvrir le menu aussi par un bouton de la manette droite |
| 1.11 | Aucun plafond sur `dt` après une pause | Borner `dt` à 0,05 s |
| 1.12 | Code mort | Retirer `_reponse_api`, `_jouer_impro`, `sous_menu`, `angle_but`, `p_visites`, `p_filtres`, `p_mini`, `_re_non_alnum` |

Non corrigeable sans casque, à essayer en phase 5 : commandes vocales pendant que le guide parle, validité
des articulations de la main, attribution du clic au bon pointeur.

## Phase 2 — Mettre le projet aux normes du store [AGENT]

- **2.1 Exigences à vérifier** dans la documentation officielle, et consignées dans `store/EXIGENCES.md` :
  niveau d'API Android visé et minimal, signature (schéma v2), architecture 64 bits, liste à jour des
  contrôles « VRC », vérification de droits (« entitlement check ») exigée ou non pour une application
  gratuite, prise en charge du Quest 3S, fréquence d'images exigée.
- **2.2 Export de publication** : un préréglage « release » dans `export_presets.cfg` (non débogable),
  `version/code` incrémenté à chaque envoi, `version/name` passé à 1.0.0.
- **2.3 Signature** : la clé définitive n'entre jamais dans le dépôt. La chaîne GitHub Actions la lit depuis
  des secrets (`CLE_STORE_BASE64`, `CLE_STORE_MOTDEPASSE`, `CLE_STORE_ALIAS`). `essai.keystore` ne sert
  plus qu'aux versions de test. Procédure de création de la clé écrite dans `store/SIGNATURE.md`.
- **2.4 Chaîne de fabrication** : un second flux `store.yml`, lancé à la main, qui produit l'APK de
  publication signé et, si le secret `META_APP_ID` / `META_APP_SECRET` existe, l'envoie sur le canal ALPHA
  avec l'outil en ligne de commande de Meta.
- **2.5 Icône et lancement** : `config/icon` dans `project.godot`, icône adaptative Android, écran de
  lancement.
- **2.6 Permissions** : INTERNET retirée du préréglage de publication ; le code du guide en ligne reste mais
  n'est jamais joignable (`adresse` vide). RECORD_AUDIO conservée, demandée à l'usage, avec une phrase
  d'explication avant la demande.
- **2.7 Micro** : fermer le micro ouvert par « Dis-le-moi » à la fin de l'introduction.
- **2.8 Crédits et licences dans l'application** : un écran « À propos » dans le menu (voix SIWIS CC-BY,
  modèle de reconnaissance vocale et sa licence, Godot, extension OpenXR). Vérifier que la licence du modèle
  vocal autorise la distribution dans une application du store.
- **2.9 Avertissement** : une ligne dans « À propos » — contenu éducatif, fausses couleurs, ne remplace pas
  un avis médical.
- **2.10 Performance, sans casque** : uniformes globaux pour le projecteur et le masque, une seule matière
  partagée, fil de calcul réutilisé, clé de calcul moins sensible aux micro-mouvements de la tête. Mesure
  réelle en phase 5.

- **2.11 Tranche d'âge du compte (« Mixed Ages »)** : extension Godot Meta Toolkit 1.0.3 ajoutée par `store.yml`
  (jamais commitée) ; `godot/age.gd` initialise le Platform SDK avec l'identifiant de l'application, puis appelle
  Get Age Category une fois par séance, sans rien bloquer. La réponse ne sert qu'à présélectionner le public du menu
  de départ (« Enfant » pour un compte de 10–12 ans, ou faute de réponse) ; elle n'est ni enregistrée ni transmise.
  Sans identifiant, hors casque et pendant les essais, rien n'est appelé. Fait ; reste à essayer au casque (5.2).

## Phase 3 — Préparer la fiche du store [AGENT]

Tout est rédigé dans `store/fiche/`, prêt à copier dans le tableau de bord.

- **3.1 Textes**, en français et en anglais : nom, description courte, description longue, mots-clés,
  nouveautés de la version.
- **3.2 Politique de confidentialité**, en français et en anglais, publiée en page web (GitHub Pages du
  dépôt). Contenu : aucune donnée ne quitte le casque, la voix est traitée sur l'appareil, aucun compte,
  aucun traceur. Le nom de l'éditeur et l'adresse de contact sont laissés à remplir par toi.
- **3.3 Liste des images et vidéos exigées**, avec les dimensions exactes relues dans la documentation
  (logo, couverture en plusieurs formats, cinq captures au moins, bande-annonce). Les captures et la vidéo
  se font au casque : voir 5.4.
- **3.4 Réponses préparées** pour la classification d'âge (questionnaire IARC), le niveau de confort,
  les modes de jeu (assis, debout), les entrées (mains, manettes), la catégorie (éducation), les langues,
  le prix.
- **3.5 Notes pour les testeurs de Meta** : comment parcourir l'application en cinq minutes.

## Phase 4 — Ouvrir le compte et l'application chez Meta [YAM]

Ces étapes exigent ta connexion et une pièce d'identité : je ne peux pas les faire à ta place, et aucun
ordinateur n'est relié à cette session.

- **4.1 Compte développeur** : sur https://developers.meta.com/horizon/ , te connecter avec ton compte
  Meta, créer une organisation (un nom d'éditeur, visible sur le store).
- **4.2 Vérification de l'organisation** : dans le tableau de bord, « Org Verification » → « Start
  verification ». Sans société, choisir la vérification de l'administrateur (pièce d'identité). Obligatoire
  avant toute publication. **[META]** délai de réponse variable.
- **4.3 Créer l'application** : « Create New App », plateforme Meta Horizon OS, nom « Le corps galaxie ».
  Noter l'identifiant de l'application (**App ID**, tableau de bord → Development → API) : l'application en a besoin
  pour demander la tranche d'âge, il doit donc être déposé dans les secrets (4.6) **avant** la première fabrication.
- **4.4 Déclaration d'usage des données** (« Data Use Checkup », DUC) : **nécessaire**. Tableau de bord → fiche de
  l'application → Data Use Checkup ; demander deux fonctions, et seulement celles-là : **« User ID »** et
  **« User Age Group »** (textes prêts dans `store/fiche/reponses.md`). Il faut le rôle d'administrateur. Meta relit
  la politique de confidentialité à cette occasion : publier d'abord `docs/` (GitHub Pages) avec ton nom d'éditeur et
  ton adresse de contact, et coller son adresse dans la fiche.
  - Avant la première soumission à la revue, la demande est approuvée automatiquement ; ensuite, toute nouvelle
    demande attend une revue. Faire donc le DUC **avant** de soumettre, et le relire juste avant.
  - **À renouveler chaque année** (« Submit Recertification »), sinon l'application est retirée du store. À noter
    dans ton agenda le jour de l'approbation.
  - Si le tableau de bord refuse le DUC tant qu'aucune version n'a été envoyée (**non confirmé**) : lancer d'abord
    `store.yml` (5.1), puis revenir ici. En attendant, l'appel échoue sans gêner l'utilisateur.
- **4.5 Clé de signature** : la créer sur ton PC en suivant `store/SIGNATURE.md`, la garder en deux copies
  hors du dépôt, puis déposer les trois secrets dans GitHub (Settings → Secrets and variables → Actions).
  Une clé perdue interdit toute mise à jour.
- **4.6 Secrets d'envoi** : déposer `META_APP_ID` et `META_APP_SECRET` (tableau de bord → API) dans les
  secrets GitHub, pour que la chaîne envoie les versions toute seule. `META_APP_ID` est aussi inscrit dans
  l'application par la chaîne : sans lui, l'APK fabriqué ne demande pas la tranche d'âge et ne doit pas être soumis.
  Avant le premier lancement de `store.yml` : **dépôt privé** (l'APK d'une application payante ne doit pas être téléchargeable), voir `store/SIGNATURE.md`.
- **4.7 Informations financières** : **nécessaires** (application payante). Tableau de bord → Team → Payment
  Information → Add Payment Information : pays et type d'entité, nom, adresse, numéro fiscal, date de naissance du
  titulaire, compte bancaire **au même nom que le compte développeur**, formulaire fiscal américain (W-8BEN pour un
  particulier hors États-Unis). Les informations fiscales ne se corrigent pas après envoi : les relire avant.

## Phase 5 — Essais au casque [YAM], corrections [AGENT]

- **5.1** Lancer le flux `store.yml` : la version part sur le canal ALPHA, déclarée « Mixed Ages ». T'inviter comme
  testeur, installer depuis le store sur le Quest 3, et sur un **Quest 3S** (le tien ou un prêt : il est déclaré, il
  doit être essayé). C'est le premier export Android avec l'extension du Platform SDK : si le flux échoue à l'étape
  « Fabriquer » ou « Vérifier l'APK », me rapporter le message.
- **5.2 Liste d'essai** fournie dans `store/ESSAI-CASQUE.md` : fréquence d'images (outil OVR Metrics),
  mains, manettes, menu de paume, réalité mixte, micro, pause et reprise, bouton Meta, sortie de
  l'application, vingt minutes d'usage sans chauffe ni chute d'images, et la **tranche d'âge** (§ 13 : compte adulte,
  compte de test enfant, casque hors ligne).
- **5.3** Tu me rapportes ce qui échoue ; je corrige ; nouvel envoi. On répète jusqu'à une liste verte.
- **5.4** Captures d'écran et vidéo de présentation, prises au casque aux formats de 3.3.
- **5.5 Relecture humaine** des textes scientifiques signalés comme douteux (`science/validation.md`).

## Phase 6 — Soumission et publication

- **6.1 [YAM]** Remplir la fiche avec les textes de `store/fiche/`, téléverser les images, répondre au
  questionnaire d'âge, déclarer le groupe d'âge **« Mixed Ages »** (fenêtre « Age Group Self-Certification »), relire
  le Data Use Checkup (4.4), choisir les pays et le prix : 6,99 USD.
- **6.2 [YAM]** Passer la version du canal ALPHA au canal de production, puis « Submit for review ».
- **6.3 [META]** Revue technique et de contenu. En cas de refus, Meta cite le contrôle échoué.
- **6.4 [AGENT]** Corriger le point refusé, nouvel envoi, nouvelle soumission.
- **6.5 [YAM]** Publier.

## Après la publication

- Chaque année : renouveler le Data Use Checkup (4.4). Avant le 1er janvier 2027 : faire vérifier ce que la loi
  californienne (CDAAA) demande de plus (`store/EXIGENCES.md` § 8).
- Version 1.1 : guide en ligne (relais essayé pour de bon, HTTPS, identifiant aléatoire par installation,
  consentement, quotas durables, politique de confidentialité mise à jour, déclaration de données refaite).
- Corrections du modèle 3D partagé avec la version web (muscle lisse, nombre d'atomes des molécules).

## Ce dont j'ai besoin de toi, dans l'ordre

1. ~~Ton accord sur la v1 sans connexion.~~ Donné.
2. Le nom d'éditeur à afficher sur le store et une adresse de contact publique pour la politique de
   confidentialité.
3. ~~Gratuit ou payant, et à quel prix.~~ Payant, 6,99 USD.
4. ~~Le groupe d'âge et le nom du public « Enfant ».~~ « Mixed Ages » ; « Enfant » garde son nom.
5. Les étapes de la phase 4, dans cet ordre :
   1. compte développeur et vérification de l'organisation (4.1, 4.2) ;
   2. créer l'application et noter son **App ID** (4.3) ;
   3. nom d'éditeur et adresse de contact dans les deux pages de confidentialité, GitHub Pages activé (point 2) ;
   4. Data Use Checkup : « User ID » et « User Age Group » (4.4) ;
   5. clé de signature et ses trois secrets (4.5) ;
   6. secrets `META_APP_ID` et `META_APP_SECRET`, dépôt en privé (4.6) ;
   7. informations financières (4.7) — peut se faire en parallèle ;
   8. seulement alors, lancer `store.yml` (5.1).
6. Les essais au casque, dont la tranche d'âge (`store/ESSAI-CASQUE.md` § 13), sur un Quest 3 et un Quest 3S.
7. Faire relire par un juriste ce que COPPA et la loi californienne imposent pour les 10–12 ans
   (`store/EXIGENCES.md` § 8 : non confirmé).
