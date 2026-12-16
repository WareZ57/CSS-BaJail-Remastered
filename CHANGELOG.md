# Historique des versions

Format inspiré de [Keep a Changelog](https://keepachangelog.com/fr/1.1.0/).

## [1.0.2] - 2026-12-16

Installation par simple décompression : le zip de la release se décompresse dans `cstrike/`, on redémarre, et le pack
marche, sans rien compiler, renommer ni éditer (prérequis : Metamod:Source, SourceMod et Stripper:Source).

### Ajouté

- Zip de la release, le même en 32 et en 64 bits, à poser tel quel dans `cstrike/` (`addons/`, `cfg/`, `maps/`,
  `materials/`, `models/`, `sound/`).
- Plugin `jailbreak_server.smx` : exécute `cfg/jailbreak_server.cfg` à chaque map (cvar `sm_jailbreak_server_cfg`,
  1 par défaut) : plus de ligne à ajouter dans `server.cfg`.
- `cfg/mapcycle_jailbreak.txt`, choisi par `cfg/jailbreak_server.cfg` : le serveur reste sur la map du pack sans
  éditer `mapcycle.txt`.

### Vérifié

- Sur un serveur neuf (version 11345315 de CS:S, Metamod:Source, SourceMod et Stripper:Source 1.2.2-git166 seuls), zip
  de la release tel que téléchargé décompressé dans `cstrike/` puis redémarrage, en 32 bits (SourceMod 1.12) et en
  64 bits (SourceMod 1.13) : Stripper et les 33 plugins chargés sans erreur, réglages et cycle des maps appliqués,
  armurerie conforme, partie de bots.

## [1.0.1] - 2026-12-16

Mise à jour de Counter-Strike: Source du 15 décembre 2026 (version 11345315) : documentation seulement, aucun plugin,
config ni fichier de map ne change.

### Corrigé

- Installation : Stripper:Source 1.2.2-git166 ou plus récent (releases GitHub d'AlliedModders, paquet `mms1.12`). La
  version 1.2.2-git141 de bailopan.net, conseillée jusqu'ici, ne se charge plus sous Linux depuis cette mise à jour, et
  sans Stripper l'armurerie disparaît.

### Ajouté

- Installation sur le serveur 64 bits (`srcds_run_64`) : Metamod:Source 1.12, SourceMod 1.13 et Stripper:Source
  1.2.2-git166 ; SourceMod 1.13 charge tels quels les plugins compilés du dépôt.

### Vérifié

- Nouvelle version de CS:S, en 32 bits (SourceMod 1.12) et en 64 bits (SourceMod 1.13), avec des bots : les 32 plugins
  chargés sans erreur, armurerie (armes de la map conformes à la config Stripper), skins, No Block, ouverture des
  cellules, `sm_smite`, `sm_ratelist`, `!plainte`, dernier CT, annonce de la DV. Les menus de la DV, les cadeaux et le
  Deagle magique ne se testent pas avec des bots.

## [1.0.0] - 2026-10-26

Remaster du pack ba_jail de 2012 pour SourceMod 1.12.

### Corrigé

- **DV** (réécrite) : tout le serveur restait gelé si le dernier prisonnier fermait la question « Voulez-vous votre
  DV ? » (menu sans fin) ; elle expire maintenant après 20 s et tout le monde est dégelé quoi qu'il arrive (refus,
  fermeture, mort, déconnexion, fin de round). Les menus gardés ouverts restaient valables plus tard : le choix est
  revérifié (même round, dernier prisonnier vivant, gardien vivant). Plus d'action sur un gardien parti ni sur un
  index jamais rempli (Isoloire, Brochette), plus d'entités 316 et 319 colorées en dur. Cvars des sons renommées
  (`sm_dv_son_*`) : leurs noms contenaient des espaces.
- **Dernier CT** : crash du serveur possible (modèle non initialisé quand aucun prisonnier n'était en vie).
- **Ouverture des cellules** : visait la map `_v6_a3` au lieu de `_v6`, donc ne faisait rien ; bouton cherché avec une
  tolérance, activateur vérifié.
- **Plaintes** : `!plainte` ne marchait pas dans le chat, les admins root ne recevaient rien, « Unknown command »
  après l'envoi, couleurs du joueur interprétées, délai non remis à zéro pour un nouveau joueur.
- **Tags de clan** : la config n'était jamais appliquée ; tag posé par l'extension cstrike (l'ancien include reposait
  sur une signature disparue).
- **Spray Trace** : punitions ciblées par pseudo (risque d'injection et de mauvaise cible), maintenant par `#userid` ;
  ban temporaire jamais appliqué ; handles de cvars fermés à tort ; fuite des menus.
- **CD Announcer** : chemin du journal doublé (erreur à chaque démarrage), code pays (GeoIP2).
- **Country Filter** : code pays (GeoIP2).
- **EvilDeagle, SpawnTools7** : dossier de sauvegarde créé sans droit d'écriture ; `RemoveEdict` remplacé.
- **SimpleSkins** : joueur invalide à l'apparition.
- Fonctions obsolètes remplacées (`GetClientAuthString`, `FindSendPropOffs`, `GetMaxClients`) : tout compile sans
  avertissement.

### Ajouté

- DV : Lancer de Deagle et Basket se jouent avec un Deagle vide ; lunette bloquée dans les duels « unscope ».
- Cadeaux activés pour les prisonniers (dans le pack, tous les `gift_*_who` valaient 0 : personne n'y avait droit).
- SMAC à jour (fork srcdslab) et Little Anti-Cheat 1.7.4.
- Réglages réunis dans `cfg/jailbreak_server.cfg` ; fichier `.nav` de la map pour les bots.
- Compilation automatique des plugins (GitHub Actions).

### Retiré

- `rcon_lock` (supprimait des fichiers de plugins), `smac_kac_banlist` (service fermé), anciens SMAC et Stripper.
