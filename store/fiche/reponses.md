# Réponses préparées pour le tableau de bord

Les noms de champs sont ceux de la page « Add your app metadata » (lue le 5 décembre 2026). Quand la documentation
ne donne pas la liste des valeurs proposées, la réponse est décrite en clair : choisir la valeur la plus proche.
Les points marqués **à fournir** ou **point ouvert** sont à toi.

## Groupe d'âge (obligatoire)

**Décidé le 5 décembre 2026 : « Mixed Ages »** — valeur `MIXED_AGES`, fixée dans `store.yml` (`--age-group`). Dans le
tableau de bord : même choix dans la fenêtre « Age Group Self-Certification ».

- « Mixed Ages » : application faite à la fois pour les 10–12 ans et pour les 13 ans et plus. Meta n'admet personne
  en dessous de 10 ans : ne jamais écrire « pour les petits », « dès 6 ans », etc., nulle part dans la fiche.
- Ce groupe impose l'appel **Get Age Category** : il est dans l'application (`godot/age.gd`), une fois par séance.
  Il impose aussi un **Data Use Checkup** (plus bas) et l'App ID dans l'application (secret `META_APP_ID`).
- Le niveau d'explication « Enfant » garde son nom ; il est proposé d'office aux comptes de 10–12 ans.
- « Children (under 13) » désigne une application faite d'abord pour les 10–12 ans : ce n'est pas le cas.
- Aucune publicité, dans tous les cas.
- Si l'application a déjà été déclarée « Teens and Adults (13+) » dans le tableau de bord : changer la déclaration
  au même endroit. Meta demande alors de prévenir les utilisateurs et de mettre la fiche à jour (`age-groups`,
  28 oct. 2026) ; avant toute publication, il n'y a encore personne à prévenir.

Détail et sources : `EXIGENCES.md` § 8.

## Classification IARC

Le questionnaire n'est pas public ; voici les faits à déclarer. Il faut aussi une **adresse de contact** (la tienne).

| Sujet | Réponse |
|---|---|
| Violence, peur, sang | aucune violence ; le sang n'apparaît que comme système circulatoire, en points colorés |
| Sexualité, nudité | aucun contenu sexuel. Corps humain schématique, fait de points lumineux ; l'appareil reproducteur figure parmi les organes, présenté de façon scientifique |
| Langage grossier | aucun |
| Drogue, alcool, tabac | aucun |
| Jeux d'argent | aucun |
| Échanges entre utilisateurs, contenu créé par les utilisateurs | aucun |
| Partage de la position, de données personnelles | aucun. L'application reçoit de Meta la tranche d'âge du compte (enfant, adolescent, adulte) ; elle ne la conserve pas et ne la transmet à personne |
| Achats dans l'application | aucun |
| Connexion à Internet | l'application n'ouvre aucune connexion et n'a pas la permission INTERNET ; elle interroge seulement le système du casque (Platform SDK de Meta) pour la tranche d'âge |

## Catégorie et genre

- Category : **Apps**
- Genre principal : **Learning**, sous-genre **Education**
- Genres secondaires : aucun (ne pas prendre « Medical » : l'application ne fournit ni information ni service de santé)

## Caractéristiques (Specs)

| Champ | Réponse |
|---|---|
| Game Modes | un seul utilisateur |
| Supported Controllers | manettes Touch et suivi des mains |
| Supported Player Modes | debout et assis (à confirmer au casque, voir `ESSAI-CASQUE.md` § 6) ; pas besoin d'espace libre |
| Play Area | sur place |
| Comfort Level | le plus confortable : aucun déplacement artificiel de l'utilisateur ; ce sont les objets qui viennent à lui. Valeurs exactes du champ : non confirmées |
| Internet Connection | non requise (sans connexion, la tranche d'âge reste inconnue : l'application propose alors « Enfant » à qui n'a encore rien choisi) |
| Subscription | non |
| Social Features | aucune |
| Supported Languages in App | français |

## Détails (Details)

| Champ | Réponse |
|---|---|
| Publisher Name | **à fournir** (nom d'éditeur visible sur le store) |
| Website | l'adresse GitHub Pages du dépôt : `https://<compte>.github.io/corps-galaxie/` (voir `docs/`) |
| Privacy Policy link | `https://<compte>.github.io/corps-galaxie/confidentialite.html` |
| External Support link | facultatif ; laisser vide, ou une page de contact |
| Terms of Service link | facultatif ; laisser vide |

Les deux adresses supposent que GitHub Pages publie le dossier `docs/` de la branche `main` (Settings → Pages →
Deploy from a branch → `main`, dossier `/docs`). Si Pages publie déjà la racine du dépôt, ajouter `docs/` dans les
adresses.

## Prix

**Décidé le 5 décembre 2026 : application payante, 6,99 USD** (prix de référence « MSRP », choisi dans l'onglet
Pricing de la soumission). Détail des règles et sources : `EXIGENCES.md` § 4.

- Pays : laisser « Default » (conversion au taux de change, mise à jour automatique), ou appliquer les prix suggérés
  là où Meta en propose (Australie, Canada, zone euro, Japon, Corée du Sud, Royaume-Uni). Hors États-Unis et Canada,
  le prix affiché comprend la taxe.
- Meta garde 30 % (« unless otherwise agreed ») après les taxes ; le reste est versé en USD, chaque mois.
- Après un changement de prix, 30 jours d'attente avant le suivant.
- 6,99 USD figure-t-il dans la liste déroulante des prix ? **Non confirmé** (la liste n'est pas publique) : prendre la
  valeur la plus proche sinon.
- À fournir à Meta avant la mise en vente : informations bancaires et fiscales (étape 4.7 du plan).

Les licences des composants (voix SIWIS CC BY 4.0, modèle vocal CC BY-SA, Godot MIT) permettent une vente, à
condition de garder les crédits de l'écran « À propos ».

## Permission micro (RECORD_AUDIO) — justification demandée à la soumission

```
The microphone is used only for the optional voice guide: the user presses "Parler" (Speak) and can then ask for an organ or a tour by voice (in French). Speech recognition runs entirely on the device (embedded sherpa-onnx model). Audio is never recorded, stored or sent anywhere; the app has no INTERNET permission and no social or voice-chat feature. Before the system prompt, the guide explains why the microphone is needed. If the user denies the permission, the app says so and everything stays usable with buttons.
```

## Déclaration d'usage des données (Data Use Checkup)

**Nécessaire** depuis le passage à « Mixed Ages ». Demander deux fonctions, et aucune autre (`publish-data-use`,
tableau 1, ligne « User age group », 2 déc. 2026) : **User ID** et **User Age Group**. À renouveler chaque année.
La liste « Usage » proposée par le formulaire n'est pas publique : choisir ce qui correspond aux textes ci-dessous.

User Age Group — description :

```
At launch, the app calls the Get Age Category API once per session, as required for Mixed Ages apps. The result is used for a single purpose: choosing which reading level is preselected in the start menu ("Enfant", a simpler narration, for child accounts aged 10-12 or when no answer is available; the user's previous choice otherwise). The user can always pick another level. The age category is kept in memory for the session only. It is never stored, logged, sent to any server or shared with anyone. The app has no social feature, no ads and no in-app purchase.
```

User ID — description :

```
Requested only because the User Age Group feature requires it (Data Use Checkup, Table 1). The app never reads, displays, stores or transmits the user ID or any profile information. The only Platform SDK calls are platform initialization, the entitlement check and Get Age Category.
```

Questions sur le traitement des données (posées avec le DUC ; leur liste n'a pas été relue : **non confirmé**). Faits
à déclarer : aucune donnée d'utilisateur n'est conservée ni envoyée hors du casque ; aucun serveur, aucun
sous-traitant, aucun partage ; rien à supprimer côté éditeur.

## Vérification de droits (entitlement check)

Faite au lancement, parce que Meta la demande à toute application qui se sert du Platform SDK
(`documentation/native/ps-requirements`, 10 oct. 2026). Elle ne demande ni connexion ni Data Use Checkup. Son
résultat est noté **sans conséquence** : un échec ne ferme pas l'application. En faire une protection contre la
copie (message, puis fermeture) est possible plus tard, une fois l'appel essayé au casque : à décider.
