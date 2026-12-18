# Audit RGPD

Import de [Borghei/Claude-Skills](https://github.com/borghei/Claude-Skills/tree/8af464db1719d78007b18bb60079f805ab857739/ra-qm-team/audit-prep/gdpr-audit-prep), commit 8af464db1719d78007b18bb60079f805ab857739. Auteur Amin Borghei. Voir [LICENSE](LICENSE) pour les restrictions commerciales. Le wrapper audit.sh et ce README sont des ajouts Guiraud.

Depuis ce dossier, avec Bash et Python 3 :

```bash
bash audit.sh controls assets/controls_flawed.yaml
bash audit.sh ropa assets/ropa_flawed.yaml
bash audit.sh project /chemin/vers/projet
```

Les deux premières commandes contrôlent des déclarations YAML, pas le code réel. Copiez les modèles sound dans un dossier privé et renseignez des preuves vérifiées. Codes de sortie : 0 sans constat du script, 1 constats, 2 entrée invalide.

La troisième affiche une commande Codex en lecture seule, sans la lancer. Installez d'abord le skill via skills-manager et vérifiez sa disponibilité dans Codex. Examinez la commande avant exécution. Le mode lecture seule ne garantit pas la confidentialité des données envoyées au fournisseur IA : utilisez un environnement autorisé et des données expurgées. Le résultat ne constitue pas une certification.

Les références aux autres skills et au validateur global de contrats dans le SKILL.md original pointent vers le dépôt amont et ne sont pas incluses dans cet import. Vérifiez le droit applicable et les exigences CNIL, notamment les traceurs. Ne présumez pas que toutes les recommandations du skill sont des obligations légales.
