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
| `INTERNET` | absente de la liste interdite comme de la liste soumise à revue | `permissions-prohibited` (30 avr. 2025), `permissions-review-required` | retirée du préréglage « Store » (v1 sans connexion) | conforme |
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
| Functional.12 | fonctionne pour plusieurs comptes du même casque | `vrc-quest-functional-12` | aucun compte, réglages par compte Android | casque |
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
| Security.1 | vérification de droits (« entitlement check ») dans les 10 s. **Non exigée** : « Apps are not required to perform a platform entitlement check » (`vrc-quest-security-1`) | non faite, même en payant : elle demande le Platform SDK, que la v1 écarte entièrement (pas de DUC pour la seule vérification dans l'application, d'après `documentation/native/ps-entitlement-check`, 21 oct. 2026). Conséquence : pas de protection contre la copie de l'APK |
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
| Déclaration d'usage des données (« Data Use Checkup ») | exigée seulement pour les applications qui utilisent des fonctions du Platform SDK (identifiant d'utilisateur, profil, achats…) : « Apps that don't use these Platform SDK features do not need a DUC » | `publish-data-use` (2 déc. 2026) | la v1 n'en utilise aucune (groupe d'âge 13+, pas de vérification de droits) : pas de DUC |
| Questions sur le traitement des données | posées dans le cadre du DUC | `data-handling-questions` (2 juil. 2026) | sans objet tant qu'il n'y a pas de DUC |
| Groupe d'âge | auto-certification **obligatoire** : « Teens and Adults (13+) », « Mixed Ages » ou « Children (under 13) ». Moins de 10 ans interdits. « Mixed Ages » impose l'API Get Age Category (Platform SDK). Aucune publicité | `age-groups` (28 oct. 2026) | **décidé : « Teens and Adults (13+) »**, `TEENS_AND_ADULTS` dans `store.yml` ; à confirmer par toi dans le tableau de bord. « Mixed Ages » : voir § 8 |
| Classification IARC | questionnaire obligatoire, avec une adresse de contact | `publish-app-metadata`, `age-groups` | toi. Le contenu du questionnaire n'est pas public : **non confirmé** |
| Création de l'application | « Create a New App », plateforme « Meta Horizon Store » ; le nom doit être libre | `publish-create-app` (27 oct. 2026) | toi |
| Canaux | ALPHA, BETA, RC sur invitation ; Production déclenche la revue. Toute version envoyée, même en ALPHA, doit respecter les règles de paquet | `publish-release-channels` (1er déc. 2026) | — |
| Envoi en ligne de commande | `ovr-platform-util upload-quest-build --app-id … --app-secret … --apk … --channel alpha --age-group …` ; la version Linux est « experimental » ; sans `--age-group`, l'envoi reste en brouillon | `publish-reference-platform-command-line-utility` (20 juil. 2026) | `store.yml` |
| Identifiants d'envoi | tableau de bord → Development → API : « App ID » et « App Credentials » | même page | toi (secrets `META_APP_ID`, `META_APP_SECRET`) |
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
  et le premier Quest « are not approved for users under 13 » (`age-groups`, 28 oct. 2026).
- **Fréquence d'images** — voir Performance.1 ; 72 Hz au minimum sur Quest 3.
- **Écran de lancement du système** (`com.oculus.ossplash`) : option « instant splash screen » de l'extension ;
  aucune page lue ne l'exige. Non activée ; à essayer au casque.
- **Licence du modèle de reconnaissance vocale** — les modèles communautaires Kroko sont « CC-BY-SA licensed »
  (README de github.com/kroko-ai/kroko-onnx, lu le 5 décembre 2026) : la distribution, même commerciale, est
  permise avec attribution ; le partage à l'identique porte sur le modèle et ses dérivés. Numéro de version de la
  licence : **non confirmé** (la fiche du modèle sur huggingface.co n'a pas pu être lue).

## 8. Groupe d'âge : 13+ retenu, « Mixed Ages » étudié pour plus tard

Pages lues le 5 décembre 2026 : `age-groups` (28 oct. 2026), `publish-data-use` (2 déc. 2026),
`publish-reference-platform-command-line-utility` (20 juil. 2026) et, sous
`https://developers.meta.com/horizon/documentation/native/`, `ps-get-age-category-api` (28 oct. 2026) et
`ps-entitlement-check` (21 oct. 2026).

### Ce que « Teens and Adults (13+) » demande (choix de la v1)

- Déclarer le groupe d'âge (tableau de bord, ou `--age-group TEENS_AND_ADULTS`) ; pas d'API Get Age Category
  (« Not required »).
- Comme pour tous : aucune publicité, empêcher l'usage par les moins de 10 ans, respecter les lois (COPPA, RGPD).
  Comment une application sans compte doit « empêcher » les moins de 10 ans : **non confirmé** (la page ne le dit pas ;
  les comptes Meta de moins de 10 ans n'existent pas).
- **Le groupe se juge sur le contenu, pas sur la déclaration.** La page demande de considérer : « Visual content and
  character choices », « Child-oriented activities or incentives », « Music and audio content », « Language », « Use of
  child models, child celebrities, or celebrities who appeal to children », et ajoute : « Don't rely solely on your
  app's IARC rating ». Sanction : « Misrepresentation may result in rejection, suspension, or removal of your app ».
  La page conseille d'ailleurs le 13+ quand l'application n'a pas besoin de distinguer les âges
  (`ps-get-age-category-api`). Elle ne dit rien de plus précis sur une application 13+ dont une partie du contenu
  s'adresse à des enfants : la limite exacte est **non confirmée**.
- Loi californienne (CDAAA), à partir du 1er janvier 2027 : pour les applications autres que « Mixed Ages », Meta
  écrit seulement « Review CDAAA with your legal counsel to determine whether and how it applies to you ».
  Portée pour ce projet : **non confirmée**, à faire vérifier.

### Le public « Enfant » : proposition de renommage (non appliquée)

Un choix « Enfant » dans le menu de départ, et la phrase d'introduction « ton public : enfants, curieux ou
scientifiques », sont les deux signes les plus visibles d'un contenu tourné vers les enfants. Proposition :
**« Simple »** (« Simple / Curieux / Scientifique »). Coût :

| Quoi | Où | Travail |
|---|---|---|
| Libellé affiché | `godot/intro.gd` (ligne 1168), `godot/main.gd` (`NOMS_NIVEAUX`), `godot/menu.gd` (`NIVEAUX`, et un commentaire) | 3 mots |
| Phrase dite par le guide | `intro_8` dans `godot/contenus.json` et `godot/voix/textes.json` | 1 phrase, donc **1 enregistrement** à refaire (sur 611) : `fabriquer-voix.js` ne refait que les textes changés, et `store.yml` le fait tout seul |
| Documents | `store/fiche/notes-testeurs.md` (2 lignes), `LISEZ-MOI.md` (2 lignes), ce fichier | quelques lignes |
| Inchangé | la clé interne `"enfant"` (réglages enregistrés, `contenus.json`, essais), la phrase comprise à la voix « comme à un enfant » | rien |

Les essais automatiques ne lisent pas le libellé : ils devraient rester verts (à revérifier le moment venu).
Limite : le renommage ne change pas le ton des textes de ce niveau (un conte scientifique, au tutoiement). Si un
relecteur de Meta les juge écrits pour des enfants, il faudra les réécrire ou passer à « Mixed Ages ».

### Ce que « Mixed Ages » demanderait (version ultérieure)

- **API Get Age Category obligatoire** : « If your app is Mixed Ages, you must implement the Get Age Category API »
  (`age-groups`). Délais : « Within 30 days of self-certification: Implement the API, or risk removal » ; après
  60 jours, perte de fonctions du Platform SDK. Une phrase de la même page limite l'obligation aux applications
  « mixed ages » qui veulent utiliser le Platform SDK ; le tableau et la « Key rule » disent « Required » sans
  condition : retenir l'obligation.
- **Appel** : `ovr_UserAgeCategory_Get()` (Platform SDK 56.0 ou plus, Android, Quest 2, 3, 3S et Pro). « Call the API
  at least once per user session when the user is connected to the internet » ; l'appel ne doit pas interrompre
  l'utilisateur.
- **Réponses** : `CH` (10–12 ans), `TN` (13–17), `AD` (18 et plus), `UNKNOWN`. Un champ `detailed_age_category`
  (`CHILD`, `EARLY_TEEN`, `LATE_TEEN`, `ADULT`, `UNKNOWN`) s'ajoute pour la loi californienne à partir du
  1er janvier 2027.
- **Selon la réponse** : `CH` — pas de fonctions sociales ni de mise en relation du Platform SDK, gérer leur absence
  sans erreur, respecter COPPA et les lois sur les données des enfants ; `TN` — contenu adapté ; `AD` — rien de plus ;
  `UNKNOWN` ou échec — « Do not block the user » ; on peut garder la dernière catégorie en mémoire (« You can cache
  the user's age group as a fallback »).
- **Data Use Checkup obligatoire** : « This is a Platform SDK feature requiring Data Use Checkup ». Fonctions à
  demander : **User ID** et **User Age Group** (`publish-data-use`, tableau 1, ligne « User age group »). Le DUC est
  soumis par un administrateur, fait relire la politique de confidentialité par Meta, et se **renouvelle chaque
  année**, sous peine de retrait du store.
- **App ID dans l'application** : le Platform SDK s'initialise avec l'identifiant de l'application
  (`ovr_PlatformInitializeAndroidAsynchronous`, page `ps-entitlement-check`).
- **Vérification de droits** : non exigée par les pages lues pour appeler l'API ; mais « the Horizon OS will only
  supply your application with the current user's ID if they are entitled » (`vrc-quest-security-1`). Faut-il la
  faire avant Get Age Category ? **Non confirmé.**
- **Essais** : « test both locally and in production » ; des comptes de test (`test-users`) permettent d'appeler la
  fonction avant l'approbation du DUC.
- **Politique de confidentialité** : devrait dire que Meta fournit une catégorie d'âge, et ce que l'application en
  fait.
- **Depuis Godot** : l'extension « Godot Meta Toolkit » (dépôt godot-sdk-integrations/godot-meta-toolkit, maintenue
  par W4 Games avec le soutien de Meta) expose le Platform SDK ; dernière étiquette lue : `1.0.3-stable`, pour le
  Platform SDK v77, « requires Godot 4.3 or higher » (`README.md`, `CHANGES.md`, lus le 5 décembre 2026).
  **Non vérifié** : qu'elle expose bien l'appel de catégorie d'âge, qu'elle marche avec Godot 4.4.1 à côté d'OpenXR
  Vendors 4.2.2, et que le Platform SDK fonctionne sans la permission INTERNET. Rien n'a été intégré ni essayé.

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
10. Limite exacte, pour Meta, entre une application 13+ et une application au contenu tourné vers les enfants ; façon d'« empêcher » les moins de 10 ans sans compte ; portée de la loi californienne CDAAA.
11. « Mixed Ages » depuis Godot : appel de catégorie d'âge dans Godot Meta Toolkit, compatibilité, besoin de la permission INTERNET.
