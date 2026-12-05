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
| Suivi de tête | `<uses-feature android:name="android.hardware.vr.headtracking" android:required="true" android:version="1"/>` pour une application immersive | `publish-mobile-manifest` | l'extension OpenXR Vendors 4.0.0 déclare `required="false"` ; corrigé par `addons/galaxie_voix/export_plugin.gd`, qui remplace la ligne | à vérifier sur l'APK fabriqué (`aapt dump badging`, fait par `store.yml`) |
| Non débogable | `android:debuggable` faux ou absent | `publish-mobile-manifest` | préréglage « Store » exporté avec `--export-release` | conforme |
| Activité de lancement | action `MAIN`, catégorie `com.oculus.intent.category.VR` (OpenXR) | `publish-mobile-manifest` | ajoutées par l'extension OpenXR Vendors (`meta_export_plugin.cpp`) | conforme |
| Hors des applications récentes | `android:excludeFromRecents="true"` sur l'activité de lancement | `publish-mobile-manifest` | `package/exclude_from_recents=true` dans « Store » (était `false`) | conforme |
| Appareils pris en charge | `com.oculus.supportedDevices` : `quest2`, `questpro`, `quest3`, `quest3s`, `vrglasses`, séparés par `\|` | `publish-mobile-manifest` | `quest3` seul (voir Quest 3S plus bas) | conforme pour le Quest 3 |
| Nom | `android:label` = nom de l'application, unique sur la plateforme | `publish-mobile-manifest` | « Le corps galaxie » | unicité : toi, à la création |
| Signature | schéma v2 ; toutes les mises à jour signées par le même certificat ; vérifier avec `apksigner verify --verbose` | `publish-mobile-app-signing` (31 juil. 2024), `vrc-quest-packaging-2` | signature Gradle de Godot, vérifiée par `store.yml` avant tout envoi | à vérifier au premier lancement de `store.yml` |
| Architecture | 64 bits seulement | `vrc-quest-packaging-6` | `arm64-v8a` seul | conforme |
| Taille | APK < 1 Go (fichier d'extension OBB < 4 Go) | `vrc-quest-packaging-5`, `publish-upload-overview` (26 mars 2026) | environ 65 Mo d'extension vocale + les enregistrements (390 Mo en WAV avant compression) ; mesuré par `store.yml` | à vérifier |
| Moteur et SDK pris en charge, chargeur OpenXR de Khronos | exigé | `vrc-quest-packaging-4` | Godot 4.4.1 + OpenXR Vendors 4.0.0 (chargeur Khronos) | Godot n'est pas nommé dans la page : **non confirmé** |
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
| Security.1 | vérification de droits (« entitlement check ») dans les 10 s. **Non exigée** : « Apps are not required to perform a platform entitlement check » (`vrc-quest-security-1`) | non faite : elle demande le Platform SDK, absent du projet |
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
| Déclaration d'usage des données (« Data Use Checkup ») | exigée seulement pour les applications qui utilisent des fonctions du Platform SDK (identifiant d'utilisateur, profil, achats…) : « Apps that don't use these Platform SDK features do not need a DUC » | `publish-data-use` (2 déc. 2026) | la v1 n'en utilise aucune : pas de DUC |
| Questions sur le traitement des données | posées dans le cadre du DUC | `data-handling-questions` (2 juil. 2026) | sans objet tant qu'il n'y a pas de DUC |
| Groupe d'âge | auto-certification **obligatoire** : « Teens and Adults (13+) », « Mixed Ages » ou « Children (under 13) ». Moins de 10 ans interdits. « Mixed Ages » impose l'API Get Age Category (Platform SDK). Aucune publicité | `age-groups` (28 oct. 2026) | toi — voir `fiche/reponses.md` : 13+ recommandé |
| Classification IARC | questionnaire obligatoire, avec une adresse de contact | `publish-app-metadata`, `age-groups` | toi. Le contenu du questionnaire n'est pas public : **non confirmé** |
| Création de l'application | « Create a New App », plateforme « Meta Horizon Store » ; le nom doit être libre | `publish-create-app` (27 oct. 2026) | toi |
| Canaux | ALPHA, BETA, RC sur invitation ; Production déclenche la revue. Toute version envoyée, même en ALPHA, doit respecter les règles de paquet | `publish-release-channels` (1er déc. 2026) | — |
| Envoi en ligne de commande | `ovr-platform-util upload-quest-build --app-id … --app-secret … --apk … --channel alpha --age-group …` ; la version Linux est « experimental » ; sans `--age-group`, l'envoi reste en brouillon | `publish-reference-platform-command-line-utility` (20 juil. 2026) | `store.yml` |
| Identifiants d'envoi | tableau de bord → Development → API : « App ID » et « App Credentials » | même page | toi (secrets `META_APP_ID`, `META_APP_SECRET`) |
| Délai de revue | soumettre au moins deux semaines avant la date voulue | `publish-submit` (8 mai 2026) | — |
| Prix | gratuit, ou au moins 0,99 USD | `monetization-pricing` | toi |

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

- **Quest 3S** — la valeur `quest3s` existe (`publish-mobile-manifest`), mais l'extension OpenXR Vendors 4.0.0 ne
  sait écrire que `quest`, `quest2`, `quest3`, `questpro` (source : `meta_export_plugin.cpp`, étiquette
  `4.0.0-stable`). `quest3s` arrive avec la version 4.2.0 (`CHANGES.md` du dépôt GodotVR/godot_openxr_vendors) ; la
  4.2.2 corrige des plantages sous Godot 4.4. Passer à 4.2.2 ou plus demande un essai au casque : **non appliqué**.
  Qu'une application déclarée `quest3` soit proposée ou non aux possesseurs d'un Quest 3S : **non confirmé**.
- **Fréquence d'images** — voir Performance.1 ; 72 Hz au minimum sur Quest 3.
- **Écran de lancement du système** (`com.oculus.ossplash`) : option « instant splash screen » de l'extension ;
  aucune page lue ne l'exige. Non activée ; à essayer au casque.
- **Licence du modèle de reconnaissance vocale** — les modèles communautaires Kroko sont « CC-BY-SA licensed »
  (README de github.com/kroko-ai/kroko-onnx, lu le 5 décembre 2026) : la distribution, même commerciale, est
  permise avec attribution ; le partage à l'identique porte sur le modèle et ses dérivés. Numéro de version de la
  licence : **non confirmé** (la fiche du modèle sur huggingface.co n'a pas pu être lue).

## Récapitulatif des « non confirmé »

1. Godot 4.4.1 comme « moteur pris en charge » (Packaging.4).
2. Quest 3S : visibilité d'une application déclarée `quest3` seulement.
3. Contenu du questionnaire IARC.
4. Valeurs et critères du niveau de confort.
5. Nombre maximal de mots-clés ; listes exactes des valeurs proposées par le tableau de bord (modes, manettes).
6. Obligation de demander le micro à l'usage (appliqué par prudence, sans source).
7. Version exacte de la licence CC BY-SA du modèle vocal.
8. Durée réelle de la revue et de la vérification d'identité.
