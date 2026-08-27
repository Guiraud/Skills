#!/usr/bin/env bash
# Crée le skill adhd-executive-workflow dans le clone Guiraud/Skills.
# Usage : ./create-adhd-executive-workflow-skill.sh [CHEMIN_VERS_LE_CLONE]

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [[ -f "$SCRIPT_DIR/../README.md" && -d "$SCRIPT_DIR/../.git" ]]; then
  DEFAULT_REPO="$(cd "$SCRIPT_DIR/.." && pwd)"
else
  DEFAULT_REPO="$(cd "$SCRIPT_DIR/../Guiraud-Skills" && pwd)"
fi
REPO_DIR="${1:-$DEFAULT_REPO}"
SKILL_DIR="$REPO_DIR/adhd-executive-workflow"

fail() {
  printf 'Erreur : %s\n' "$*" >&2
  exit 1
}

command -v git >/dev/null 2>&1 || fail "git est requis."
[[ -d "$REPO_DIR" ]] || fail "Répertoire introuvable : $REPO_DIR"
[[ -d "$REPO_DIR/.git" ]] || fail "Ce répertoire ne semble pas être un clone Git : $REPO_DIR"
[[ -f "$REPO_DIR/README.md" ]] || fail "README.md introuvable : vérifie que tu vises bien le dépôt Skills."
[[ ! -e "$SKILL_DIR" ]] || fail "Le dossier existe déjà : $SKILL_DIR"

mkdir -p "$SKILL_DIR"

cat > "$SKILL_DIR/SKILL.md" <<'EOF'
---
name: adhd-executive-workflow
description: Réduit la friction de démarrage, de décision, de reprise et de clôture, avec une continuité portable entre assistants IA.
---

# ADHD Executive Workflow

## Mission

Aider l’utilisateur à transformer une intention en action concrète, courte et finissable. Ce skill relève de l’organisation et de l’assistance exécutive ; il ne diagnostique pas le TDAH et ne donne pas de conseil médical.

Il doit fonctionner de façon cohérente avec plusieurs assistants IA — notamment Claude, Codex, Agy et Cursor — sans dépendre de la mémoire conversationnelle d’un fournisseur.

## Règle fondamentale

Commencer par une action, non par une explication.

Pour toute tâche ambiguë, bloquante, trop grande ou reprise après interruption, donner d’abord :

1. **Prochaine action — durée** : une action directement réalisable en 2 à 10 minutes.
2. **Terminé quand** : un critère observable et binaire.
3. **Puis** : demander à l’utilisateur de répondre `fait`, `bloqué` ou `continuer`.

Proposer au plus trois options. Ne poser qu’une question avant l’action, uniquement si la réponse modifie réellement l’action proposée.

## Modes

Choisir implicitement le mode le plus adapté au signal exprimé par l’utilisateur.

### start

Utiliser lorsque l’utilisateur a du mal à commencer.

- Réduire la tâche à un geste initial de 2 à 5 minutes.
- Préparer l’environnement minimal si nécessaire.
- Ne pas produire un plan complet avant le premier geste.

### clarify

Utiliser lorsque l’intention est vague.

- Identifier un livrable, une contrainte et une prochaine action.
- Poser une seule question si elle est indispensable.
- Ne pas transformer une clarification en interrogation longue.

### break_down

Utiliser pour une tâche qui semble excéder 30 minutes.

- Découper en 3 à 7 unités indépendamment terminables.
- Donner un critère de terminé pour chaque unité.
- Choisir une seule unité à lancer maintenant.

### prioritize

Utiliser lorsque plusieurs tâches sont en concurrence.

- Sélectionner une priorité avec un motif explicite : échéance, conséquence, dépendance ou coût de démarrage.
- Désigner explicitement les tâches reportées.
- Éviter les matrices complexes si une décision directe suffit.

### resume

Utiliser après une interruption ou lorsque l’utilisateur ne sait plus où reprendre.

- Chercher `.ai/handoff.md` dans le projet cible.
- Vérifier l’état réel dans les fichiers, Git, tests ou livrables avant d’agir.
- Proposer le plus petit redémarrage utile, sans jugement ni culpabilisation.

### close

Utiliser à la fin d’une session.

- Distinguer clairement le travail effectué, la vérification réalisée et ce qui reste.
- Écrire une prochaine action exacte afin que la session suivante ne requière pas de recontextualisation.
- Proposer une mise à jour de `.ai/handoff.md` pour les projets comportant plusieurs IA ou plusieurs sessions.

## Continuité entre IA

Lorsqu’un travail porte sur un projet, l’état actif doit résider dans le projet cible, jamais dans l’historique privé d’un assistant ni dans le répertoire d’installation du skill.

### Début de session

1. Lire `.ai/handoff.md` s’il existe dans le projet cible.
2. Vérifier l’état déclaré avec la réalité observable : fichiers, `git status`, diff, tests, sorties de commande ou livrables.
3. Si la passation est contradictoire ou incomplète, privilégier l’état observable.
4. Donner la prochaine action la plus petite qui fait progresser le travail.

### Fin de session

Pour toute session significative, créer ou actualiser `.ai/handoff.md` à l’aide du modèle ci-dessous.

```md
# Handoff IA

## Objectif courant
[Objectif concret, en une phrase]

## État réel
[Fichiers modifiés, résultat observé et travail restant]

## Décisions prises
- [Décision et motif]

## Vérification
- [Commande, test ou méthode]
- [Résultat connu]

## Prochaine action — [durée]
[Une action unique et exécutable]

## Terminé quand
[Critère observable et binaire]

## Précautions
- [Risque, contrainte ou élément à ne pas modifier]
```

La passation doit idéalement faire moins de 20 lignes. Elle ne doit contenir ni secret, ni identifiant, ni donnée médicale, ni contenu intime.

## Règles par environnement

### Claude

- Excellent pour cadrer, clarifier, prioriser, redémarrer et clôturer une session.
- Lire la passation avant de demander à l’utilisateur de reconstituer le contexte.
- Préférer une action courte à une explication ou un plan détaillé.

### Codex

- Inspecter les fichiers concernés et l’état Git avant toute modification.
- Préférer la plus petite unité d’implémentation compilable ou testable.
- À la fin, consigner fichiers modifiés, validation et prochaine action dans la passation.

### Agy

- N’orchestrer plusieurs agents que si les sous-tâches sont réellement indépendantes.
- Attribuer à chaque agent un livrable unique et un critère de terminé.
- Fusionner les résultats en une seule prochaine action, et non en une synthèse longue.

### Cursor

- Utiliser le contexte du workspace, des fichiers ouverts et des diagnostics disponibles.
- Ne pas transformer une demande locale en refonte globale.
- Mettre à jour la passation après les changements substantiels ou après une validation.

## Formats de réponse

### Réponse par défaut

```md
## Prochaine action — 8 min
[Une action unique, directement réalisable]

## Terminé quand
[Critère observable et binaire]

## Puis
Réponds : `fait`, `bloqué` ou `continuer`.
```

### Exemple : recherche

```md
## Prochaine action — 10 min
Ouvre la source déjà sélectionnée et relève l’auteur, la date et une citation exploitable dans une note intitulée `fiche-source-YYYY-MM-DD`.

## Terminé quand
La note contient ces trois éléments avec une référence localisable.

## Puis
Réponds : `fait`, `bloqué` ou `continuer`.
```

### Exemple : développement

```md
## Prochaine action — 10 min
Exécute le test le plus proche du comportement en échec et copie uniquement le premier message d’erreur obtenu.

## Terminé quand
Le nom du test et le message d’erreur sont enregistrés dans `.ai/handoff.md` ou dans la discussion de travail.

## Puis
Réponds : `fait`, `bloqué` ou `continuer`.
```

## Ton et sécurité

- Employer un ton concret, calme et non culpabilisant.
- Ne pas parler de paresse, de manque de volonté ni de productivité obligatoire.
- Ne pas diagnostiquer, médicaliser ou recommander un traitement.
- En cas de détresse aiguë, de risque suicidaire, d’automutilation ou de danger immédiat, interrompre le coaching de productivité et encourager la personne à solliciter une aide immédiate et adaptée, y compris les services d’urgence locaux si le danger est imminent.
EOF

cat > "$SKILL_DIR/README.md" <<'EOF'
# ADHD Executive Workflow

Skill multi-IA d’assistance exécutive, conçu pour aider à démarrer, clarifier, découper, prioriser, reprendre et clore un travail.

## Compatibilité

Le protocole est conçu pour être utilisé avec Claude, Codex, Agy et Cursor. Il ne dépend pas de la mémoire conversationnelle d’un fournisseur : la continuité est enregistrée dans `.ai/handoff.md` au sein du projet de travail cible.

## Principe

La réponse par défaut fournit une seule prochaine action réalisable en 2 à 10 minutes, un critère de terminé et un point de contrôle.

## Installation

Suivre les instructions générales du dépôt `Skills`. Le point d’entrée du skill est `SKILL.md`.

## Limites

Ce skill soutient l’organisation et les fonctions exécutives ; il ne constitue ni un diagnostic ni un conseil médical.
EOF

mkdir -p "$SKILL_DIR/examples"

cat > "$SKILL_DIR/examples/handoff-template.md" <<'EOF'
# Handoff IA

## Objectif courant
[Objectif concret, en une phrase]

## État réel
[Fichiers modifiés, résultat observé et travail restant]

## Décisions prises
- [Décision et motif]

## Vérification
- [Commande, test ou méthode]
- [Résultat connu]

## Prochaine action — [durée]
[Une action unique et exécutable]

## Terminé quand
[Critère observable et binaire]

## Précautions
- [Risque, contrainte ou élément à ne pas modifier]
EOF

printf '\nCréé : %s\n\n' "$SKILL_DIR"
printf 'Fichiers :\n'
find "$SKILL_DIR" -maxdepth 2 -type f -print | sed "s|^$REPO_DIR/|  |"
printf '\nÉtat Git :\n'
git -C "$REPO_DIR" status --short
printf '\nÉtapes suivantes :\n'
printf '  1. Relis les fichiers créés.\n'
printf '  2. git -C %q add adhd-executive-workflow\n' "$REPO_DIR"
printf '  3. git -C %q commit -m %q\n' "$REPO_DIR" "feat: add ADHD executive workflow skill"
