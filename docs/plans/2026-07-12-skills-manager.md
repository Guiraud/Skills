# Skills Manager Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Fournir une commande shell portable `skills-manager` qui audite et installe les skills de `Guiraud/Skills` dans un projet et dans les emplacements personnels des agents compatibles.

**Architecture:** Un script POSIX shell télécharge une archive du dépôt et un registre public `agents.conf`, avec un registre embarqué de secours. Les emplacements sont résolus relativement au projet donné par `--dir` ou à `$HOME`, canonicalisés pour dédupliquer les liens symboliques, puis comparés dossier par dossier avec `diff -qr`. Un installateur séparé place la commande dans `~/.local/bin`.

**Tech Stack:** POSIX shell, `curl`, `tar`, `diff`, `find`, `mktemp`, `fzf` optionnel, tests shell sans framework externe.

---

### Task 1: Harnais de test et interface CLI

**Files:**
- Create: `tests/test-skills-manager.sh`
- Create: `bin/skills-manager`

1. Écrire des tests échouant pour `--help`, l’obligation de `--dir`, un dossier inexistant et les options inconnues.
2. Exécuter `sh tests/test-skills-manager.sh` et constater l’échec dû au script absent.
3. Implémenter le parseur minimal `-d|--dir`, `-i|--install`, `-h|--help`.
4. Réexécuter les tests et confirmer leur réussite.

### Task 2: Registre des agents et secours hors ligne

**Files:**
- Create: `agents.conf`
- Modify: `bin/skills-manager`
- Modify: `tests/test-skills-manager.sh`

1. Ajouter des tests échouant pour le chargement du registre distant, son format et le secours embarqué.
2. Vérifier l’échec attendu.
3. Définir un format séparé par tabulations : identifiant, libellé, chemin projet, chemin personnel, URL de preuve.
4. Ajouter uniquement les agents dont les chemins natifs ont été vérifiés dans leur documentation officielle.
5. Implémenter le téléchargement et le fallback embarqué.
6. Vérifier les tests.

### Task 3: Audit, canonicalisation et statuts

**Files:**
- Modify: `bin/skills-manager`
- Modify: `tests/test-skills-manager.sh`

1. Tester les statuts `à jour`, `modifié`, `absent` et `externe / non géré` sur des fixtures réelles.
2. Tester les fichiers locaux supplémentaires et les liens symboliques dédupliqués.
3. Vérifier les échecs attendus.
4. Implémenter l’inventaire projet + `$HOME`, la canonicalisation et `diff -qr`.
5. Vérifier les tests.

### Task 4: Sélections et installation

**Files:**
- Modify: `bin/skills-manager`
- Modify: `tests/test-skills-manager.sh`

1. Tester le menu numéroté sans `fzf`, la présélection `.agents/skills`, la sélection des skills et agents, et le remplacement intégral d’une version locale différente.
2. Tester que les skills externes ne sont jamais modifiés.
3. Tester la proposition d’installation personnelle seulement si le skill est absent de `$HOME`.
4. Vérifier les échecs attendus.
5. Implémenter les menus `fzf --multi` et le fallback numéroté, puis l’installation atomique par copie temporaire et remplacement.
6. Vérifier les tests.

### Task 5: Installateur système

**Files:**
- Create: `install.sh`
- Modify: `tests/test-skills-manager.sh`

1. Tester une installation dans un faux `$HOME`, le bit exécutable et l’avertissement relatif au `PATH`.
2. Vérifier l’échec attendu.
3. Implémenter le téléchargement vers `~/.local/bin/skills-manager` via fichier temporaire.
4. Vérifier les tests.

### Task 6: Documentation et publication

**Files:**
- Modify: `README.md`

1. Documenter le one-liner, les options, les statuts, les dépendances et des exemples Linux/macOS.
2. Exécuter `sh -n bin/skills-manager install.sh tests/test-skills-manager.sh`.
3. Exécuter `sh tests/test-skills-manager.sh` et vérifier zéro échec.
4. Vérifier `git diff --check` et relire le diff complet.
5. Publier la branche sur GitHub puis intégrer dans `main` après validation.
