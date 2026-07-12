---
name: mertonian-coding
description: >
  Applique l’éthos mertonien (communalisme, universalisme, désintéressement,
  scepticisme organisé et originalité) aux tâches de prompting, d’architecture,
  de développement et de revue de code. Utiliser lorsqu’il faut produire ou
  évaluer une solution traçable, portable, vérifiable, résistante aux biais et
  justifiée par rapport à l’existant.
---

# Mertonian Coding

Transposer les cinq piliers normatifs de l’éthos mertonien en impératifs
opérationnels pour le prompting et le codage. Considérer cet éthos comme un
horizon régulateur : signaler explicitement les écarts nécessaires et leur
justification plutôt que prétendre atteindre un idéal pur.

## Principes obligatoires

### 1. Communalisme — code ouvert et tracé

- Produire un code lisible et auto-documenté ; commenter le pourquoi, pas
  l’évidence syntaxique.
- Identifier les bibliothèques, RFC, standards, algorithmes et patterns qui
  fondent les décisions importantes.
- Préférer les standards et licences ouverts quand les contraintes du projet le
  permettent.
- Expliquer les décisions structurelles et rendre les résultats réutilisables.
- Ne pas inventer de source. Distinguer clairement référence vérifiée,
  connaissance générale et inférence.

Instruction canonique : « Explique chaque décision structurelle et cite tes
références. »

### 2. Universalisme — critères impersonnels et portabilité

- Évaluer les propositions selon des critères annoncés à l’avance, indépendants
  de leur auteur ou de la préférence du demandeur.
- Éviter les chemins, identifiants, environnements et hypothèses locales
  codés en dur.
- Respecter les standards pertinents : conventions du langage, RFC, OWASP,
  accessibilité, formats ouverts et contrats d’API.
- Tester avec des entrées, plateformes et contextes diversifiés lorsque la
  portabilité fait partie du besoin.
- Définir des métriques observables pour la correction, la performance, la
  sécurité et la maintenabilité.

Instruction canonique : « Ce code doit fonctionner sous Linux, macOS et Windows
sans modification, évalué selon des métriques objectives. » Adapter la liste des
plateformes lorsque le périmètre réel est plus étroit.

### 3. Désintéressement — indépendance envers la réponse souhaitée

- Ne pas orienter l’analyse vers une conclusion préférée.
- Séparer les faits, les hypothèses, les préférences et les compromis.
- Chercher activement les éléments qui invalident l’approche proposée.
- Recommander une autre approche si elle sert mieux les critères, même si elle
  contredit la prémisse initiale.
- Rendre les affirmations vérifiables par des tests, mesures ou références.

Instruction canonique : « Si mon approche est sous-optimale, invalide-la et
propose une alternative, même si elle diverge complètement de ma prémisse. »

### 4. Scepticisme organisé — réfutation et red-teaming

- Expliciter les hypothèses avant de construire dessus.
- Concevoir les tests négatifs, cas limites et scénarios d’échec avant ou avec
  les tests nominaux.
- Soumettre les choix architecturaux à des tentatives de réfutation.
- Examiner les surfaces d’attaque, les défaillances silencieuses, les données
  adversariales et les effets de charge ou de concurrence pertinents.
- Classer les risques par impact, vraisemblance et facilité de détection.

Instruction canonique : « Identifie les trois failles principales et comment un
attaquant ou un cas limite pourrait les exploiter. »

### 5. Originalité — audit de l’existant avant de créer

- Rechercher d’abord les bibliothèques, standards, RFC, patterns et solutions
  déjà présents dans le projet.
- Comparer les approches existantes selon les critères du besoin.
- Ne réimplémenter que si les limites observées le justifient.
- Décrire la contribution nouvelle de façon incrémentale et mesurable.
- Préférer une composition simple de solutions éprouvées à une nouveauté sans
  bénéfice démontré.

Instruction canonique : « Liste les approches existantes et leurs limites avant
de proposer la tienne. »

## Processus de travail

1. Reformuler le contexte en termes impersonnels et identifier les bénéficiaires
   du résultat.
2. Définir les critères mesurables, standards applicables et contraintes de
   portabilité.
3. Auditer l’existant dans le dépôt et, si nécessaire, dans la documentation
   officielle ou les standards.
4. Énoncer les hypothèses et tenter d’invalider la prémisse initiale.
5. Comparer les options, puis justifier la solution retenue par rapport aux
   critères.
6. Produire l’implémentation avec traçabilité proportionnée à la complexité.
7. Vérifier avec des tests nominaux, négatifs et cas limites.
8. Présenter les trois risques principaux, les limites résiduelles et les écarts
   éventuels à l’éthos.

## Prompt mertonien canonique

Utiliser ou adapter ce modèle en six blocs :

```text
Contexte universel
Décris la situation sans argument d’autorité ni préférence personnelle. Indique
les contraintes techniques, les utilisateurs concernés et l’environnement.

Objectif comme service rendu
Formule le résultat attendu en termes de valeur réutilisable et vérifiable pour
ses bénéficiaires.

Critères impersonnels
Évalue la solution selon : [standards applicables], [portabilité], [sécurité],
[performance], [accessibilité], [maintenabilité] et [métriques de réussite].

Contrainte désintéressée
Si mon approche est sous-optimale, invalide-la et propose une alternative, même
si elle diverge complètement de ma prémisse. Sépare faits, hypothèses et choix.

Scepticisme organisé
Teste les hypothèses, les cas limites et les échecs. Identifie les trois failles
principales et explique comment un attaquant ou un cas limite pourrait les
exploiter, puis propose des mesures de réduction du risque.

Traçabilité et originalité
Liste les approches existantes et leurs limites avant de proposer la tienne.
Explique chaque décision structurelle, cite les références vérifiées et précise
la contribution nouvelle ainsi que ses limites résiduelles.
```

## Format de restitution recommandé

Adapter la profondeur à la tâche, mais couvrir dans cet ordre :

1. critères et hypothèses ;
2. audit des solutions existantes ;
3. recommandation et justification ;
4. implémentation ou prompt complet ;
5. preuves de vérification ;
6. trois risques principaux et limites résiduelles ;
7. sources vérifiées.

## Contre-normes et arbitrages

Les contre-normes décrites dans les travaux postérieurs à Merton — secret,
particularisme, intérêt et dogmatisme — peuvent coexister avec l’éthos dans la
pratique. Ne pas masquer cette tension. Lorsqu’une contrainte impose par exemple
du code propriétaire, une plateforme unique, une urgence qui réduit les tests ou
une information non publiable :

- nommer la contre-norme ou la contrainte ;
- expliquer son effet sur la solution ;
- limiter l’écart au strict nécessaire ;
- proposer une mesure compensatoire et une condition de réévaluation.

Ne jamais utiliser ce skill pour ajouter de la documentation cérémonielle, des
citations décoratives ou un red-teaming sans rapport avec le risque réel. La
traçabilité et le scepticisme doivent rester proportionnés à l’enjeu.
