---
name: bissection-progressive
description: >
  Génère des points intermédiaires entre deux bornes par bissection récursive (milieu,
  puis quarts, puis huitièmes), passe après passe, jusqu'à un pas minimal. Utiliser dès
  qu'il faut répartir des valeurs sur un axe ordonné en développement web : breakpoints
  responsive entre une largeur min et max, arrêts de dégradé ou paliers de teinte, largeurs
  du srcset, échelle d'espacement ou de typographie fluide, pourcentages de déploiement
  progressif (canari), bornes de tests sur une plage numérique. Utiliser aussi pour isoler
  une régression en divisant par deux l'espace de recherche (commit, feature flag, migration,
  jeu de données), à la manière de git bisect. Déclencher même sans le mot « bissection », dès
  que l'utilisateur demande des paliers, des breakpoints, des stops, des keyframes
  intermédiaires, une échelle équilibrée, ou de localiser ce qui casse une page.
---

# Bissection progressive

Fabrique des points répartis entre deux bornes en coupant l'intervalle en deux, puis chaque
moitié, et ainsi de suite. Sert à produire des paliers équilibrés sur un axe ordonné, et à
localiser un élément fautif par recherche dichotomique.

## Principe

Un axe ordonné a deux bornes, un début et une fin. On insère le milieu, ce qui donne deux
moitiés. On insère le milieu de chaque moitié, ce qui donne quatre quarts. On continue jusqu'à
ce que l'écart entre deux points voisins descende sous un pas minimal, choisi selon l'usage.
Le pas minimal joue le rôle de la résolution : il fixe le grain le plus fin utile.

## Algorithme

À chaque passe, parcourir les paires de points voisins. Pour chaque paire, insérer le milieu,
aligné sur la grille de l'axe (entiers, grille de 4 px, pourcentages, indices). Ignorer une
paire dont l'écart est déjà sous le pas minimal, ou dont l'alignement ramène le milieu sur une
borne. Quand une passe n'ajoute plus aucun point, arrêter. C'est le moment où l'on ne descend
plus.

## Implémentation

Le fichier `bisect.ts` (TypeScript, sans dépendance) fournit la fonction de référence.

```ts
import { bisect, coarseToFine, segments } from "./bisect";

const r = bisect(360, 1440, { minGap: 280, snap: (v) => Math.round(v / 10) * 10 });
r.points;            // [360, 630, 900, 1170, 1440]  -> la liste à utiliser
coarseToFine(r);     // [360, 1440, 900, 630, 1170]  -> ordre du plus grossier au plus fin
```

Trois sorties :

- `points` : tous les points triés, sans doublon. La liste à employer.
- `byPass` : les points groupés par passe, du plus grossier au plus fin. À livrer par étapes.
- `serpentine` : chaque passe, tous les points en sens alterné. Deux points voisins forment un
  segment « de X à Y ».

## Quand l'utiliser

| Cas d'usage | Axe (de → à) | Alignement | Pas minimal | Résultat |
|---|---|---|---|---|
| Breakpoints responsive | largeur min → max | grille 10 px | écart ~280 px | échelle équilibrée de breakpoints |
| Palette, teintes | couleur A → B, t de 0 à 1 | pas de t | écart ~0,25 | swatches perçus réguliers |
| srcset, échelle modulaire | min → max sur le log | sur le log | ratio ~1,4 | largeurs à pas multiplicatif |
| Keyframes d'animation | état initial → final, t | pas de t | selon le besoin | états intermédiaires à raffiner |
| Espacement fluide | petit → grand | grille 4 px | écart ~8 px | échelle d'espacement |
| Déploiement canari | 0 → 100 % | entier | selon le risque | paliers de montée en charge |
| Bornes de test | min → max | grille de l'entrée | plus petit pas utile | extrêmes plus milieux comme cas |
| Isolation de régression | premier → dernier élément | indice entier | 1 | fautif trouvé en log2(N) essais |

## Recettes

### Breakpoints responsive

```ts
import { responsiveBreakpoints } from "./bisect";
responsiveBreakpoints(360, 1440);        // [360, 630, 900, 1170, 1440]
responsiveBreakpoints(360, 1440, 180);   // plus de breakpoints, écart min plus court
```

Un écart minimal large donne peu de breakpoints, un écart court en donne davantage. Réglez ce
seul nombre pour obtenir la densité voulue.

### Paliers de teinte, palette perçue régulière

Travaillez sur la position `t` entre deux couleurs, puis projetez chaque `t` avec `color-mix`
dans un espace perceptuel comme OKLCH.

```ts
const stops = bisect(0, 1, { minGap: 0.3, snap: (v) => v }).points; // [0, .25, .5, .75, 1]
const css = stops.map(
  (t) => `color-mix(in oklch, var(--from), var(--to) ${Math.round(t * 100)}%)`,
);
```

Utile pour une rampe de teintes, une échelle de data-visualisation, ou des nuances de marque
vers le blanc ou le noir.

### srcset et échelles modulaires

Un srcset veut des pas multiplicatifs, pas additifs. Bissectez le logarithme, ce qui donne un
ratio constant entre largeurs.

```ts
import { geometricSteps } from "./bisect";
geometricSteps(320, 1920, 1.5); // [320, 400, 501, 627, 784, 981, 1227, 1535, 1920]
```

Même logique pour une échelle typographique : bornes min et max, ratio minimal entre tailles.

### Bornes de test pour une entrée numérique

```ts
const cases = bisect(0, 1000, { minGap: 125, snap: Math.round }).points;
// [0, 125, 250, 375, 500, 625, 750, 875, 1000]  -> extrêmes plus milieux
```

Couvre les bords et le centre d'une plage ordonnée, ce qui attrape les erreurs de seuil mieux
qu'un tirage aléatoire.

### Isolation de régression, façon git bisect

Pour trouver lequel d'une suite ordonnée casse une page (commits, migrations, drapeaux activés
en séquence, lignes d'un jeu de données), testez le milieu, puis recommencez sur la moitié
fautive. Coût : log2(N) essais au lieu de N.

```ts
// items[i] = état du système à l'étape i. test(i) renvoie true si la page est saine à l'étape i.
function findBreak(test: (i: number) => boolean, lastIndex: number): number {
  let good = 0, bad = lastIndex;        // good est sain, bad est cassé
  while (bad - good > 1) {
    const mid = (good + bad) >> 1;       // le milieu, comme dans la règle
    if (test(mid)) good = mid; else bad = mid;
  }
  return bad;                            // premier indice cassé
}
```

## Ordre de parcours et boustrophédon

Deux ordres distincts sortent de la même structure.

L'ordre grossier vers fin (`coarseToFine`) sert à livrer par étapes : poser d'abord le milieu,
puis les quarts, puis les huitièmes. Employez-le pour déployer des breakpoints un à un,
ajouter des keyframes là où le mouvement le réclame, ou prioriser des tests sur les points qui
découpent le mieux l'espace.

L'ordre boustrophédon (`serpentine`) parcourt tous les points en sens alterné à chaque passe.
Il sert dans deux cas web précis. Premier cas, les dispositions en serpentin : une grille
remplie de gauche à droite puis de droite à gauche, ou un balayage 2D qui réduit le trajet du
curseur. Second cas, un chemin continu qui visite tous les états avec un minimum de retours
arrière : chaque paire voisine est une transition « de X à Y », utile pour animer un parcours
d'états ou ordonner des tests par adjacence afin de limiter la préparation entre deux.

Hors de ces cas, la bissection seule suffit. Le sens alterné est un raffinement, pas le cœur.

## Arrêt et cas limites

- Choisissez le pas minimal d'abord. Il fixe la finesse et le moment de l'arrêt.
- Alignez toujours le milieu sur la grille réelle de l'axe. Un milieu non aligné produit des
  valeurs inutilisables (94,5 px, 49,5 %).
- L'alignement absorbe les fins de course : quand le milieu aligné retombe sur une borne, la
  paire est traitée comme indivisible. La fonction gère ce cas.
- Axe non numérique : convertissez en nombre, bissectez, reconvertissez. Couleurs via une
  position de 0 à 1, dates via l'époch en millisecondes.
- Axe multiplicatif : bissectez le logarithme (voir `geometricSteps`).

## Exemple vérifié

Entrée : `bisect(360, 1440, { minGap: 280, snap: arrondi à 10 px })`.

- Passe 1 : `[360, 1440]`.
- Passe 2 : milieu 900, soit `[360, 900, 1440]`.
- Passe 3 : milieux 630 et 1170, soit `[360, 630, 900, 1170, 1440]`.
- Passe 4 : les écarts valent 270 px, sous le seuil de 280. Arrêt.

Résultat : `360, 630, 900, 1170, 1440`. Ordre de livraison : `360, 1440, 900, 630, 1170`.
