# Audit transversal

Python 3.8+ et Codex CLI requis. Depuis le clone Skills :

```bash
mkdir -p ~/.local/bin
install -m 755 bin/guiraud-audit ~/.local/bin/guiraud-audit
skills-manager --dir . --install
```

Installer les skills concernés au niveau personnel pour les audits récursifs.

```bash
guiraud-audit . --rgpd
guiraud-audit . --all --recursive
guiraud-audit . --rgpd --run
guiraud-audit . --all --recursive --run --report ~/audit-2026
```

Filtres : --rgpd, --ai-act, --rgaa, --security, --publication, --ecodesign. Sans filtre, tous les référentiels. Sans --run, plan uniquement. --run lance Codex en lecture seule et autorise un traitement distant éventuel : vérifier les données accessibles et les autorisations avant lancement. Le sandbox ne garantit pas la confidentialité. --report exige un nouveau dossier extérieur au périmètre et écrit un rapport par dépôt et un index. Le mode récursif ne suit pas les liens symboliques et ne déduplique pas les clones distincts. Aucune certification juridique.
