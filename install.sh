#!/bin/bash
# Installe hors et donne la règle à l'assistant. Rejouable (met à jour, n'ajoute la règle qu'une fois).
#   curl -fsSL https://raw.githubusercontent.com/Kestrall/hors/main/install.sh | bash
set -euo pipefail
bin=${HORS_BIN:-$HOME/.local/bin}
mkdir -p "$bin"
curl -fsSL https://raw.githubusercontent.com/Kestrall/hors/main/hors -o "$bin/hors"
chmod +x "$bin/hors"
echo "✓ hors installé dans $bin/hors"
case ":$PATH:" in *":$bin:"*) ;; *) echo "⚠ $bin n'est pas dans ton PATH : ajoute-le à ~/.bashrc" ;; esac

rule='<!-- hors -->
Commande bash dont la sortie n'"'"'est pas nécessaire à la suite (déploiement, build, apt, sauvegarde) :
lance `hors '"'"'<commande>'"'"'`, ne relis RIEN (ni log, ni sleep), et termine ton tour par :
« Lancé dans le terminal. Ça a marché → je continue, ou colle l'"'"'erreur ? ».
Garde les commandes normales quand tu as besoin de la sortie pour raisonner (diagnostic, lecture, recherche).
<!-- /hors -->'
# fichiers d'instructions globaux des assistants présents (Claude Code, Codex)
for f in "$HOME/.claude/CLAUDE.md" "$HOME/.codex/AGENTS.md"; do
  [ -d "$(dirname "$f")" ] || continue
  if grep -q '<!-- hors -->' "$f" 2>/dev/null; then echo "✓ règle déjà présente dans $f"
  else printf '\n%s\n' "$rule" >> "$f"; echo "✓ règle ajoutée à $f"; fi
done
