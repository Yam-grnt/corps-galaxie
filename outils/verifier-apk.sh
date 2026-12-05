#!/usr/bin/env bash
# Vérifie qu'un APK respecte les règles de paquet du Meta Horizon Store relevées dans store/EXIGENCES.md.
# Usage : outils/verifier-apk.sh chemin/vers/app.apk      (ANDROID_HOME doit pointer sur le SDK Android)
# S'arrête au premier défaut, avec un message qui dit lequel.
set -euo pipefail

apk="${1:?Usage : verifier-apk.sh <fichier.apk>}"
outils="$(ls -d "${ANDROID_HOME:?ANDROID_HOME doit pointer sur le SDK Android}"/build-tools/* | sort -V | tail -1)"

echec() { echo "::error::APK refusé : $1"; exit 1; }

# taille : moins de 1 Go
taille=$(stat -c %s "$apk")
echo "Taille : $((taille / 1048576)) Mo"
[ "$taille" -lt 1073741824 ] || echec "il pèse 1 Go ou plus"

# signature : schéma v2, et pas la clé de test
signature="$("$outils/apksigner" verify --verbose --print-certs "$apk")"
echo "$signature" | grep -E "Verified using|certificate DN|SHA-256"
echo "$signature" | grep -q "Verified using v2 scheme (APK Signature Scheme v2): true" || echec "il n'est pas signé avec le schéma v2"
if echo "$signature" | grep -q "CN=Android Debug"; then echec "il est signé avec la clé de test, pas avec la clé du store"; fi

# manifeste
badge="$("$outils/aapt2" dump badging "$apk")"
echo "$badge" | grep -E "^package:|^sdkVersion|^targetSdkVersion|^uses-permission|^uses-feature|^native-code|^application-label:"
if echo "$badge" | grep -q "^application-debuggable"; then echec "il est débogable"; fi
echo "$badge" | grep -q "^targetSdkVersion:'34'" || echec "il ne vise pas le niveau d'API 34"
echo "$badge" | grep -Eq "^sdkVersion:'(29|3[0-4])'" || echec "son niveau d'API minimal n'est pas entre 29 et 34"
echo "$badge" | grep -q "^native-code: 'arm64-v8a'$" || echec "il ne contient pas uniquement du code 64 bits (arm64-v8a)"
echo "$badge" | grep -Eq "(^| )uses-feature: name='android.hardware.vr.headtracking'" || echec "le suivi de tête n'est pas déclaré obligatoire"
# permissions : le micro, et celles que l'extension OpenXR ajoute pour les mains et la réalité mixte. Pas INTERNET :
# la version 1 n'ouvre aucune connexion elle-même (la tranche d'âge est demandée au système du casque — store/EXIGENCES.md § 8).
if echo "$badge" | grep -q "name='android.permission.INTERNET'"; then echec "il demande la permission INTERNET (la version 1 n'ouvre aucune connexion)"; fi
echo "$badge" | grep -q "name='android.permission.RECORD_AUDIO'" || echec "la permission du micro (RECORD_AUDIO) manque"

manifeste="$("$outils/aapt2" dump xmltree --file AndroidManifest.xml "$apk")"
echo "$manifeste" | grep -q "excludeFromRecents.*=true" || echec "l'activité de lancement n'est pas retirée des applications récentes"
echo "$manifeste" | grep -q "com.oculus.intent.category.VR" || echec "la catégorie com.oculus.intent.category.VR manque"
# appareils : Quest 3 et Quest 3S, rien d'autre (Quest 2 et Quest Pro seulement après un essai sur ce matériel)
appareils="$(echo "$manifeste" | grep -A1 "com.oculus.supportedDevices" | grep -o '"[a-z0-9|]*"' | head -1 | tr -d '"')"
echo "Appareils déclarés : $appareils"
[ "$appareils" = "quest3|quest3s" ] || echec "com.oculus.supportedDevices vaut « $appareils » au lieu de « quest3|quest3s »"


# Platform SDK de Meta (groupe d'âge « Mixed Ages » : appel Get Age Category) : extension Godot Meta Toolkit et son chargeur
contenu="$(unzip -l "$apk")"
for bibliotheque in libgodot_meta_toolkit.so libovrplatformloader.so; do
  echo "$contenu" | grep -q "lib/arm64-v8a/$bibliotheque" || echec "la bibliothèque $bibliotheque manque : l'application ne pourrait pas demander la tranche d'âge"
done
echo "$manifeste" | grep -q "org.godotengine.plugin.v2.GodotMetaToolkit" || echec "l'extension Godot Meta Toolkit n'est pas déclarée dans le manifeste"

echo "APK conforme aux règles de paquet relevées."
