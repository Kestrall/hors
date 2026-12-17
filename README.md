<p align="center"><img src="logo.svg" width="160" alt="hors"></p>

<h1 align="center">hors</h1>
<p align="center">Lance les commandes bavardes dans un terminal séparé, <b>hors</b> du contexte de ton assistant IA.</p>

<p align="center">
  <img alt="licence MIT" src="https://img.shields.io/badge/licence-MIT-green">
  <img alt="bash" src="https://img.shields.io/badge/shell-bash-4eaa25">
  <img alt="Linux" src="https://img.shields.io/badge/plateforme-Linux-informational">
  <img alt="dépendances : aucune" src="https://img.shields.io/badge/d%C3%A9pendances-aucune-lightgrey">
  <img alt="tokens : économie estimée" src="https://img.shields.io/badge/tokens-%E2%89%88%20sortie%2F4%20%C3%A9pargn%C3%A9s-orange">
</p>

## Pourquoi

Quand un assistant (Claude Code, Codex, Aider…) lance `apt upgrade`, un build ou un script de déploiement, toute la sortie entre dans son contexte, puis est relue à chaque tour. `hors` exécute la commande dans une vraie fenêtre de terminal : tu vois tout en direct, l'assistant ne reçoit **qu'une ligne**.

```
$ hors './deploy.sh'
lancé : /tmp/hors/214102-346775.log (code retour : /tmp/hors/214102-346775.rc)
```

À la fin, la fenêtre affiche un bandeau **OK** (vert) ou **ÉCHEC (code N)** (rouge). L'assistant ne relit rien : il te demande « ça a marché, ou colle l'erreur ? » (voir plus bas). Zéro token de relecture, zéro polling.

## Installation

Une seule ligne : installe `hors` **et** ajoute la règle à ton assistant (`~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md` s'ils existent). Rejouable sans doublon, et c'est aussi la mise à jour.

```
curl -fsSL https://raw.githubusercontent.com/Kestrall/hors/main/install.sh | bash
```

`hors` va dans `~/.local/bin` (variable `HORS_BIN` pour changer) ; ce dossier doit être dans ton `PATH`, le script te prévient sinon. Lis `install.sh` avant si tu veux : il fait 25 lignes.

Terminal détecté automatiquement (`$TERMINAL`, `x-terminal-emulator`, gnome-terminal, konsole, xfce4-terminal, kitty, alacritty, xterm). Il faut un environnement graphique.

## Utilisation

```
hors '<commande>'     # lance dans une fenêtre séparée, rend la main tout de suite
hors --stats          # bilan estimé des tokens épargnés
```

Variables : `TERMINAL` (terminal à utiliser), `HORS_DIR` (logs, défaut `/tmp/hors`), `HORS_STATS` (fichier de stats, défaut `~/.local/share/hors/stats.tsv`).

## Règle donnée à l'assistant

Ajoutée automatiquement par `install.sh` (entre `<!-- hors -->` et `<!-- /hors -->`). À la main, pour un autre assistant :

```
Commande bash dont la sortie n'est pas nécessaire à la suite (déploiement, build, apt, sauvegarde) :
lance `hors '<commande>'`, ne relis RIEN (ni log, ni sleep), et termine ton tour par :
« Lancé dans le terminal. Ça a marché → je continue, ou colle l'erreur ? ».
Garde les commandes normales quand tu as besoin de la sortie pour raisonner (diagnostic, lecture, recherche).
```

## Économie de tokens : ce qui est mesuré, ce qui est estimé

- **Mesuré** : `hors --stats` additionne les octets de sortie réellement gardés hors du contexte (`stats.tsv`).
- **Estimé** : on convertit en tokens avec 1 token ≈ 4 octets. C'est un ordre de grandeur, pas une facture.
- **Coût** : chaque `hors` ajoute un tour (ta réponse « OK » ou l'erreur), soit quelques dizaines de tokens.

Ordres de grandeur **estimés, non mesurés** de la sortie évitée par exécution :

| Commande | Sortie typique | Tokens épargnés (≈) |
|---|---|---|
| script de déploiement court | 0,3 Ko | ~75 : **ça ne vaut pas le tour en plus** |
| `apt upgrade` | 20–60 Ko | 5 000–15 000 |
| build / `npm install` / `cargo build` | 10–100 Ko | 2 500–25 000 |
| sauvegarde / rsync verbeux | 50–500 Ko | 12 000–125 000 |

Si ton assistant condense déjà les sorties (ex. un proxy comme `rtk`), le gain réel baisse d'autant. `hors` vaut le coup pour les **sorties longues dont tu n'as pas besoin du détail**, pas pour tout.

## Limites

- Linux avec affichage graphique ; pas de terminal → erreur claire.
- L'assistant n'est pas prévenu de la fin : c'est toi qui réponds. Le log reste dans `$HORS_DIR/<id>.log` s'il doit l'examiner.
- Une commande qui demande un secret se tape dans la fenêtre.

## Licence

MIT
