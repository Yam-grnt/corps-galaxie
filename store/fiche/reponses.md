# Réponses préparées pour le tableau de bord

Les noms de champs sont ceux de la page « Add your app metadata » (lue le 5 décembre 2026). Quand la documentation
ne donne pas la liste des valeurs proposées, la réponse est décrite en clair : choisir la valeur la plus proche.
Les points marqués **à fournir** ou **point ouvert** sont à toi.

## Groupe d'âge (obligatoire)

**Décidé le 5 décembre 2026 : « Teens and Adults (13+) »** — valeur `TEENS_AND_ADULTS`, fixée dans `store.yml`
(`--age-group`). Dans le tableau de bord : même choix dans la fenêtre « Age Group Self-Certification ».

- C'est le choix le plus simple : ni API Get Age Category, ni Platform SDK, ni Data Use Checkup.
- « Mixed Ages » (10–12 ans et 13+) reste possible dans une version ultérieure : ce que cela demande est relevé dans
  `EXIGENCES.md` § 8.
- « Children (under 13) » désigne une application faite d'abord pour les 10–12 ans : ce n'est pas le cas.
- Dans tous les cas, Meta interdit les moins de 10 ans et la publicité.

**Point ouvert — le public « Enfant »** : Meta juge le groupe d'âge sur le contenu (personnages, activités, langage
tournés vers les enfants) et peut refuser ou retirer une application dont la déclaration lui paraît inexacte
(`age-groups`, 28 oct. 2026 ; détail dans `EXIGENCES.md` § 8). Un bouton « Enfant » dans une application déclarée 13+
est donc un risque. Proposition, **non appliquée** : le renommer « Simple » (coût chiffré dans `EXIGENCES.md` § 8).
En attendant, `notes-testeurs.md` explique que c'est un niveau de lecture.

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
| Partage de la position, de données personnelles | aucun |
| Achats dans l'application | aucun |
| Connexion à Internet | aucune |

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
| Internet Connection | non requise |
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
The microphone is used only for the optional voice guide: the user presses "Parler" (Speak) and can then ask for an organ or a tour by voice (in French). Speech recognition runs entirely on the device (embedded sherpa-onnx model). Audio is never recorded, stored or sent anywhere; the app has no INTERNET permission. Before the system prompt, the guide explains why the microphone is needed. If the user denies the permission, the app says so and everything stays usable with buttons.
```

## Déclaration d'usage des données (Data Use Checkup)

Aucune fonction du Platform SDK n'est utilisée (ni identifiant d'utilisateur, ni profil, ni achats) : selon la
documentation, aucun DUC n'est alors nécessaire. Ne demander aucune fonction.

## Vérification de droits (entitlement check)

Non faite, et non exigée (VRC.Quest.Security.1 est seulement conseillé, même pour une application payante). C'est la
protection contre la copie que Meta recommande ; elle demande d'intégrer le Platform SDK (sans Data Use Checkup pour
la seule vérification dans l'application, d'après `documentation/native/ps-entitlement-check`, 21 oct. 2026). Écartée
pour la v1, pour rester sans aucune fonction de plateforme ; à reconsidérer si la copie devient un problème.
