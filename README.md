# Skills

Collection de skills réutilisables pour assistants de codage et agents IA compatibles avec le format `SKILL.md`.

## Contenu

| Skill | Usage |
|---|---|
| [Mertonian Coding](./mertonian-coding/SKILL.md) | Appliquer l’éthos mertonien au prompting, au développement et à la revue de code. |
| [Typographie française](./typographie-francaise/SKILL.md) | Produire et corriger des textes selon les conventions typographiques françaises. |
| [Bissection progressive](./bissection-progressive/SKILL.md) | Générer des paliers équilibrés ou isoler une régression par recherche dichotomique. |
| [Juriste publication internet](./juriste-publication-internet/SKILL.md) | Auditer les risques juridiques de publications numériques françaises avec vérification de sources. |

Chaque dossier contient un `SKILL.md`. Les scripts et références nécessaires au fonctionnement du skill restent dans le même dossier : copiez donc toujours le dossier complet.

## Installation rapide

### 1. Cloner la collection

```bash
git clone --depth 1 https://github.com/Guiraud/Skills.git
```

### 2. Installer un skill

Remplacez `mertonian-coding` par le dossier voulu.

La destination `.agents/skills/` est le choix le plus portable : elle est reconnue par Codex, Gemini CLI, OpenCode et Pi.

```bash
mkdir -p .agents/skills
cp -R Skills/mertonian-coding .agents/skills/
```

Pour installer tous les skills :

```bash
mkdir -p .agents/skills
cp -R Skills/{mertonian-coding,typographie-francaise,bissection-progressive,juriste-publication-internet} .agents/skills/
```

Sous PowerShell :

```powershell
New-Item -ItemType Directory -Force .agents/skills
Copy-Item -Recurse Skills/mertonian-coding .agents/skills/
```

Inspectez toujours le contenu d’un skill tiers avant de l’activer, en particulier ses scripts et les actions qu’il demande à l’agent d’exécuter.

## Installation selon l’agent

### OpenAI Codex

Codex découvre les skills de projet dans `.agents/skills/` et les skills personnels dans `$HOME/.agents/skills/`.

Projet courant :

```bash
mkdir -p .agents/skills
cp -R Skills/mertonian-coding .agents/skills/
```

Tous les projets de l’utilisateur :

```bash
mkdir -p "$HOME/.agents/skills"
cp -R Skills/mertonian-coding "$HOME/.agents/skills/"
```

Démarrez une nouvelle tâche Codex après l’installation. Codex peut sélectionner automatiquement le skill grâce à son champ `description`.

Documentation : [personnalisation et skills Codex](https://learn.chatgpt.com/docs/customization/overview#skills).

### Cursor

Cursor utilise le standard Agent Skills. Placez le dossier complet dans :

- le projet : `.cursor/skills/<nom-du-skill>/` ;
- le profil utilisateur : `~/.cursor/skills/<nom-du-skill>/`.

Installation dans le projet :

```bash
mkdir -p .cursor/skills
cp -R Skills/mertonian-coding .cursor/skills/
```

Ouvrez ensuite une nouvelle conversation Cursor. Le skill peut être chargé automatiquement lorsque la demande correspond à sa description ou invoqué explicitement depuis l’interface lorsqu’il est proposé.

Documentation : [annonce officielle des Agent Skills dans Cursor](https://forum.cursor.com/t/cursor-2-4-skills/149402).

### Gemini CLI

Gemini CLI reconnaît les emplacements suivants :

- projet : `.gemini/skills/` ou `.agents/skills/` ;
- utilisateur : `~/.gemini/skills/` ou `~/.agents/skills/`.

Installation portable dans le projet :

```bash
mkdir -p .agents/skills
cp -R Skills/mertonian-coding .agents/skills/
```

Installation personnelle :

```bash
mkdir -p "$HOME/.gemini/skills"
cp -R Skills/mertonian-coding "$HOME/.gemini/skills/"
```

Dans une session Gemini CLI déjà ouverte :

```text
/skills reload
/skills list
```

Pour travailler directement sur une copie locale sans la déplacer :

```text
/skills link ./Skills/mertonian-coding --scope workspace
```

Documentation : [gestion des Agent Skills dans Gemini CLI](https://geminicli.com/docs/cli/using-agent-skills/).

### OpenCode

OpenCode découvre notamment :

- projet : `.opencode/skills/`, `.agents/skills/` ou `.claude/skills/` ;
- utilisateur : `~/.config/opencode/skills/`, `~/.agents/skills/` ou `~/.claude/skills/`.

Installation native dans le projet :

```bash
mkdir -p .opencode/skills
cp -R Skills/mertonian-coding .opencode/skills/
```

Installation personnelle :

```bash
mkdir -p "$HOME/.config/opencode/skills"
cp -R Skills/mertonian-coding "$HOME/.config/opencode/skills/"
```

Relancez OpenCode pour actualiser la découverte. Le nom du dossier doit correspondre au champ `name` du frontmatter.

Documentation : [Agent Skills dans OpenCode](https://opencode.ai/docs/skills).

### Pi

Pi reconnaît notamment :

- projet : `.pi/skills/` ou `.agents/skills/` ;
- utilisateur : `~/.pi/agent/skills/` ou `~/.agents/skills/`.

Installation dans le projet :

```bash
mkdir -p .pi/skills
cp -R Skills/mertonian-coding .pi/skills/
```

Installation personnelle :

```bash
mkdir -p "$HOME/.pi/agent/skills"
cp -R Skills/mertonian-coding "$HOME/.pi/agent/skills/"
```

Un skill peut aussi être chargé ponctuellement :

```bash
pi --skill ./Skills/mertonian-coding
```

Dans Pi, forcez son chargement avec :

```text
/skill:mertonian-coding
```

Documentation : [Skills dans Pi](https://pi.dev/docs/latest/skills).

### Claude Code

Claude Code charge les skills depuis :

- le projet : `.claude/skills/<nom-du-skill>/` ;
- le profil utilisateur : `~/.claude/skills/<nom-du-skill>/`.

Installation dans le projet :

```bash
mkdir -p .claude/skills
cp -R Skills/mertonian-coding .claude/skills/
```

Créez ensuite une nouvelle session Claude Code pour que le skill soit découvert.

## Installation multi-agent recommandée

Si un même dépôt est utilisé avec plusieurs agents, installez une seule copie dans `.agents/skills/` lorsque tous les outils concernés reconnaissent cet emplacement :

```text
mon-projet/
└── .agents/
    └── skills/
        ├── mertonian-coding/
        │   └── SKILL.md
        ├── typographie-francaise/
        │   └── SKILL.md
        ├── bissection-progressive/
        │   ├── SKILL.md
        │   └── bisect.ts
        └── juriste-publication-internet/
            ├── SKILL.md
            └── prompt-source.md
```

Pour Cursor ou Claude Code, qui utilisent leurs propres emplacements, vous pouvez conserver une copie dédiée ou créer un lien symbolique vers `.agents/skills/`.

Exemple sous Linux ou macOS pour Cursor :

```bash
mkdir -p .cursor
ln -s ../.agents/skills .cursor/skills
```

## Mise à jour

Si vous avez cloné ce dépôt :

```bash
cd Skills
git pull --ff-only
```

Recopiez ensuite le dossier mis à jour vers l’emplacement utilisé par votre agent. Si vous utilisez un lien symbolique vers le clone, le `git pull` suffit.

## Vérification

Après installation :

1. vérifiez que `<emplacement>/<nom-du-skill>/SKILL.md` existe ;
2. ouvrez une nouvelle session ou rechargez les skills lorsque l’agent le permet ;
3. demandez à l’agent de lister ses skills disponibles ;
4. testez une requête correspondant clairement au champ `description` du skill.

## Avertissement juridique

Le skill juridique fournit une aide à l’analyse et ne remplace pas la consultation d’un avocat. Les textes, délais, sanctions et jurisprudences doivent être vérifiés dans des sources officielles à la date de l’analyse.
