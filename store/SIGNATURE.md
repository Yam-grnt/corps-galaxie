# Clé de signature du store — à faire une fois, sur ton PC

Meta exige que toutes les versions d'une application soient signées avec **le même certificat** (page
« Android Application Signing », lue le 5 décembre 2026). Si la clé est perdue, plus aucune mise à jour n'est
possible ; si elle fuit, quelqu'un d'autre peut signer à ta place. Elle ne doit donc **jamais** entrer dans le dépôt,
ni dans une conversation, ni dans un e-mail.

`godot/essai.keystore` reste la clé des versions de test (mot de passe public) : elle ne sert jamais pour le store,
et `store.yml` refuse un APK signé avec elle.

## 1. Créer la clé

Dans PowerShell, **en dehors du dossier du dépôt** (par exemple `Documents\cles`) :

```powershell
mkdir $HOME\Documents\cles ; cd $HOME\Documents\cles
& "<dépôt>\.toolchain\jdk\bin\keytool.exe" -genkeypair -v -storetype PKCS12 -keystore corps-galaxie-store.keystore -alias corpsgalaxie -keyalg RSA -keysize 2048 -validity 10000
```

(`keytool` est fourni avec Java 17 ; adapte le chemin à l'endroit où Java est installé.)

- `keytool` demande un **mot de passe** : long, unique, noté dans un gestionnaire de mots de passe.
- Il demande ensuite un nom et une organisation : mets le nom d'éditeur (il est lisible par quiconque inspecte
  l'APK), pas d'information que tu ne veux pas publier.
- `-validity 10000` : la clé vaut environ 27 ans.
- Avec le format PKCS12, le mot de passe du fichier et celui de la clé sont le même : c'est ce que Godot attend.

## 2. La mettre à l'abri

Deux copies du fichier `corps-galaxie-store.keystore`, sur deux supports différents et hors du dépôt (une clé USB
rangée, un coffre de gestionnaire de mots de passe). Le mot de passe est conservé à part.

## 3. Déposer les trois secrets dans GitHub

Encoder le fichier en base 64 et le copier dans le presse-papiers :

```powershell
[Convert]::ToBase64String([IO.File]::ReadAllBytes("$HOME\Documents\cles\corps-galaxie-store.keystore")) | Set-Clipboard
```

Puis, dans GitHub : dépôt → Settings → Secrets and variables → Actions → New repository secret, trois fois :

| Nom du secret | Valeur |
|---|---|
| `CLE_STORE_BASE64` | le contenu du presse-papiers |
| `CLE_STORE_MOTDEPASSE` | le mot de passe choisi à l'étape 1 |
| `CLE_STORE_ALIAS` | `corpsgalaxie` |

Vider ensuite le presse-papiers (copier autre chose). Un secret GitHub ne peut plus être relu, seulement remplacé.

Pour l'envoi automatique à Meta (facultatif), deux secrets de plus, pris dans le tableau de bord de Meta
(application → Development → API) : `META_APP_ID` et `META_APP_SECRET`.

## 4. Fabriquer la version du store

GitHub → Actions → « Fabriquer la version du store » → Run workflow, sur la branche `main` (GitHub ne propose ce
bouton qu'une fois le fichier `store.yml` présent sur la branche par défaut).

- **Numéro interne de version** : un entier plus grand qu'à l'envoi précédent (4, puis 5, 6…). Meta refuse deux
  envois portant le même numéro.
- Sans les trois secrets de la clé, la fabrication s'arrête tout de suite et dit lesquels manquent.
- Sans les deux secrets de Meta, l'APK est fabriqué et vérifié, mais pas envoyé : il se télécharge depuis la page
  de l'exécution (fichier `corps-galaxie-store`, gardé 1 jour).

**L'application est payante : cet APK signé est le produit vendu.** Dans un dépôt public, toute personne connectée à
GitHub peut télécharger les fichiers produits par une exécution. Donc, avant le premier lancement de `store.yml` :
passer le dépôt en **privé** (Settings → General → Danger Zone → Change visibility), ou, à défaut, supprimer le
fichier `corps-galaxie-store` à la main dès la fin de chaque exécution (page de l'exécution → Artifacts → corbeille).
Un jour est la durée de conservation la plus courte que GitHub accepte. Attention : GitHub Pages sur un dépôt privé
demande une offre payante de GitHub ; sinon, publier `docs/` depuis un petit dépôt public séparé.
La publication « APK de test » (`apk.yml`, clé de test) est publique elle aussi : à retirer, ou à ne plus alimenter,
avant la mise en vente.

La chaîne vérifie elle-même l'APK (`outils/verifier-apk.sh`) : signature au schéma v2, clé qui n'est pas celle de
test, non débogable, 64 bits, niveaux d'API, suivi de tête obligatoire, pas de permission INTERNET, bibliothèques du
Platform SDK de Meta présentes (tranche d'âge, groupe « Mixed Ages »), moins de 1 Go.

## 5. Contrôler à la main (facultatif)

```powershell
& "<dépôt>\.toolchain\android\build-tools\<version>\apksigner.bat" verify --verbose --print-certs corps-galaxie-store.apk
```

La ligne `Verified using v2 scheme (APK Signature Scheme v2): true` doit apparaître, et le certificat doit porter le
nom saisi à l'étape 1.

## Ce qui n'a pas pu être essayé

`store.yml` n'a jamais tourné : il ne peut être lancé qu'une fois sur la branche par défaut, avec tes secrets. La
première exécution est donc aussi son premier essai ; si une étape échoue, son message dit laquelle.
