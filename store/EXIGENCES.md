# Exigences du Meta Horizon Store — relevé du 5 décembre 2026

Chaque ligne vient d'une page officielle lue le **5 décembre 2026**. La colonne « Source » donne la page ; son
adresse complète est `https://developers.meta.com/horizon/resources/<page>/` (sauf mention contraire ; le site
redirige aujourd'hui vers `https://developers.meta.com/vr/resources/<page>/`), et la date entre parenthèses est celle de la dernière mise à jour affichée par Meta. « Non confirmé » veut dire : aucune page
officielle trouvée, rien n'a été appliqué au projet sur ce point.

Ces règles changent souvent : relire la liste des contrôles (`publish-quest-req`) avant chaque soumission.

État : **conforme** (vérifié dans le dépôt), **casque** (ne se vérifie qu'au casque, voir `ESSAI-CASQUE.md`),
**toi** (se règle dans le tableau de bord), **à faire**.

## 1. Paquet et manifeste

| Exigence | Valeur lue | Source | Dans le projet | État |
|---|---|---|---|---|
| Niveau d'API visé (`targetSdkVersion`) | 34 exigé pour une application immersive | `publish-mobile-manifest` (30 nov. 2026) | `gradle_build/target_sdk="34"` | conforme |
| Niveau d'API minimal (`minSdkVersion`) | 32 recommandé ; 29 à 34 acceptés | `publish-mobile-manifest` | `gradle_build/min_sdk="32"` | conforme |
| `installLocation` | `auto` | `publish-mobile-manifest` | valeur du modèle Android de Godot 4.4.1 (`platform/android/java/app/AndroidManifest.xml`) | conforme |
| Suivi de tête | `<uses-feature android:name="android.hardware.vr.headtracking" android:required="true" android:version="1"/>` pour une application immersive | `publish-mobile-manifest` | l'extension OpenXR Vendors 4.2.2 déclare encore `required="false"` (manifeste de son AAR Meta) ; corrigé par `addons/galaxie_voix/export_plugin.gd`, qui remplace la ligne | à vérifier sur l'APK fabriqué (`aapt dump badging`, fait par `store.yml`) |
| Non débogable | `android:debuggable` faux ou absent | `publish-mobile-manifest` | préréglage « Store » exporté avec `--export-release` | conforme |
| Activité de lancement | action `MAIN`, catégorie `com.oculus.intent.category.VR` (OpenXR) | `publish-mobile-manifest` | ajoutées par l'extension OpenXR Vendors (`meta_export_plugin.cpp`) | conforme |
| Hors des applications récentes | `android:excludeFromRecents="true"` sur l'activité de lancement | `publish-mobile-manifest` | `package/exclude_from_recents=true` dans « Store » (était `false`) | conforme |
| Appareils pris en charge | `com.oculus.supportedDevices` : `quest2`, `questpro`, `quest3`, `quest3s`, `vrglasses`, séparés par `\|` | `publish-mobile-manifest` | `quest3\|quest3s` (voir § 7) ; contrôlé par `outils/verifier-apk.sh` | à vérifier sur l'APK fabriqué ; essai sur un Quest 3S : casque |
| Nom | `android:label` = nom de l'application, unique sur la plateforme | `publish-mobile-manifest` | « Le corps galaxie » | unicité : toi, à la création |
| Signature | schéma v2 ; toutes les mises à jour signées par le même certificat ; vérifier avec `apksigner verify --verbose` | `publish-mobile-app-signing` (31 juil. 2024), `vrc-quest-packaging-2` | signature Gradle de Godot, vérifiée par `store.yml` avant tout envoi | à vérifier au premier lancement de `store.yml` |
| Architecture | 64 bits seulement | `vrc-quest-packaging-6` | `arm64-v8a` seul | conforme |
| Taille | APK < 1 Go (fichier d'extension OBB < 4 Go) | `vrc-quest-packaging-5`, `publish-upload-overview` (26 mars 2026) | environ 65 Mo d'extension vocale + les enregistrements (390 Mo en WAV avant compression) ; mesuré par `store.yml` | à vérifier |
| Moteur et SDK pris en charge, chargeur OpenXR de Khronos | exigé | `vrc-quest-packaging-4` | Godot 4.4.1 + OpenXR Vendors 4.2.2 (chargeur Khronos) | Godot n'est pas nommé dans la page : **non confirmé** |
| Fonctions Android absentes des casques | interdites | `vrc-quest-packaging-3` | aucune déclarée | conforme |

## 2. Permissions

| Exigence | Valeur lue | Source | Dans le projet | État |
|---|---|---|---|---|
| Permissions minimales | chaque permission déclarée doit servir ; aucune permission interdite | `vrc-quest-security-2` (révisé le 30 mars 2026) | « Store » : `RECORD_AUDIO` seule, plus les permissions Meta du suivi des mains et du passthrough ajoutées par l'extension | conforme |
| Refus d'une permission | pas de plantage ; un message explique ce qui manque, ou l'application continue | `vrc-quest-security-2` | refus du micro : phrase « Je n'ai pas accès au micro… », les boutons restent | casque |
| `RECORD_AUDIO` | permission **soumise à revue** : justification demandée à la soumission (« VOIP or other features that need microphone access ») | `permissions-review-required` (26 nov. 2025) | justification prête dans `fiche/reponses.md` | toi |
| `INTERNET` | absente de la liste interdite comme de la liste soumise à revue | `permissions-prohibited` (30 avr. 2025), `permissions-review-required` | absente du préréglage « Store » : l'application n'ouvre aucune connexion elle-même. Le Platform SDK (tranche d'âge) en a-t-il besoin ? **Non confirmé**, voir § 8 | conforme ; appel de tranche d'âge sans cette permission : casque |
| Moment de la demande du micro | **non confirmé** : aucune page lue n'impose de la demander à l'usage plutôt qu'au lancement | — | demandée à l'usage, après une phrase d'explication (choix du projet) | — |

## 3. Comportement (contrôles « VRC »)

Liste complète : `publish-quest-req` (25 nov. 2026). Seuls les contrôles **exigés** d'une application immersive sont
repris ; les contrôles conseillés suivent.

| Contrôle | Exigence | Source | Dans le projet | État |
|---|---|---|---|---|
| Performance.1 | fréquence d'affichage 72, 80, 90, 96, 100 ou 120 Hz ; le rendu ne doit pas rester longtemps sous 60 images par seconde (hors écran de chargement et menu système) | `vrc-quest-performance-1` | 90 Hz demandés si disponibles, budget de points adaptatif | casque (OVR Metrics) |
| Performance.3 | image suivie par la tête dans les 4 s après le lancement, ou indicateur de chargement en VR | `vrc-quest-performance-3` | message d'attente dès la première image, départ au plus tard après 3 s | casque |
| Functional.1 | ni plantage ni blocage | `vrc-quest-functional-1` | essais automatiques : 148 voyages | casque |
| Functional.2 | une application solo se met en pause quand le système le demande (menu universel) | `vrc-quest-functional-2` | `_activer(false)` : voix, sons, gestes et calcul suspendus | casque |
| Functional.3 | l'utilisateur n'est jamais coincé | `vrc-quest-functional-3` | « Revenir au corps » et « Recentrer » toujours accessibles (boutons, B/Y, voix) | casque |
| Functional.4 | pas de perte des données de l'utilisateur | `vrc-quest-functional-4` | seuls les réglages sont enregistrés (`user://reglages.json`) | conforme |
| Functional.5 | suit la position et l'orientation de la tête | `vrc-quest-functional-5` | OpenXR, espace « sol local » | casque |
| Functional.9 | en espace local, un appui long sur le bouton Meta réoriente l'avant | `vrc-quest-functional-9` | signal `pose_recentered` → `_recentrer()` | casque |
| Functional.12 | fonctionne pour plusieurs comptes du même casque | `vrc-quest-functional-12` | aucun compte propre à l'application, réglages par compte Android ; la tranche d'âge est redemandée à chaque lancement, donc pour le compte du moment | casque |
| Functional.14 | une application qui peut se lancer en passthrough affiche un chargement en passthrough | `vrc-quest-functional-14` | l'application se lance en VR ; la réalité mixte est une option activée ensuite | à confirmer au casque |
| Input.4 | perte du focus : le rendu continue, mains et manettes cachées, entrées ignorées | `vrc-quest-input-4` | `session_visible` → perles des mains cachées, gestes ignorés, rendu maintenu | casque |
| Input.7 | passage mains ↔ manettes respecté | `vrc-quest-input-7` | les deux sont lues à chaque image | casque |
| Input.8 | le geste système (paume ouverte vers le casque, pincement) ne déclenche rien dans l'application | `vrc-quest-input-8` | **non vérifiable sans casque** : le menu de paume et le pincement de l'application peuvent entrer en conflit | casque, priorité haute |
| Tracking.1 | la fiche déclare assis, debout ou espace libre, et l'application le respecte (assis : rien au sol, pas plus de 90° de rotation) | `vrc-quest-tracking-1` | voir `fiche/reponses.md` | casque |
| Tracking.2 | les entrées déclarées dans la fiche fonctionnent toutes | `vrc-quest-tracking-2` | mains et manettes | casque |
| Privacy.1 à 4 | politique de confidentialité en HTTPS, publique, propre à l'éditeur, nommant l'application ; dit quelles données sont traitées, pourquoi, et comment en demander l'effacement — ou qu'aucune n'est collectée | `vrc-quest-privacy-1` (25 nov. 2026), `-2`, `-3`, `-4`, `policy/privacy-policy` (16 déc. 2025 ; adresse : `https://developers.meta.com/horizon/policy/privacy-policy/`) | `docs/confidentialite.html` ; GitHub est cité parmi les hébergements acceptés | toi (éditeur, contact, activer GitHub Pages) |
| Privacy.5 | l'équipe et l'application passent les contrôles de protection des données | `vrc-quest-privacy-5` | — | toi |
| Content.1 à 3 | respect des règles de contenu ; la fiche correspond au contenu | `publish-quest-req`, `https://developers.meta.com/horizon/policy/content-guidelines/` | voir § 6 | toi |
| Publishing.1 | l'adresse du site de l'application mène à une page valide | `vrc-publishing-1` | `docs/index.html` (GitHub Pages) | toi |
| Publishing.2 à 8 | liens d'assistance et de conditions valides s'ils sont fournis ; nom, descriptions et mots-clés conformes ; marques de Meta | `publish-quest-req` | textes dans `fiche/` sans marque de Meta | conforme |
| Asset.1, 2, 5, 6, 7, 9 | logo sur fond transparent ; couvertures sans texte superflu ; captures fidèles, sans logo ni texte ajouté ; aucun casque ni manette d'une autre plateforme ; bande-annonce de 2 min au plus | `publish-quest-req`, `asset-guidelines` | `fiche/images.md` | toi |

Contrôles **conseillés** (non bloquants) et écarts connus :

| Contrôle | Conseil | Dans le projet |
|---|---|---|
| Security.1 | vérification de droits (« entitlement check ») dans les 10 s. Le contrôle dit : « Apps are not required to perform a platform entitlement check » (`vrc-quest-security-1`) ; mais, pour qui se sert du Platform SDK : « An entitlement check is required when you use platform features » (`documentation/native/ps-requirements`, 10 oct. 2026) | faite au lancement, juste après l'initialisation du Platform SDK (`godot/age.gd`) ; elle marche sans connexion et ne demande pas de DUC (`ps-entitlement-check`, 21 oct. 2026). Son résultat est noté **sans conséquence** : un échec ne ferme pas l'application (choix prudent tant que rien n'a été essayé au casque). Bloquer une copie non achetée reste à décider |
| Performance.4 | échelle de rendu d'au moins 85 % | à mesurer au casque |
| Input.1 | menu sur le bouton menu de la manette gauche | fait (et B/Y tenu, paume) |
| Input.2 | saisir avec la gâchette du majeur | fait |
| Functional.10 | éviter l'interface fixée à la tête | écart : le message d'attente du lancement suit la tête 3 s au plus (c'est l'indicateur de chargement de Performance.3) |
| Functional.13 | langue du système, anglais par défaut | écart : application en français seulement |
| Accessibility.1, 4 | utilisable sans le son ; d'une seule main | sous-titres et cartes ; une seule manette suffit |
| Audio.1 | son spatialisé | non |

## 4. Compte, données et envoi

| Exigence | Valeur lue | Source | État |
|---|---|---|---|
| Vérification de l'organisation | obligatoire avant de publier ou de mettre à jour ; « Admin verification » par pièce d'identité, conseillée aux indépendants, « typically completed within minutes » ; ou vérification d'entreprise | `publish-organization-verification` (24 août 2026) | toi |
| Déclaration d'usage des données (« Data Use Checkup ») | exigée pour les applications qui utilisent des fonctions du Platform SDK listées dans son tableau 1. Ligne « User age group » : fonctions **User ID** et **User Age Group**. Soumise par un administrateur ; Meta y relit la politique de confidentialité ; **à renouveler chaque année**, sous peine de retrait du store. Tant que l'application n'a pas été soumise à la revue, une demande est approuvée automatiquement (accès provisoire) | `publish-data-use` (2 déc. 2026), `documentation/native/ps-requirements` (10 oct. 2026) | **toi** : DUC à remplir avec ces deux fonctions, avant la soumission (plan, 4.4). Sans cet accord, l'appel de tranche d'âge échoue (« Get the user's age category : Fails », `ps-requirements`) et l'application continue avec le choix prudent |
| Questions sur le traitement des données | posées dans le cadre du DUC ; leur contenu n'a pas été relu : **non confirmé** | `data-handling-questions` (2 juil. 2026) | toi ; faits utiles dans `fiche/reponses.md` |
| Groupe d'âge | auto-certification **obligatoire** : « Teens and Adults (13+) », « Mixed Ages » ou « Children (under 13) ». Moins de 10 ans interdits. « Mixed Ages » impose l'API Get Age Category (Platform SDK). Aucune publicité | `age-groups` (28 oct. 2026) | **décidé le 5 décembre 2026 : « Mixed Ages »**, `MIXED_AGES` dans `store.yml` ; même choix à faire par toi dans le tableau de bord. Détail : § 8 |
| Classification IARC | questionnaire obligatoire, avec une adresse de contact | `publish-app-metadata`, `age-groups` | toi. Le contenu du questionnaire n'est pas public : **non confirmé** |
| Création de l'application | « Create a New App », plateforme « Meta Horizon Store » ; le nom doit être libre | `publish-create-app` (27 oct. 2026) | toi |
| Canaux | ALPHA, BETA, RC sur invitation ; Production déclenche la revue. Toute version envoyée, même en ALPHA, doit respecter les règles de paquet | `publish-release-channels` (1er déc. 2026) | — |
| Envoi en ligne de commande | `ovr-platform-util upload-quest-build --app-id … --app-secret … --apk … --channel alpha --age-group …` ; la version Linux est « experimental » ; sans `--age-group`, l'envoi reste en brouillon | `publish-reference-platform-command-line-utility` (20 juil. 2026) | `store.yml` |
| Identifiants d'envoi | tableau de bord → Development → API : « App ID » et « App Credentials » | même page | toi (secrets `META_APP_ID`, `META_APP_SECRET`). L'App ID sert aussi **dans** l'application (initialisation du Platform SDK) : il doit exister avant la fabrication |
| Délai de revue | soumettre au moins deux semaines avant la date voulue | `publish-submit` (8 mai 2026) | — |
| Prix | gratuit, ou de 0,99 à 299,99 USD (« the minimum MSRP for apps and add-on content is $0.99 », « the maximum MSRP for apps is $299.99 ») ; modifiable après la soumission | `monetization-pricing` (30 mars 2026) | **décidé : 6,99 USD**. Présence de 6,99 dans la liste déroulante « MSRP » : **non confirmé** |
| Prix par pays | le prix se choisit en USD ; par pays : « Default » (taux de change, mis à jour automatiquement), « Custom price », ou « Suggested conversion » (Australie, Canada, zone euro, Japon, Corée du Sud, Royaume-Uni). Prix affiché taxe comprise hors États-Unis et Canada | `monetization-country-specific-pricing` (30 mars 2026) | toi (onglet Pricing de la soumission) |
| Changement de prix | 30 jours d'attente entre deux changements ; certains pays imposent de maintenir un prix (indiqué dans le formulaire) | `publish-account-management-bank-tax` (13 mai 2026), `monetization-country-specific-pricing` | — |
| Part prélevée par Meta | « platform fee (30% unless otherwise agreed) », retirée après les taxes de vente ; solde versé en USD à la fin du cycle mensuel. Meta reverse la TVA pour l'UE et, entre autres, la Suisse | `publish-account-management-bank-tax` (13 mai 2026) | — |
| Informations de paiement | obligatoires pour vendre : pays, type d'entité, nom, adresse, numéro fiscal, titulaire, compte bancaire au nom du compte développeur, formulaire W-8 ou W-9 ; les informations fiscales ne se corrigent plus après envoi | même page | toi (Team → Payment Information) |
| Seuil ou délai du premier versement | **non confirmé** (rien dans les pages lues) | — | — |

## 5. Fiche

| Élément | Valeur lue | Source |
|---|---|---|
| Nom | 40 caractères au plus | `publish-app-metadata` |
| Description courte | 500 caractères au plus | `publish-app-metadata` |
| Description longue | 1500 caractères au plus | `publish-app-metadata` |
| Mots-clés | facultatifs ; nombre maximal **non confirmé** | `publish-app-metadata` |
| Catégorie et genres | « Games » ou « Apps » ; un genre principal, deux secondaires au plus. Pour « Apps » : Learning (sous-genres Education, Hands-on training), Medical, Media, Travel & Exploration… | `publish-taxonomy-guidelines` (6 oct. 2025) |
| Autres champs | modes de jeu, manettes prises en charge, aire de jeu, modes du joueur, niveau de confort, connexion Internet, langues ; éditeur, site web, politique de confidentialité, assistance (facultatif) | `publish-app-metadata` |
| Niveaux de confort | le champ existe ; ses valeurs et leurs critères ne figurent dans aucune page lue : **non confirmé** | `product-details-pages` |
| Images et vidéo | dimensions dans `fiche/images.md` | `asset-guidelines` (25 nov. 2026) |

## 6. Contenu

- « Health-related claims or content that relates to the diagnosis, mitigation, cure, or treatment of a disease or
  medical condition » est encadré ; le contenu « primarily for educational, documentary, scientific or artistic
  purposes » peut être accepté (`policy/content-guidelines`). Meta signale que les règles sur la santé et sur les
  jeunes publics sont celles qui font le plus souvent refuser une application (`publish-content-consider`).
  Dans le projet : avertissement dans « À propos » (contenu éducatif, fausses couleurs, pas un avis médical) et dans
  la description. Ne pas choisir le genre « Medical ».
- La nudité est tolérée jusqu'au seuil d'un film classé R, mais limitée dans les images de la fiche
  (`policy/content-guidelines`). Le corps est fait de points lumineux ; choisir des captures neutres.

## 7. Points propres au projet

- **Quest 3S** — visé depuis le 5 décembre 2026. L'extension OpenXR Vendors passe de 4.0.0 à **4.2.2-stable** dans
  les deux flux (`apk.yml`, `store.yml`). Lu le 5 décembre 2026 dans le dépôt GodotVR/godot_openxr_vendors :
  - `CHANGES.md` : 4.2.0 « Add `quest3s` to the list of supported devices » ; 4.2.2 « Fix crashes when using the
    plugin on Godot 4.4.x ». Les versions 4.x demandent Godot 4.4 ou plus (`README.md`,
    `compatibility_minimum = "4.4"` dans `plugin.gdextension`) ; les 5.x demandent Godot 4.6 : exclues. La 4.3.1 est
    la dernière des 4.x ; elle n'apporte rien dont le projet se sert (Android XR, assistant de configuration) et n'a
    donc pas été retenue.
  - `meta_export_plugin.cpp` (étiquette `4.2.2-stable`) : il n'y a **pas d'option séparée pour le Quest 3S** ;
    `meta_xr_features/quest_3_support=true` écrit `quest3|quest3s`. Le préréglage d'export n'a donc pas changé.
  - Le suivi de tête reste déclaré `required="false"` par l'AAR ; l'extension ne le passe à `true` que si
    `meta_xr_features/boundary_mode` vaut « Disabled ». Le correctif de `addons/galaxie_voix/export_plugin.gd` reste
    donc **nécessaire** (et ne fait pas doublon tant que la limite de jeu reste activée).
  - Vérifié sans casque : avec la 4.2.2 chargée par Godot 4.4.1 (Linux, `--headless --xr-mode off`), `--essai` finit
    par « ESSAI OK » et l'essai du guide donne 299 / 299. **Non vérifié** : l'export Android lui-même (pas de SDK
    Android dans la session ; `store.yml` le fera et `verifier-apk.sh` exige `quest3|quest3s`), et le comportement
    sur un Quest 3 et un Quest 3S réels.
  - Le Quest 3S a la même puce que le Quest 3 mais d'autres lentilles et une définition d'écran plus basse
    (**non confirmé** par une page officielle lue) : refaire sur lui au moins les § 1, 2, 5 et 10 de `ESSAI-CASQUE.md`.
- **Quest 2 et Quest Pro** — `quest_2_support` et `quest_pro_support` restent à `false` : **à n'activer qu'après un
  essai sur ce matériel** (puce plus lente : la fréquence d'images n'y a jamais été mesurée). De plus, le Quest Pro
  et le premier Quest « are not approved for users under 13 » (`age-groups`, 28 oct. 2026) : à revoir avant d'y
  proposer une application « Mixed Ages ».
- **Fréquence d'images** — voir Performance.1 ; 72 Hz au minimum sur Quest 3.
- **Écran de lancement du système** (`com.oculus.ossplash`) : option « instant splash screen » de l'extension ;
  aucune page lue ne l'exige. Non activée ; à essayer au casque.
- **Licence du modèle de reconnaissance vocale** — les modèles communautaires Kroko sont « CC-BY-SA licensed »
  (README de github.com/kroko-ai/kroko-onnx, lu le 5 décembre 2026) : la distribution, même commerciale, est
  permise avec attribution ; le partage à l'identique porte sur le modèle et ses dérivés. Numéro de version de la
  licence : **non confirmé** (la fiche du modèle sur huggingface.co n'a pas pu être lue).

## 8. Groupe d'âge : « Mixed Ages » (décision du 5 décembre 2026)

Le groupe d'âge déclaré est **« Mixed Ages »** : tous les âges que Meta admet, soit 10 ans et plus. Le niveau
d'explication « Enfant » garde son nom. Ce choix remplace « Teens and Adults (13+) », retenu plus tôt le même jour.

Pages lues le 5 décembre 2026 : `age-groups` (28 oct. 2026), `publish-data-use` (2 déc. 2026),
`publish-reference-platform-command-line-utility` (20 juil. 2026), `policy/data-use` (2 juil. 2026) et, sous
`https://developers.meta.com/horizon/documentation/native/`, `ps-get-age-category-api` (28 oct. 2026),
`ps-entitlement-check` (21 oct. 2026), `ps-requirements` (10 oct. 2026), `ps-setup` (1er oct. 2025),
`ps-get-started` (2 oct. 2026).

### Ce que « Mixed Ages » demande

- **API Get Age Category obligatoire** : « If your app is Mixed Ages, you must implement the Get Age Category API »
  (`age-groups`). **Délais, vérifiés** : « Within 30 days of self-certification: Implement the API, or risk removal
  from the Store or applicable release channels » ; « After 60 days without implementation: The app will lose access
  to certain Platform SDK features ». Une phrase de la même page limite l'obligation aux applications « mixed ages »
  qui veulent utiliser le Platform SDK ; le tableau et la « Key rule » disent « Required » sans condition : retenir
  l'obligation. Ici l'appel est dans l'application dès le premier envoi : le délai de 30 jours n'est pas utilisé.
- **Appel** : `ovr_UserAgeCategory_Get()` (Platform SDK 56.0 ou plus, Android, Quest 2, 3, 3S et Pro). « The Get Age
  Category API call should not interrupt the user experience. Call the API at least once per user session when the
  user is connected to the internet. Do not block users when they are offline or when the API call fails. You can
  cache the user's age group as a fallback when there is no network connection » (`ps-get-age-category-api`).
- **Réponses** : `CH` (10–12 ans), `TN` (13–17), `AD` (18 et plus), `UNKNOWN` ; les âges peuvent varier selon le
  pays. Un champ `detailed_age_category` (`CHILD`, `EARLY_TEEN`, `LATE_TEEN`, `ADULT`, `UNKNOWN`) s'ajoute pour la loi
  californienne (CDAAA) à partir du 1er janvier 2027 ; l'ancien champ « will continue to function as it does today ».
  Pour une application « Mixed Ages », Meta demande seulement d'examiner s'il faut distinguer les jeunes adolescents
  des plus âgés : ici non (aucune différence entre 13–15 et 16–17 ans). Le nouveau champ n'existe pas dans l'extension
  Godot (Platform SDK v77) : **non utilisé**.
- **Selon la réponse** : `CH` — « Child users under 13 cannot access certain Platform SDK features such as social
  features and multiplayer matchmaking », gérer leur absence sans erreur, respecter COPPA et les lois sur les données
  des enfants ; `TN` — contenu adapté ; `AD` — rien de plus ; `UNKNOWN` ou échec — « Do not block the user ».
- **Data Use Checkup obligatoire** : « This is a Platform SDK feature requiring Data Use Checkup ». Fonctions à
  demander : **User ID** et **User Age Group** (`publish-data-use`, tableau 1, ligne « User age group »). Voir § 4 :
  renouvellement annuel, approbation automatique avant la première soumission à la revue.
- **App ID dans l'application** : le Platform SDK s'initialise avec l'identifiant de l'application
  (`ovr_PlatformInitializeAndroidAsynchronous`, `ps-entitlement-check`) ; il se lit dans le tableau de bord,
  Development → API (`ps-setup`).
- **Vérification de droits** : « An entitlement check is required when you use platform features »
  (`ps-requirements`). Elle « does not require the user to be connected to the Internet » et « A failed entitlement
  check won't result in any action on its own » (`ps-entitlement-check`). Faut-il qu'elle réussisse avant
  Get Age Category ? **Non confirmé.**
- **Version obtenue sur le store** : « For regular users, access tokens are only granted for official versions of an
  app acquired from the Store » ; les membres de l'organisation peuvent se servir d'une version installée à la main
  (`ps-get-started`). L'appel ne s'essaie donc qu'avec une version du canal ALPHA ou un compte de l'équipe.
- **Essais** : « test both locally and in production » (`age-groups`) ; les comptes de test (`test-users`) peuvent
  appeler la fonction avant l'approbation du DUC.
- **Usage permis de la tranche d'âge** : « using User Data such as age group to improve the user experience in your
  Content is permitted » (`policy/data-use`, § 4.4). La politique de confidentialité doit décrire clairement ce que
  l'application fait des données reçues de Meta (§ 2.2) : c'est fait dans `docs/confidentialite.html`.
- **Comme pour tous les groupes** : aucune publicité ; moins de 10 ans interdits (« You must prevent them from
  accessing your Meta Quest app ») ; « disclose social features » ; respecter COPPA et le RGPD. Comment une
  application sans compte doit « empêcher » les moins de 10 ans : **non confirmé** (les comptes Meta de moins de
  10 ans n'existent pas). Les textes de la fiche ne visent personne en dessous de 10 ans.
- **Changement de groupe d'âge** (si l'application a déjà été déclarée 13+ dans le tableau de bord) : « Inform your
  users of the change » et « Update accompanying metadata and marketing materials » (`age-groups`).

### Faisabilité depuis Godot : vérifiée dans le code de l'extension

Extension **Godot Meta Toolkit**, dépôt `godot-sdk-integrations/godot-meta-toolkit`, étiquette `1.0.3-stable`
(commit `7fc223f`, 29 juillet 2025 ; aucune étiquette plus récente). Sources clonées et archive publiée
(`godotmetatoolkitaddon.zip`, SHA-256 `cbd23eb9…b27d879`) lues le 5 décembre 2026.

| Question | Réponse | Lu dans |
|---|---|---|
| L'appel de tranche d'âge existe-t-il ? | Oui : `MetaPlatformSDK.user_age_category_get_async()` ; réponse `MetaPlatformSDK_UserAccountAgeCategory.age_category` : 0 inconnu, 1 `CH`, 2 `TN`, 3 `AD` | `doc_classes/MetaPlatformSDK.xml` l. 997–1005 et 2060–2071 ; `doc_classes/MetaPlatformSDK_UserAccountAgeCategory.xml` ; `generate_platform_sdk_bindings.py` l. 381–382 ; symbole `ovr_UserAgeCategory_Get` présent dans `libgodot_meta_toolkit.so` (arm64) de l'archive |
| L'initialisation avec l'App ID ? | Oui : `MetaPlatformSDK.initialize_platform_async(app_id)` appelle `ovr_PlatformInitializeAndroidAsynchronous` | `toolkit/src/main/cpp/platform_sdk/meta_platform_sdk.cpp` l. 66–82 |
| Hors d'Android ? | L'appel rend `null` avec l'erreur « Can only initialize Meta Platform SDK when running on Android » | même fichier, l. 79 ; constaté sous Linux |
| Godot 4.4.1 ? | « requires Godot 4.3 or higher », `compatibility_minimum = "4.3"`. Chargée sans erreur par Godot 4.4.1 (Linux, sans affichage) **en même temps qu'OpenXR Vendors 4.2.2** : `--essai` → « ESSAI OK », 15 / 15 ; essai du guide → 299 / 299 | `README.md` l. 7 ; `demo/addons/godot_meta_toolkit/toolkit.gdextension` l. 4 |
| Conflit avec OpenXR Vendors ? | Aucun connu dans le code : l'extension est faite pour aller avec (son option d'export force `xr_features/enable_meta_plugin`, qui est l'option de Vendors) ; noms de greffon Android distincts ; aucune bibliothèque en double. Les signalements du dépôt n'ont pas pu être consultés : **non confirmé** au-delà du code | `meta_toolkit_export_plugin.cpp` l. 155–158 ; contenu des deux AAR |
| Entrées de manifeste imposées ? | Une seule : la déclaration du greffon (`org.godotengine.plugin.v2.GodotMetaToolkit`). **Aucune permission** | `toolkit/src/main/AndroidManifest.xml` ; manifeste de l'AAR publié |
| Permission INTERNET ? | Pas imposée par l'extension. Sa documentation dit seulement : « Many features of the Platform SDK require your exported project to have permission to access the internet », sans dire lesquelles. Le chargeur `libovrplatformloader.so` n'importe aucune fonction de réseau : il charge le Platform SDK installé dans le casque (`com.oculus.horizon`). Aucune page de Meta lue ne demande cette permission. **Non confirmé** pour l'appel de tranche d'âge : à essayer au casque | `docs/manual/platform_sdk/getting_started.rst` l. 26–29 ; symboles importés de la bibliothèque |
| Vérification de droits imposée ? | Non par l'extension (son exemple la fait, rien ne l'exige dans le code). Meta la demande : voir plus haut | `getting_started.rst` l. 44–48 |
| Piège | L'option d'export `meta_toolkit/enable_meta_toolkit`, si on l'active, ramène le niveau d'API visé à **32** et le minimal à 29 : contraire au § 1. Elle reste donc à faux. La bibliothèque Android est jointe à l'APK même ainsi (`_get_android_libraries` ne regarde pas l'option) | `meta_toolkit_export_plugin.cpp` l. 91–99 et 164–178 |

### Ce qui est intégré

- `godot/age.gd` : sur le casque seulement, si l'extension est là et si l'identifiant de l'application est renseigné,
  initialise le Platform SDK, fait la vérification de droits (notée, sans conséquence), puis demande la tranche d'âge,
  **une fois par séance**, sans rien afficher ni attendre. La réponse reste en mémoire vive : elle n'est ni écrite
  (pas même dans le journal du casque), ni envoyée.
- Identifiant de l'application : réglage de projet `galaxie/meta/id_application` (`godot/project.godot`), **vide dans
  le dépôt** ; `store.yml` l'inscrit à partir du secret `META_APP_ID`, après les essais. Vide : rien n'est appelé,
  l'application se comporte comme avant.
- Effet de la réponse, et c'est le seul : le public présélectionné au menu de départ.

  | Réponse | Public proposé |
  |---|---|
  | `CH` (10–12 ans) | « Enfant », à chaque lancement |
  | `TN`, `AD` | celui des réglages (« Curieux » la première fois) |
  | `UNKNOWN`, échec, pas encore de réponse | « Enfant » si le visiteur n'a encore jamais choisi ; sinon son choix précédent |
  | rien n'est demandé (pas d'identifiant, hors casque) | comme avant |

  Le visiteur garde la main : s'il choisit lui-même un public dans le menu, la réponse n'y touche plus ; une fois
  « Démarrer » validé, plus rien ne change. Le choix validé est enregistré comme avant (`user://reglages.json`) ; la
  tranche d'âge, jamais. La mise en mémoire de la dernière réponse, permise par Meta, n'est **pas** faite, pour ne
  rien conserver.
- **Aucune fonction sociale**, vérifié dans le code : pas d'échange entre utilisateurs, pas de multijoueur, pas de
  classement, pas de partage, pas de contenu créé par les utilisateurs, pas de lien vers l'extérieur, pas d'achat
  intégré. Le seul code de réseau est `guide_api.gd` (guide en ligne), injoignable sur le casque : adresse vide
  (essai n° 12) et pas de permission INTERNET. Il n'y a donc rien à fermer pour un compte `CH`.
- `store.yml` : télécharge l'extension (empreinte contrôlée), `--age-group MIXED_AGES`. `apk.yml` (versions de test)
  ne la télécharge pas : la tranche d'âge y est inerte.
- `outils/verifier-apk.sh` : exige les deux bibliothèques du Platform SDK et la déclaration du greffon, le niveau
  d'API 34, et refuse toujours la permission INTERNET.
- Essai automatique n° 15 (`--essai`) : faux Platform SDK qui répond `CH`, `TN`, `AD`, `UNKNOWN`, échoue à
  l'initialisation, échoue à l'appel ou ne rend rien ; inertie sans identifiant, sans extension, hors casque et en
  essai ; un seul appel par séance ; rien d'écrit dans les réglages.

### Ce qui n'a pas pu être vérifié sans casque ni SDK Android

1. **L'export Android** avec les deux extensions (pas de SDK Android dans la session) : `store.yml` le fera,
   `verifier-apk.sh` contrôle le résultat.
2. **L'appel réel** : initialisation, vérification de droits, tranche d'âge, sur un Quest 3 et un Quest 3S, avec une
   version installée depuis le canal ALPHA (`ESSAI-CASQUE.md` § 13).
3. **Sans permission INTERNET** : si l'appel échoue pour cette raison, ajouter `permissions/internet=true` au
   préréglage « Store » et retirer le refus de `verifier-apk.sh` ; l'adresse du relais reste vide sur le casque, le
   guide en ligne reste injoignable. La politique de confidentialité et la fiche devront alors le dire.
4. **Fil d'exécution** : l'extension garde l'environnement Java reçu au démarrage et s'en sert plus tard
   (`meta_platform_sdk.cpp` l. 86–89 et 71). Sa démonstration fait de même ; non essayé avec Godot 4.4.1.
5. **Licence du Platform SDK** : l'extension est sous licence MIT (`LICENSE.txt`, créditée dans « À propos » et
   `docs/licences.html`) ; elle embarque `libovrplatformloader.so`, soumis aux conditions de licence des SDK de Meta,
   qui n'ont pas été relues : **non confirmé**.
6. L'avertissement « ObjectDB instances leaked at exit » apparaît à la fermeture quand l'extension est chargée
   (Linux, sans affichage) ; sans conséquence constatée.

### COPPA et les 10–12 ans

Meta renvoie à la page de la FTC « Complying with COPPA: Frequently Asked Questions » sans dire quoi écrire. Cette page
n'a **pas pu être lue** depuis la session (accès refusé) : ce que COPPA impose à cette application est donc
**non confirmé**. Faits utiles à qui le vérifiera : l'éditeur ne reçoit aucune donnée ; l'application ne demande ni
nom, ni âge, ni identifiant ; la tranche d'âge vient de Meta, reste en mémoire vive et n'est pas transmise ; la voix
est traitée dans le casque et n'est pas conservée ; pas de publicité, d'achat intégré ni de fonction sociale. La
politique de confidentialité le dit dans une section « Enfants », avec une adresse de contact pour les parents.
À faire relire par un juriste avant la mise en vente, comme la loi californienne (CDAAA, 1er janvier 2027).

### Le groupe « Teens and Adults (13+) », écarté

Il ne demandait ni Platform SDK ni DUC. Écarté parce que Meta juge le groupe sur le contenu (« Visual content and
character choices », « Child-oriented activities or incentives », « Language »…, `age-groups`) et sanctionne une
déclaration inexacte (« Misrepresentation may result in rejection, suspension, or removal of your app ») : un niveau
« Enfant », au ton de conte, s'accorde mal avec une déclaration 13+. Le renommage en « Simple », proposé alors,
n'a plus d'objet.

## Récapitulatif des « non confirmé »

1. Godot 4.4.1 comme « moteur pris en charge » (Packaging.4).
2. Quest 3S : différences matérielles avec le Quest 3 (aucune page officielle lue) ; export Android avec OpenXR Vendors 4.2.2 jamais exécuté.
3. Contenu du questionnaire IARC.
4. Valeurs et critères du niveau de confort.
5. Nombre maximal de mots-clés ; listes exactes des valeurs proposées par le tableau de bord (modes, manettes).
6. Obligation de demander le micro à l'usage (appliqué par prudence, sans source).
7. Version exacte de la licence CC BY-SA du modèle vocal.
8. Durée réelle de la revue et de la vérification d'identité.
9. Liste des prix proposés (6,99 USD présent ou non) ; seuil et délai du premier versement.
10. Façon d'« empêcher » les moins de 10 ans sans compte ; portée de la loi californienne CDAAA ; ce que COPPA impose d'écrire dans la politique de confidentialité pour les 10–12 ans (page de la FTC non lue) ; contenu des questions du Data Use Checkup.
11. « Mixed Ages » depuis Godot : export Android avec Godot Meta Toolkit 1.0.3 jamais exécuté ; appel de tranche d'âge jamais essayé au casque ; besoin de la permission INTERNET pour cet appel ; réussite de la vérification de droits exigée ou non avant l'appel ; signalements connus du dépôt de l'extension non consultés.
