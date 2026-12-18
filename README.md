# Skills

Collection de skills réutilisables pour assistants de codage et agents IA compatibles avec le format `SKILL.md`.

## Contenu

| Skill | Usage |
|---|---|
| [Mertonian Coding](./mertonian-coding/SKILL.md) | Appliquer l’éthos mertonien au prompting, au développement et à la revue de code. |
| [Typographie française](./typographie-francaise/SKILL.md) | Produire et corriger des textes selon les conventions typographiques françaises. |
| [Bissection progressive](./bissection-progressive/SKILL.md) | Générer des paliers équilibrés ou isoler une régression par recherche dichotomique. |
| [Juriste publication internet](./juriste-publication-internet/SKILL.md) | Auditer les risques juridiques de publications numériques françaises avec vérification de sources. |
| [ADHD Executive Workflow](./adhd-executive-workflow/SKILL.md) | Réduire la friction de démarrage, reprise et clôture entre assistants IA via `.ai/handoff.md`. |
| [Coût d’usage du site](./cout-usage-site/SKILL.md) | Estimer et représenter les coûts mensuels d’un site selon son usage moyen, à partir du pad `Prix_Stockage`. |

| [AI Act Compliance Analyzer](./ai-act-compliance-analyzer/SKILL.md) | Auditer les obligations du règlement UE 2024/1689, notamment la transparence et le contrôle éditorial. |

### Skills tiers importés

Copiés sans modification de contenu depuis leurs dépôts d’origine ; chaque dossier contient un `UPSTREAM.md` (dépôt, commit, licence) et le fichier de licence d’origine.

| Skill | Source | Licence | Usage |
|---|---|---|---|
| [RGAA Dev](./rgaa-dev/SKILL.md) | [Isalafont/claude-skill-rgaa-dev](https://github.com/Isalafont/claude-skill-rgaa-dev) | Licence Ouverte 2.0 | Implémenter l’accessibilité (RGAA 4.1.2, WCAG 2.2 AA, WAI-ARIA 1.2), exemples Rails et DSFR. |
| [RGAA Audit](./rgaa-audit/SKILL.md) | [Isalafont/claude-skill-rgaa-dev](https://github.com/Isalafont/claude-skill-rgaa-dev) | Licence Ouverte 2.0 | Rapport de conformité RGAA par analyse statique (renommé depuis `audit` ; nécessite `rgaa-dev`). |
| [Albert API](./albert-api/SKILL.md) | [etalab-ia/skills](https://github.com/etalab-ia/skills) | MIT | Utiliser l’API d’IA générative interministérielle Albert. |
| [Guides ANSSI](./anssi-guides/SKILL.md) | [etalab-ia/skills](https://github.com/etalab-ia/skills) | MIT | Trouver et citer les guides de l’ANSSI. |
| [APIs data.gouv.fr](./datagouv-apis/SKILL.md) | [etalab-ia/skills](https://github.com/etalab-ia/skills) | MIT | Interroger le catalogue, les fichiers tabulaires et les métriques de data.gouv.fr. |
| [LaSuite UI Kit](./lasuite-ui-kit/SKILL.md) | [etalab-ia/skills](https://github.com/etalab-ia/skills) | MIT | Construire des interfaces React pour les applications LaSuite. |
| [React DSFR](./react-dsfr/SKILL.md) | [etalab-ia/skills](https://github.com/etalab-ia/skills) | MIT | Construire des interfaces React conformes au DSFR. |
| [RGAA](./rgaa/SKILL.md) | [etalab-ia/skills](https://github.com/etalab-ia/skills) | MIT | Auto-évaluation RGAA 4.1.2 assistée (HTML, React/JSX, Rails/ERB). |
| [Sécurité développement](./securite-developpement/SKILL.md) | [etalab-ia/skills](https://github.com/etalab-ia/skills) | MIT | Règles essentielles de sécurité DINUM/ANSSI pour applications de l’État. |
| [Usage IA agents de l’État](./usage-ia-agents-etat/SKILL.md) | [etalab-ia/skills](https://github.com/etalab-ia/skills) | MIT | Cadre d’usage de l’IA générative pour les agents publics. |
| [Green Claude](./green-claude/SKILL.md) | [Institut-du-Numerique-Responsable/green-claude](https://github.com/Institut-du-Numerique-Responsable/green-claude) | Apache-2.0 et CC-BY-4.0 | Écoconception et sobriété du code (RGESN, GR491). |

Les skills d’`etalab-ia/skills` se référencent entre eux (`../anssi-guides/`, `../securite-developpement/`) : installez-les ensemble. Les hooks et l’installateur de `green-claude` et `claude-skill-rgaa-dev` ne sont pas inclus ; seul le dossier du skill l’est.

Chaque dossier contient un `SKILL.md`. Les scripts et références nécessaires au fonctionnement du skill restent dans le même dossier : copiez donc toujours le dossier complet.

## Gestion automatique avec `skills-manager`

`skills-manager` vérifie les skills installés dans un projet et dans les emplacements personnels sous `$HOME`. Il compare les dossiers complets avec la branche `main` de ce dépôt et peut installer ou mettre à jour les skills de cette collection.

### Installer la commande

Sous Linux ou macOS :

```bash
curl -fsSL https://raw.githubusercontent.com/Guiraud/Skills/main/install.sh | sh
```

L’installateur place la commande dans `~/.local/bin/skills-manager`. S’il manque au `PATH`, l’installateur affiche la ligne à ajouter à la configuration du shell.

### Vérifier un projet

Le dossier est toujours obligatoire. Utilisez `.` pour le dossier courant :

```bash
skills-manager --dir .
skills-manager -d /chemin/vers/un-projet
```

Pour chaque emplacement projet et personnel connu, le résultat distingue :

- `à jour` : le dossier local est identique à GitHub ;
- `modifié` : un fichier diffère, manque ou existe seulement localement ;
- `absent` : le skill de cette collection n’est pas installé ;
- `externe / non géré` : le skill local n’existe pas dans `Guiraud/Skills` et ne sera jamais modifié.

Les liens symboliques sont suivis et les emplacements qui pointent vers le même dossier ne sont analysés qu’une fois.

### Installer ou mettre à jour des skills

```bash
skills-manager --dir . --install
skills-manager -d /chemin/vers/un-projet -i
```

Le mode installation :

1. propose les skills de `Guiraud/Skills` ;
2. propose les agents cibles, avec `.agents/skills/` présélectionné ;
3. installe dans le projet indiqué par `--dir` ;
4. remplace intégralement une version locale différente par la version GitHub ;
5. propose aussi une installation personnelle si le skill est absent de `$HOME`.

`fzf` fournit la sélection multiple lorsqu’il est disponible. Sans `fzf`, la commande affiche les instructions d’installation adaptées puis utilise automatiquement un menu numéroté de secours.

```bash
# macOS
brew install fzf

# Debian ou Ubuntu
sudo apt install fzf

# Fedora
sudo dnf install fzf

# Arch Linux
sudo pacman -S fzf
```

### Agents pris en charge

Le registre public [`agents.conf`](./agents.conf) contient uniquement des agents pour lesquels un emplacement natif de skills a été vérifié dans une documentation publique :

- standard multi-agent `.agents/skills` ;
- Claude Code, OpenAI Codex et GitHub Copilot ;
- Gemini CLI, Cursor et Amp ;
- Cline, Kilo Code et Kiro ;
- OpenCode, Factory Droid et Google Antigravity ;
- Kimi Code CLI, Qwen Code et Pi.

Le registre est téléchargé à chaque exécution afin de permettre l’ajout de nouveaux agents sans réinstaller la commande. Si le réseau est indisponible, `skills-manager` utilise un registre minimal embarqué. Le téléchargement des skills reste toutefois nécessaire pour comparer ou installer leur version actuelle.

### Dépendances

- shell compatible POSIX ;
- `curl`, `tar`, `diff`, `find`, `awk` et les utilitaires Unix usuels ;
- `fzf` facultatif.

Afficher l’aide :

```bash
skills-manager --help
```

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
cp -R Skills/{mertonian-coding,typographie-francaise,bissection-progressive,juriste-publication-internet,adhd-executive-workflow,cout-usage-site,ai-act-compliance-analyzer,gdpr-audit-prep,portfolio-compliance-audit,rgaa-dev,rgaa-audit,albert-api,anssi-guides,datagouv-apis,lasuite-ui-kit,react-dsfr,rgaa,securite-developpement,usage-ia-agents-etat,green-claude} .agents/skills/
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
        └── adhd-executive-workflow/
            ├── SKILL.md
            └── examples/handoff-template.md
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

## Audit RGPD

[gdpr-audit-prep](./gdpr-audit-prep/README.md) : skill tiers de Borghei, MIT + Commons Clause, avec commandes de préparation d'audit et de contrôle du registre des traitements.

## Audit transversal

[portfolio-compliance-audit et commande guiraud-audit](./portfolio-compliance-audit/README.md) : audits multiréférentiels en lecture seule.
