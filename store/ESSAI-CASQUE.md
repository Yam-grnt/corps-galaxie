# Liste d'essai au casque — Quest 3 et Quest 3S

À faire sur la version installée **depuis le store** (canal ALPHA), pas sur une version de test : c'est elle que
Meta examinera. Noter pour chaque ligne : ✔, ✘ (avec ce qui s'est passé), ou « sans objet ».
Les numéros entre parenthèses renvoient aux contrôles de Meta (`EXIGENCES.md`).

L'application déclare le **Quest 3 et le Quest 3S** (extension OpenXR Vendors 4.2.2, jamais essayée au casque) : faire
toute la liste sur le Quest 3, puis au moins les § 1, 2, 3, 5 et 10 sur un Quest 3S. Sans Quest 3S sous la main, le
dire : on retire alors cet appareil de la déclaration plutôt que de le déclarer sans essai.

Outil de mesure : **OVR Metrics Tool** (gratuit, sur le store), en mode superposition : images par seconde,
images perdues, niveaux de processeur et de carte graphique, température.

## 1. Installation et lancement

- [ ] L'application s'installe depuis le store et porte la bonne icône et le bon nom.
- [ ] Elle est proposée et s'installe aussi sur le Quest 3S. (nouveau)
- [ ] Premier lancement après le passage à l'extension 4.2.2 : pas de plantage, les mains et la réalité mixte
      marchent comme avant. (nouveau)
- [ ] Au lancement : une image suivie par la tête apparaît en moins de 4 s — le message d'attente, puis
      l'introduction (Performance.3). Jamais d'écran noir prolongé.
- [ ] Le message d'attente disparaît au plus tard après 3 s, même en bougeant la tête.
- [ ] L'introduction se passe avec « Passer l'introduction ».
- [ ] Deuxième lancement : les choix du premier (corps, public, nom du guide) sont retrouvés (Functional.4).
      Exception voulue : sur un compte d'enfant (10–12 ans), le public revient à « Enfant » (§ 13).

## 2. Fréquence d'images (Performance.1) — le point le plus risqué

Avec OVR Metrics, relever les images par seconde et les images perdues dans chaque situation, 30 s chacune :

- [ ] corps entier, sans filtre ;
- [ ] corps entier, filtre « sang » (flux animés) ;
- [ ] un organe détaché (cœur) ;
- [ ] une cellule, puis l'ADN, puis un atome ;
- [ ] pendant un voyage (clic sur un objet lointain) ;
- [ ] menu ouvert devant le corps entier ;
- [ ] réalité mixte activée ;
- [ ] en tournant vite la tête de gauche à droite.

Attendu : 72 images par seconde au moins de façon stable (90 visées) ; jamais durablement sous 60. Noter aussi
l'échelle de rendu si OVR Metrics l'affiche (85 % conseillés, Performance.4).

## 3. Vingt minutes d'usage

- [ ] Vingt minutes de visite libre et de visites guidées : pas de chute d'images progressive, pas d'alerte de
      température, pas de plantage (Functional.1). Relever la température au début et à la fin.

## 4. Manettes

- [ ] Viser et cliquer (gâchette de l'index) : le bon objet vient.
- [ ] Saisir (gâchette du majeur), tourner ; à deux manettes, agrandir et tourner (Input.2).
- [ ] Joystick : pousser agrandit, tirer réduit ; clic sur le joystick : recentrer.
- [ ] Bouton menu de la manette gauche : ouvre et ferme le menu (Input.1).
- [ ] **B ou Y, appui bref : retour au corps entier. B ou Y tenu une demi-seconde : menu.** (nouveau)
- [ ] Avec la seule manette droite, tout est accessible (menu compris).
- [ ] A : micro.
- [ ] Le clic part bien du pointeur de la main qui clique (les deux mains visant des objets différents).

## 5. Mains

- [ ] Poser les manettes : les mains prennent le relais sans rien casser ; reprendre les manettes aussi (Input.7).
- [ ] Les mains sont dessinées au bon endroit, sans saut (Input.5).
- [ ] Pincement bref : clic. Pincement tenu près de l'objet : saisie. **Pincement dans le vide, loin de l'objet :
      rien ne bouge.** (nouveau)
- [ ] Paume ouverte : les quatre pastilles apparaissent et se touchent de l'autre main.
- [ ] **Geste système** (paume vers le visage, pincement tenu : menu Meta) : il ouvre le menu de Meta et **ne
      déclenche rien dans l'application** — ni clic, ni saisie, ni pastille de paume (Input.8). À surveiller de près.

## 6. Position du corps

- [ ] Debout : tout est atteignable sans se pencher jusqu'au sol.
- [ ] **Assis** : tout reste utilisable sans se lever ni se tourner de plus de 90° (Tracking.1). Sinon, ne déclarer
      que « debout » dans la fiche.
- [ ] Appui long sur le bouton Meta : l'avant est réorienté, le corps revient devant soi (Functional.9).
- [ ] Recentrer pendant une étape de visite : l'étape reprend, elle ne reste pas bloquée. (nouveau)

## 7. Pause, menu système, casque retiré

- [ ] Bouton Meta pendant que le guide parle : la voix se suspend, les mains et les pointeurs de l'application
      disparaissent, l'image reste (Functional.2, Input.4).
- [ ] Retour dans l'application : **le guide reprend sa phrase** là où elle s'était arrêtée, l'étape de visite
      n'est pas sautée. (nouveau)
- [ ] Casque retiré 30 s puis remis : rien n'a sauté, pas d'à-coup (le temps écoulé est plafonné). (nouveau)
- [ ] Mise en veille puis réveil : l'application reprend.
- [ ] « Quitter l'application » (tenir 1,5 s) : retour à l'accueil du casque, sans erreur.
- [ ] Quitter par le menu Meta : idem.

## 8. Micro et voix

- [ ] Premier appui sur « Parler » : **le guide explique pourquoi**, puis la question du système arrive. (nouveau —
      tant que l'enregistrement de cette phrase n'a pas été refait, seul le sous-titre s'affiche, 6 s)
- [ ] Refuser : le guide dit qu'il n'a pas accès au micro ; tout reste utilisable aux boutons (Security.2).
- [ ] Accepter (après réinstallation ou depuis les réglages du casque) : « Je t'écoute… ».
- [ ] « montre-moi un neurone », « montre le sang », « montre les veines », « lance la visite des échelles »,
      « recentre », « retour ».
- [ ] Une question (« pourquoi le cœur ne s'arrête jamais ? ») : le guide répond qu'il ne sait parler que du
      modèle ; **il ne coupe pas la voix, ne lance rien**. (nouveau)
- [ ] Commande dite pendant que le guide parle : noter ce qui se passe (non vérifiable sans casque).
- [ ] Menu de départ → « Dis-le-moi » (nom du guide), puis Démarrer : **le micro est refermé** (pastille « Parler »
      éteinte). (nouveau)
- [ ] Un « oui » pendant une visite ne fait pas partir hors de l'itinéraire. (nouveau)

## 9. Visites, filtres, retour

- [ ] Chaque visite se lance, avance, recule, se quitte.
- [ ] « Revenir au corps » depuis une cellule : le corps entier revient tout de suite, **sans image géante ni
      image fausse** pendant un instant, filtre remis à « tout ». (nouveau)
- [ ] Chaque filtre du menu « Montrer » s'applique.

## 10. Réalité mixte

- [ ] Réglages → Réalité mixte : la pièce apparaît, le corps y tient debout au sol ; on revient au noir en
      désactivant.
- [ ] Lancement depuis l'accueil en réalité mixte de Meta : noter si l'écran de chargement est noir ou en
      passthrough (Functional.14).

## 11. À propos

- [ ] Réglages → « À propos » : la carte montre l'avertissement, la version 1.0.0 et les crédits, lisibles.
      Une autre action la referme.

## 12. Plusieurs comptes (Functional.12)

- [ ] Si le casque a un second compte : l'application s'y lance et garde des réglages distincts ; la tranche d'âge
      suit le compte du moment (§ 13).

## 13. Tranche d'âge du compte (« Mixed Ages ») — jamais essayé sans casque

L'application demande à Meta, une fois par lancement, la tranche d'âge du compte ; la réponse ne change que le
public présélectionné au menu de départ. Cela ne marche qu'avec la version installée **depuis le store** (ou un
compte de ton organisation), fabriquée avec le secret `META_APP_ID`, et une fois le Data Use Checkup demandé
(`PLAN-STORE.md`, 4.4). Les comptes de test se créent dans le tableau de bord (Development → Test Users) ; Meta dit
qu'ils peuvent appeler la fonction avant l'approbation du DUC. Peut-on donner 10–12 ans à un compte de test ?
**Non confirmé** : sinon, le premier point reste à essayer avec un vrai compte d'enfant.

Avant chaque essai, pour repartir de zéro : désinstaller puis réinstaller l'application (cela efface les réglages).

- [ ] Compte d'enfant (10–12 ans), casque connecté : au menu de départ, « Enfant » est présélectionné. Choisir
      « Curieux », démarrer, quitter, relancer : « Enfant » est de nouveau présélectionné (c'est voulu), et on peut
      toujours en changer.
- [ ] Compte adulte, casque connecté, première installation : « Curieux » est présélectionné quand le menu de départ
      s'ouvre. S'il affiche « Enfant », noter si cela change tout seul pendant que le menu est ouvert.
- [ ] Compte adulte, **Wi-Fi coupé**, première installation : l'application se lance normalement, « Enfant » est
      présélectionné, rien n'est bloqué, aucun message d'erreur.
- [ ] Compte adulte ayant déjà choisi « Scientifique », Wi-Fi coupé : « Scientifique » reste présélectionné.
- [ ] Dans tous les cas : aucun écran de Meta, aucune fenêtre, aucun retard visible au lancement (les 4 s de
      Performance.3 tiennent toujours).
- [ ] Quest 3S : refaire les deux premiers points.
- [ ] Si un ordinateur est branché (`adb logcat -s godot`) : relever une éventuelle ligne « Tranche d'âge : pas de
      réponse de Meta (…) » et me la donner telle quelle. Elle dit pourquoi l'appel a échoué (Data Use Checkup pas
      encore accordé, version non obtenue sur le store, ou permission INTERNET manquante). L'application n'écrit
      jamais la tranche d'âge elle-même dans ce journal.

Si l'appel n'aboutit jamais alors que le DUC est accordé et le casque connecté, la cause probable est l'absence de la
permission INTERNET (`EXIGENCES.md` § 8, point non confirmé) : me le dire, la correction tient en deux lignes.

## À me rapporter

Pour chaque ✘ : la ligne, ce que tu as fait, ce que tu as vu, et si possible les chiffres d'OVR Metrics.
Restent à mesurer ici, faute de pouvoir le faire sans casque : gain d'uniformes globaux pour le projecteur et le
masque, d'une matière partagée entre les nuages, et l'écran de lancement du système (« instant splash screen »).
