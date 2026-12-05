# Notes pour les testeurs de Meta

À coller dans le champ de notes destiné à l'équipe de revue (en anglais). La traduction suit, pour toi.

```
Le corps galaxie — a life-size human body made of points of light, explored from the whole body down to quarks, with a voice guide. Single user, works offline. The app is in French only.

No account to create, no login: nothing to configure. The app has no INTERNET permission and opens no network connection itself.

Age group: Mixed Ages. At launch the app initializes the Platform SDK, performs the entitlement check and calls the Get Age Category API once per session, in the background. The result only sets which audience is preselected in the start menu: "Enfant" for a child account (10-12), or when no answer is available and the user has never chosen; otherwise the user's previous choice ("Curieux" by default). The user can always pick another one. The age category is never stored or sent anywhere. If the call fails or the headset is offline, nothing is blocked. The app has no social feature, no ads and no in-app purchase.

5-minute walkthrough
1. Launch. A short waiting message appears (3 s at most), then an intro animation; it can be skipped with the "Passer l'introduction" button.
2. Start menu: choose a body (female / male), an audience (Enfant / Curieux / Scientifique) and press "Démarrer". On first launch a short tutorial follows; "Quitter" closes it.
3. Aim at any part of the body and click (index trigger, or a short pinch with hand tracking): the element comes to you and the guide describes it. Repeat to go deeper (organ, tissue, cell, DNA, atom, quark).
4. Grab with the grip button or a held pinch; use both hands to scale and rotate.
5. Menu: menu button on the left controller, or hold B or Y. With hand tracking, look at your open palm: four buttons appear (Menu, Corps entier, Recentrer, Parler). Tabs: Explorer, Montrer (filters), Visites (seven narrated tours), Réglages (settings).
6. "Corps entier" (or a short press on B / Y) always brings back the whole body; "Recentrer" (or thumbstick click, or a long press on the Meta button) puts everything back in front of you.
7. Réglages: "Réalité mixte" toggles passthrough; "À propos" shows the disclaimer and the credits; "Quitter l'application" (hold 1.5 s) exits.

Microphone (optional)
- Press "Parler" (or the A button). The guide first explains why the microphone is needed, then the system permission prompt appears.
- Speech recognition runs on the device; audio is never recorded or sent.
- If you deny the permission, the guide says so and the app remains fully usable with buttons.
- Voice commands are in French, for example: "montre-moi un neurone", "montre le sang", "lance la visite de la digestion", "recentre", "retour".

Notes
- "Enfant" is a reading level (a simpler narration of the same content, written for children aged 10 and up); "Curieux" and "Scientifique" are the two others. All three show the same scenes.
- Educational content shown in false colours with simplified shapes; it gives no medical advice. The reproductive system appears among the organs, in schematic form (points of light).
- Works standing or seated, in place. No artificial locomotion.
```

## Traduction

Le corps galaxie : un corps humain grandeur nature en points de lumière, exploré du corps entier jusqu'aux quarks,
avec un guide vocal. Un seul utilisateur, fonctionne hors ligne, en français seulement. Aucun compte à créer ; pas de
permission INTERNET, l'application n'ouvre aucune connexion elle-même.

Groupe d'âge : « Mixed Ages ». Au lancement, l'application initialise le Platform SDK, fait la vérification de
droits et appelle Get Age Category une fois par séance, en arrière-plan. La réponse ne sert qu'à présélectionner le
public du menu de départ : « Enfant » pour un compte d'enfant (10–12 ans), ou faute de réponse si l'utilisateur n'a
jamais choisi ; sinon son choix précédent (« Curieux » par défaut). Il peut toujours en changer. La tranche d'âge
n'est ni conservée ni envoyée. En cas d'échec ou hors ligne, rien n'est bloqué. Ni fonction sociale, ni publicité,
ni achat intégré.

Parcours en cinq minutes : lancement (message d'attente de 3 s au plus, puis animation qu'on peut passer) ; menu de
départ (corps, public, Démarrer) ; viser et cliquer pour faire venir un élément ; saisir, agrandir et tourner à deux
mains ; menu (bouton menu de la manette gauche, B ou Y tenu, paume ouverte) ; « Corps entier » et « Recentrer » ;
Réglages (réalité mixte, À propos, Quitter).

Micro, facultatif : « Parler » ou bouton A ; le guide explique pourquoi avant la question du système ; reconnaissance dans le
casque, rien n'est enregistré ni envoyé ; en cas de refus, tout reste utilisable avec les boutons. Exemples de
commandes.

Remarques : « Enfant » est un niveau de lecture (le même contenu raconté plus simplement, pour les enfants dès
10 ans), les trois niveaux montrent les mêmes scènes ; contenu
éducatif en fausses couleurs, sans avis médical ; l'appareil reproducteur figure parmi les organes, de façon
schématique ; utilisable debout ou assis, sur place.
