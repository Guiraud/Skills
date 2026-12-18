# AI Act Compliance Analyzer

Guide pratique du [skill](./SKILL.md) d'analyse du règlement européen 2024/1689 (AI Act). Il aide à identifier les obligations applicables, les preuves manquantes et les corrections nécessaires. Il ne délivre pas de certification juridique.

## Installation

Depuis le dossier de votre projet :

```bash
skills-manager --dir . --install
```

Sélectionnez `ai-act-compliance-analyzer`. Sans gestionnaire :

```bash
git clone --depth 1 https://github.com/Guiraud/Skills.git
mkdir -p .agents/skills
cp -R Skills/ai-act-compliance-analyzer .agents/skills/
```

Pour Claude Code, utilisez également `.claude/skills/` si nécessaire. Ouvrez une nouvelle session et demandez à l'agent de charger le skill.

## Applications concrètes

| Situation | Analyse attendue | Éléments à fournir |
|---|---|---|
| Article journalistique assisté par IA | Article 50 §4 : intérêt public, divulgation, examen humain ou contrôle éditorial et responsabilité éditoriale | Article, historique des versions, responsable, traces de vérification |
| Photographie ou vidéo hypertruquée | Qualification de l'hypertrucage et divulgation adaptée | Original, contenu modifié, contexte de diffusion |
| Podcast avec voix synthétique | Qualification de la voix, éventuel hypertrucage, transparence | Audio, script, méthode de génération, contexte |
| Illustration générée par IA | Marquage fournisseur, éventuelle qualification d'hypertrucage | Image, outil, métadonnées, légende |
| Chatbot d'un service public ou commercial | Information sur l'interaction avec une IA, rôle des acteurs | Interface, parcours utilisateur, documentation |
| Outil de recrutement | Classification des risques, annexe III, obligations selon le rôle | Finalité, critères, processus de décision, supervision |
| Audit d'un site de presse | Inventaire des usages IA et matrice des obligations par contenu | URL, politique éditoriale, échantillon de publications |
| Badge de contribution humaine | Évaluation déontologique distincte de la conformité légale | Notes de recherche, versions, corrections, responsable |

## Prompts prêts à utiliser

### 1. Auditer un article avant publication

> Utilise ai-act-compliance-analyzer pour analyser cet article avant publication. Vérifie l'article 50 §4, deuxième alinéa. Distingue les faits établis des déclarations et des preuves manquantes. Examine si l'exception relative au contrôle éditorial est démontrée. Propose les corrections et, si nécessaire, une mention de transparence.

### 2. Vérifier une image ou vidéo

> Analyse ce contenu et son contexte de diffusion. Détermine si la définition juridique d'un hypertrucage s'applique. Distingue le marquage technique du fournisseur et la divulgation par le déployeur. Examine le régime artistique ou satirique si pertinent. Ne déduis pas l'origine IA du seul aspect visuel.

### 3. Auditer un podcast documentaire

> Analyse ce podcast, son script et les informations sur les voix générées ou modifiées. Identifie les obligations de transparence applicables et propose leur emplacement dans le parcours d'écoute. Signale les éléments manquants sans inventer la provenance des voix.

### 4. Auditer un chatbot

> Analyse la documentation et le parcours utilisateur de ce chatbot. Identifie les rôles, les obligations de l'article 50 §1, les exceptions éventuelles et les autres obligations pertinentes. Fournis une matrice des preuves et des corrections testables.

### 5. Évaluer un outil de recrutement

> Analyse ce système de recrutement au regard des articles 5 et 6 et de l'annexe III. Vérifie la finalité, les conditions de classification, les dates d'application et les obligations propres à chaque acteur. Ne conclus pas automatiquement au haut risque sans examiner les exceptions et conditions.

### 6. Documenter la contribution humaine

> Analyse les traces de production de cet article selon trois critères : idéation originale, friction investigative et relecture effective. Évalue chaque critère séparément et distingue ce résultat déontologique de l'analyse juridique de l'article 50. Ne produis aucun pourcentage d'origine humaine non démontré. Fournis aussi le rapport JSON prévu dans le skill.

### 7. Auditer un ensemble de publications

> Examine cet échantillon de publications. Pour chaque contenu, relève la date, le type, les usages IA déclarés, les preuves, le rôle des acteurs et les obligations applicables. Produis une matrice consolidée et un plan de correction priorisé. Ne généralise pas les conclusions à l'ensemble du site sans échantillonnage justifié.

## Exemple fictif : article d'intérêt public

Un média déclare avoir généré un premier brouillon avec une IA. Un journaliste vérifie les sources, corrige les erreurs et valide le texte. Le média assume la responsabilité éditoriale.

| Élément | Conclusion provisoire |
|---|---|
| Origine du brouillon | Déclarée, à documenter |
| Examen humain | À établir par les traces de vérification et de validation |
| Responsabilité éditoriale | À documenter |
| Exception de l'article 50 §4 | À examiner selon les conditions cumulatives et le droit applicable à la date des faits |

Une absence de preuve ne constitue pas automatiquement une infraction. Si les conditions de l'exception sont établies, l'obligation de divulgation visée par ce passage ne s'applique pas. Les autres obligations restent à examiner séparément.

## Résultats attendus

Le rapport contient un résumé, un inventaire des preuves, une matrice des obligations, une analyse de l'article 50, les risques, un plan d'action, les sources et les limites. Un export JSON est disponible sur demande.

Les statuts distinguent respect démontré, écart constaté, non démontré, non applicable, non encore applicable et indéterminé. Aucun score global de conformité juridique n'est calculé.

## Sources et précautions

- [Règlement UE 2024/1689 sur EUR-Lex](https://eur-lex.europa.eu/eli/reg/2024/1689/oj/fra)
- [Article 50, service d'assistance AI Act](https://ai-act-service-desk.ec.europa.eu/fr/ai-act/article-50)

Vérifier systématiquement la version du règlement, ses modifications, ses dates d'application et les orientations officielles pertinentes. Ne pas transmettre de documents confidentiels sans autorisation. Faire valider les conclusions déterminantes par un juriste.

Les exemples ci-dessus sont des scénarios d'utilisation, non des résultats de tests exécutés ni des avis juridiques.


## Exemples et scénarios de validation

Le dossier [examples/](./examples/) contient dix cas fictifs avec prompts, résultats attendus et critères de validation. Ces scénarios servent aussi à comparer les réponses de différents agents.

- [01-article-journalistique](./examples/01-article-journalistique.md)
- [02-contribution-humaine](./examples/02-contribution-humaine.md)
- [03-hypertrucage](./examples/03-hypertrucage.md)
- [04-podcast](./examples/04-podcast.md)
- [05-chatbot](./examples/05-chatbot.md)
- [06-recrutement](./examples/06-recrutement.md)
- [07-audit-site](./examples/07-audit-site.md)
- [08-developpement](./examples/08-developpement.md)
- [09-audit-contradictoire](./examples/09-audit-contradictoire.md)
- [10-procedure-editoriale](./examples/10-procedure-editoriale.md)
