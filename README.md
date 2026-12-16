# CSS-BaJail-Remastered

> **Installation** : avec Metamod:Source 1.12, SourceMod (1.12 en 32 bits, 1.13 en 64 bits) et Stripper:Source 1.2.2-git166 ou plus récent déjà sur le serveur, décompresser le zip de la [dernière release](https://github.com/WareZ57/CSS-BaJail-Remastered/releases/latest) dans `cstrike/` et redémarrer ([détails](#installation)).

Le pack **ba_jail** d'un serveur Counter-Strike: Source de 2012 : la map `ba_jail_electric_razor_v6`, ses skins, ses
sons et les plugins de la communauté de l'époque. Tout a été audité ligne par ligne, corrigé et porté pour
SourceMod 1.12. Même démarche que [CSS-RP-Remastered](https://github.com/WareZ57/CSS-RP-Remastered).

## Le mode

Des prisonniers (T) et des gardiens (CT), deux prisonniers pour un gardien.

- **Équipes** : le ratio 2 T pour 1 CT est tenu par TeamRatioControl, qui rééquilibre en fin de round. Pas de tir
  allié, pas de collision entre joueurs.
- **Skins** : gardien en policier, prisonnier en tenue de prison.
- **Ouverture des cellules** : annoncée dans le chat avec le nom de celui qui a appuyé sur le bouton.
- **Dernier CT** : annoncé avec un son ; il prend l'apparence d'un prisonnier (« espion »).
- **Dernière Volonté (DV)** : quand il ne reste qu'un prisonnier, tout le monde est gelé le temps qu'il réponde (20 s
  au plus), puis il choisit son duel avec `!dv`.
- **Cadeaux** : `!gift` donne aux prisonniers un bonus ou un malus au hasard, 3 fois par map.
- **Deagle magique** : un Deagle à une balle, très puissant, posé aux positions enregistrées par un admin.
- **Armurerie** : la config Stripper remplace les MAC-10 par des Deagle et ajoute 5 Scout, 5 M3, 5 P90 et 5 FAMAS ;
  elle cache aussi un G3SG1 (« Autonoob ») et 6 Elite (« Bateuse cachée »), comme le pack d'origine.
- **Serveur** : connexions annoncées avec le pays, filtre de pays (France, Belgique, Suisse, DOM-TOM, Canada), un mort
  qui se reconnecte ne réapparaît pas dans le même round, plaintes aux admins, tags de clan selon les droits.
- **Anti-cheat** : SMAC (le cœur et 13 modules) et Little Anti-Cheat.

### Les duels de la Dernière Volonté

| Duel | Armes | Contre |
|---|---|---|
| Roulette, Roulette chinoise, Planche pirate | Deagle | un gardien au choix |
| Lancer de Deagle, Basket | Deagle **vide** (on le lance) | un gardien au choix |
| Cut, Cut aqua | couteau | un gardien au choix |
| Unscop AWP, Unscop Scout | AWP ou Scout, couteau ; **lunette bloquée** | un gardien au choix |
| Isoloire | M249, le prisonnier a 200 PV | tous les gardiens (2 au moins) |
| Brochette | AWP et 200 PV pour le prisonnier, M4A1 pour les gardiens | tous les gardiens (3 au moins) |

Les positions des duels sont celles de `ba_jail_electric_razor_v6` : la DV n'est proposée que sur cette map.

## Contenu du dépôt

```
cstrike/
├── addons/sourcemod/
│   ├── plugins/               plugins compilés (SourceMod 1.12, chargés aussi par la 1.13 en 64 bits)
│   ├── scripting/             sources (et include/)
│   └── translations/
├── addons/stripper/maps/      modifications de la map (armurerie)
├── cfg/jailbreak_server.cfg   réglages de partie, appliqués par jailbreak_server.smx à chaque map
├── cfg/mapcycle_jailbreak.txt cycle des maps (la seule map du pack)
├── cfg/sourcemod/             réglages des plugins
├── maps/                      ba_jail_electric_razor_v6 (.bsp et .nav)
├── materials/ models/         skins gardien et prisonnier
└── sound/                     sons de la DV et du dernier CT
```

## Installation

Le pack tourne sur le serveur dédié 32 bits de Counter-Strike: Source (Linux ou Windows) et sur le serveur 64 bits
(`srcds_run_64`, testé sous Linux). Les plugins compilés du dépôt servent aux deux : SourceMod 1.13 les charge tels
quels.

| Serveur | Prérequis |
|---|---|
| 32 bits (`srcds_run`) | [Metamod:Source 1.12](https://www.sourcemm.net/downloads.php?branch=stable), [SourceMod 1.12](https://www.sourcemod.net/downloads.php?branch=stable) et [Stripper:Source](https://github.com/alliedmodders/stripper-source/releases/latest) 1.2.2-git166 ou plus récent |
| 64 bits (`srcds_run_64`) | [Metamod:Source 1.12](https://www.sourcemm.net/downloads.php?branch=stable), [SourceMod 1.13](https://www.sourcemod.net/downloads.php?branch=dev) et [Stripper:Source](https://github.com/alliedmodders/stripper-source/releases/latest) 1.2.2-git166 ou plus récent |

Stripper : prendre le paquet `mms1.12` (pour Metamod:Source 1.12) ; le paquet Linux contient aussi le 64 bits. Sous
Linux, la version 1.2.2-git141 de bailopan.net ne se charge plus depuis la mise à jour de CS:S du 15 décembre 2026
(`meta list` affiche `<ERROR>` à sa place) : sans Stripper, pas d'armurerie.

Testé le 2026-12-16 sur la version 11345315 de CS:S, sur un serveur neuf où seul le zip de la release a été
décompressé après Metamod:Source 1.12.0-git1231, SourceMod et Stripper:Source 1.2.2-git166 : en 32 bits avec SourceMod 1.12.0.7266, en 64 bits avec SourceMod 1.13.0.7509. En 32 bits, prendre
SourceMod 1.12.0.7267 ou plus récent, ou laisser sa mise à jour automatique active : la mise à jour de CS:S a déplacé
des données que SourceMod 1.12.0.7267 corrige. Le pack ne s'en sert pas, d'autres plugins si.

1. **Décompresser** le zip de la [dernière release](https://github.com/WareZ57/CSS-BaJail-Remastered/releases/latest)
   (le même en 32 et en 64 bits) dans le dossier `cstrike/` du serveur. Il contient `addons/`, `cfg/`, `maps/`,
   `materials/`, `models/` et `sound/`.
2. **Redémarrer** le serveur sur la map du pack : `+map ba_jail_electric_razor_v6` dans la ligne de démarrage.

Rien à compiler, à renommer ni à éditer :
- **Réglages de partie** : `jailbreak_server.smx` exécute `cfg/jailbreak_server.cfg` à chaque map
  (`sm_jailbreak_server_cfg 0` dans `cfg/sourcemod/jailbreak_server.cfg` pour l'en empêcher) ; ce fichier fait aussi
  tourner le serveur sur la seule map du pack (`cfg/mapcycle_jailbreak.txt`).
- **Pays** (facultatif) : déposer une base GeoIP au format `.mmdb` dans `addons/sourcemod/configs/geoip/`, par exemple
  [DB-IP Lite Country](https://db-ip.com/db/download/ip-to-country-lite) (gratuite). Sans elle, le filtre de pays
  laisse entrer tout le monde et les connexions sont annoncées sans pays.
- **Téléchargements** : la map (4 Mo), les skins et les sons passent par le serveur de jeu ; un FastDL
  (`sv_downloadurl`) les rend plus rapides.

Vérification : `sm plugins list` doit lister 33 plugins en plus de ceux de SourceMod, dont `*~ Plugin DV ~*` et
`BaJail server config`, et `meta list` doit montrer Stripper chargé (`Stripper (1.2.2) by BAILOPAN`, pas `<ERROR>`).

## Commandes

Dans le chat : `!commande`, ou `/commande` sans que le message s'affiche ; dans la console : `sm_commande`.

**Joueurs**

| Commande | Effet |
|---|---|
| `!dv` | choisir son duel, quand on est le dernier prisonnier en vie |
| `!plainte <message>` | plainte envoyée aux admins, une par minute |
| `!gift` | cadeau au hasard pour les prisonniers : PV, vitesse, dégâts, AWP, USP, kevlar, grenades, soin, balise, espion… ou aveuglement, feu, PV et vitesse en moins |
| `!medik`, `!spy`, `!balise <joueur>` | utiliser le cadeau reçu : soigner les alliés proches, skin espion, balise sur un joueur |
| `sm_rate <joueur>` | taux réseau d'un joueur |

**Admins**

| Commande | Droit | Effet |
|---|---|---|
| `sm_smite <joueur>` | `f` | tuer d'un éclair |
| `sm_spraytrace`, `sm_removespray`, `sm_adminspray <joueur>` | `d` | auteur d'un spray, l'effacer, le reproduire ; menu de punition |
| `sm_evildeagle 0/1`, `sm_evildeagle_show`, `_save`, `_remove` | `m` | Deagle magique : activer, voir, enregistrer ou retirer ses positions |
| menu `!admin` → Spawn Tools 7 | `m` | ajouter ou retirer des points d'apparition |
| `sm_ratelist` | admin | taux réseau de tous les joueurs |
| `smac_status`, `smac_addcmd`, `smac_removecmd`… | admin | état et réglages de SMAC |
| `lilac_ban_status` | console serveur | état des bannissements de Little Anti-Cheat |

**Tags de clan** selon les droits : `t` Leader, `a` Admin, `s` VIP, `q` et `p` tags perso (`plugin_clantag.cfg`). Les
plaintes arrivent aux admins qui ont le droit `f`, ou root.

## Réglages

| Fichier | Contenu |
|---|---|
| `cfg/jailbreak_server.cfg` | tir allié, équilibrage, voix ; ratio 2:1 (`sm_trc_*`) ; Deagle magique (`sm_evildeagle_*`) ; cycle des maps. Exécuté à chaque map par `jailbreak_server.smx` |
| `cfg/sourcemod/dv.cfg` | sons de la DV (`sm_dv_son_*`), créé au premier démarrage |
| `cfg/sourcemod/sm_dernier_ct.cfg` | annonce, son et espion du dernier CT |
| `cfg/sourcemod/plugin_gift.cfg` | cadeaux : pour qui, probabilités, nombre par map |
| `cfg/sourcemod/country_filter_2nd_edition.cfg` | pays autorisés |
| `cfg/sourcemod/simpleskins.cfg` | skins |
| `cfg/sourcemod/plugin_clantag.cfg` | tags de clan |
| `cfg/sourcemod/lilac_config.cfg` | Little Anti-Cheat (son contrôle des cvars est coupé : SMAC le fait déjà) |

**Little Anti-Cheat bannit définitivement par défaut** (`lilac_ban_length 0`).

## Audit et corrections

Aucune backdoor dans ce pack : pas de SteamID ni d'IP codés en dur, pas de droit admin caché, pas de connexion
extérieure. Les vrais problèmes étaient des bugs, tous corrigés (détail dans [CHANGELOG.md](CHANGELOG.md)) :

- **DV** : si le dernier prisonnier fermait la question, **tout le serveur restait gelé jusqu'à la fin du round** ; les
  menus restaient valables au round suivant ; actions sur des joueurs partis ; réglages impossibles (cvars avec des
  espaces).
- **Dernier CT** : un modèle non initialisé pouvait **faire planter le serveur**.
- **Ouverture des cellules** : visait un autre nom de map, donc ne marchait jamais.
- **Spray Trace** : punitions qui ciblaient le joueur par son pseudo, ban temporaire cassé, fuite de mémoire.

La map lance au chargement une commande serveur, `phys_pushscale 900` (réglage physique), sans danger.

Pas repris du pack : `rcon_lock` (il supprimait des fichiers de plugins), `smac_kac_banlist` (liste de bannis d'un
service fermé), les vieux binaires de SMAC et de Stripper.

Cinq plugins n'existaient qu'en binaire : `adminsmite`, `antirejoin`, `gift`, `noblock` et `ratechecker`. Ils ont été
inspectés (fonctions appelées, textes, commandes) et ne font rien d'anormal ; ils sont fournis tels quels.

## Crédits

- **Plugins** : Delachambre (DV) ; Steven (dernier CT, ouverture des cellules, plaintes, tags de clan) ; meng
  (SimpleSkins, TeamRatioControl, EvilDeagle, SpawnTools7) ; Fredd (CD Announcer) ; Bacardi (Country Filter) ;
  Nican132, CptMoore et Lebson506th (Spray Trace) ; exvel (Anti-Rejoin) ; Hipster (Admin Smite) ; sslice (No Block) ;
  pRED* (RateChecker) ; Raijojp (Global Gift).
- **Anti-cheat** : [SMAC](https://github.com/srcdslab/sm-plugin-SMAC) (SMAC Development Team, fork srcdslab) ;
  [Little Anti-Cheat](https://github.com/J-Tanzanite/Little-Anti-Cheat) (J_Tanzanite).
- **Includes** : morecolors (Dr. McKay), colors (exvel), convar_class (KiD).
- **Map, skins et sons** : leurs auteurs respectifs.
- **Remaster** (2026) : Panda.

## Licence

[GNU GPL v3](LICENSE) pour les plugins, comme SourceMod. La map, les skins et les sons restent la propriété de leurs
auteurs.
