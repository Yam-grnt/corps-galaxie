extends Node
## Tranche d'âge du compte Meta, demandée une fois par séance au Platform SDK de Meta (appel « Get Age Category »).
## Le store l'impose aux applications déclarées « Mixed Ages » (store/EXIGENCES.md § 8).
##
## La réponse ne sert qu'à une chose : choisir le niveau d'explication proposé au menu de départ (main.gd). Elle reste
## dans `categorie`, en mémoire vive : elle n'est ni écrite dans un fichier, ni affichée, ni envoyée où que ce soit.
## Rien ne bloque ni n'interrompt le visiteur : tant que Meta n'a pas répondu, et si l'appel échoue, l'application
## continue avec le choix prudent (comme pour un enfant).
##
## Le Platform SDK vient de l'extension « Godot Meta Toolkit » (singleton MetaPlatformSDK), ajoutée par le flux
## store.yml et absente du dépôt : ce script ne nomme donc aucune de ses classes. Sans l'extension, hors du casque ou
## sans identifiant d'application, `demarrer` n'appelle rien et `categorie` reste vide.

signal connue(categorie: String)      # la réponse est arrivée, ou l'appel a échoué (une seule fois par séance)

const INACTIF := ""                   # rien n'a été demandé : l'application se comporte comme avant
const ATTENTE := "ATTENTE"            # demande partie, pas encore de réponse
const ECHEC := "ECHEC"                # l'initialisation ou l'appel a échoué
## Valeurs de MetaPlatformSDK.AccountAgeCategory, dans l'ordre : 0 inconnu, 1 enfant (10–12 ans), 2 adolescent (13–17 ans),
## 3 adulte. Les âges peuvent varier selon le pays.
const CATEGORIES := ["UNKNOWN", "CH", "TN", "AD"]

var categorie := INACTIF
var droits := ""                      # vérification de droits : "" pas de réponse, "oui", "non". Notée, sans conséquence
var _sdk: Object
var _demande := false


## Initialise le Platform SDK avec l'identifiant de l'application, puis demande la tranche d'âge. Rend faux si rien
## n'a été appelé (pas d'extension, identifiant vide ou mal formé, ou demande déjà faite pendant cette séance).
func demarrer(id_application: String, sdk: Object) -> bool:
	if _demande or sdk == null or id_application == "":
		return false
	for c in id_application:
		if c < "0" or c > "9":
			push_warning("Identifiant d'application Meta mal formé : la tranche d'âge n'est pas demandée.")
			return false
	_demande = true
	_sdk = sdk
	categorie = ATTENTE
	if not _suivre(sdk.call("initialize_platform_async", id_application), _initialise):
		_finir(ECHEC, "initialisation refusée")
	return true


## Niveau d'explication à proposer au menu de départ. `niveau` : celui des réglages (ou le niveau habituel) ;
## `deja_choisi` : le visiteur l'a choisi lui-même lors d'une séance précédente.
func niveau_de_depart(niveau: int, deja_choisi: bool) -> int:
	match categorie:
		INACTIF, "TN", "AD":
			return niveau
		"CH":
			return 0
	return niveau if deja_choisi else 0      # inconnu, échec ou pas encore de réponse : comme pour un enfant


func _suivre(requete: Variant, suite: Callable) -> bool:
	if not (requete is Object) or requete == null or not requete.has_signal("completed"):
		return false
	requete.connect("completed", suite, CONNECT_ONE_SHOT)
	return true


func _initialise(message: Variant) -> void:
	var etat: Variant = null if _erreur(message) else message.call("get_platform_initialize")
	if etat == null or int(etat.get("result")) != 0:      # 0 : MetaPlatformSDK.PLATFORM_INITIALIZE_SUCCESS
		_finir(ECHEC, "initialisation : " + _detail(message))
		return
	# Meta demande une vérification de droits à toute application qui se sert du Platform SDK. Elle marche sans
	# connexion ; son résultat est noté et rien d'autre : un échec ne ferme pas l'application (store/EXIGENCES.md § 8).
	_suivre(_sdk.call("entitlement_get_is_viewer_entitled_async"), func(m: Variant) -> void:
		droits = "non" if _erreur(m) else "oui")
	if not _suivre(_sdk.call("user_age_category_get_async"), _age_recu):
		_finir(ECHEC, "appel refusé")


func _age_recu(message: Variant) -> void:
	var compte: Variant = null if _erreur(message) else message.call("get_user_account_age_category")
	if compte == null:
		_finir(ECHEC, _detail(message))
		return
	var c := int(compte.get("age_category"))
	_finir(CATEGORIES[c] if c >= 0 and c < CATEGORIES.size() else "UNKNOWN", "")


func _erreur(message: Variant) -> bool:
	return not (message is Object) or message == null or bool(message.call("is_error"))


## Code de l'erreur rendue par Meta, pour le journal du casque (jamais la tranche d'âge elle-même).
func _detail(message: Variant) -> String:
	var e: Variant = message.get("error") if message is Object and message != null else null
	if not (e is Object) or e == null:
		return "pas de détail"
	return "code %s, HTTP %s, %s" % [e.get("code"), e.get("http_code"), e.get("message")]


func _finir(c: String, detail: String) -> void:
	categorie = c
	if c == ECHEC:
		print("Tranche d'âge : pas de réponse de Meta (", detail, "). L'application continue.")
	connue.emit(c)
