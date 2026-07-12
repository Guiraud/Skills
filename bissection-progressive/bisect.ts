// bisect.ts
// Génère des points intermédiaires entre deux bornes par bissection récursive.
// Pur, sans dépendance. Axe numérique. Pour les couleurs ou les dates, convertir
// en nombre (épochs, position 0..1), bissecter, puis reconvertir.

export interface BisectOptions {
  // Écart minimal entre deux points voisins. En dessous, on ne subdivise plus.
  minGap: number;
  // Aligne un milieu brut sur la grille de l'axe : entiers, grille de 4 px,
  // pourcentages... Par défaut, arrondi à l'entier.
  snap?: (value: number) => number;
  // Garde-fou sur le nombre de passes.
  maxPasses?: number;
}

export interface BisectResult {
  // Tous les points, triés, sans doublon. C'est la liste à utiliser.
  points: number[];
  // byPass[0] = [début, fin]. byPass[k] = points ajoutés à la passe k,
  // du plus grossier au plus fin.
  byPass: number[][];
  // Chaque passe : tous les points connus, parcourus en sens alterné
  // (boustrophédon). Deux éléments consécutifs forment un segment « de X à Y ».
  serpentine: number[][];
}

export function bisect(start: number, end: number, options: BisectOptions): BisectResult {
  const snap = options.snap ?? Math.round;
  const maxPasses = options.maxPasses ?? 12;
  const minGap = options.minGap;

  const lo = Math.min(start, end);
  const hi = Math.max(start, end);

  let points: number[] = [lo, hi];
  const byPass: number[][] = [[lo, hi]];
  const serpentine: number[][] = [[lo, hi]];

  for (let pass = 1; pass <= maxPasses; pass++) {
    const added: number[] = [];
    for (let i = 0; i < points.length - 1; i++) {
      const a = points[i];
      const b = points[i + 1];
      if (b - a <= minGap) continue;          // trop proche pour couper
      const m = snap((a + b) / 2);
      if (m <= a || m >= b) continue;         // l'alignement a fait disparaître le milieu
      added.push(m);
    }
    if (added.length === 0) break;            // plus rien à couper : arrêt
    points = Array.from(new Set([...points, ...added])).sort((x, y) => x - y);
    byPass.push(added.sort((x, y) => x - y));
    const forward = pass % 2 === 0;           // passe 0 directe, passe 1 inverse, etc.
    serpentine.push(forward ? [...points] : [...points].reverse());
  }

  return { points, byPass, serpentine };
}

// Aplati byPass en un seul ordre du plus grossier au plus fin.
// À utiliser pour livrer des paliers par étapes (breakpoints, keyframes)
// ou pour prioriser des tests : on traite d'abord ce qui découpe le mieux l'espace.
export function coarseToFine(result: BisectResult): number[] {
  const seen = new Set<number>();
  const out: number[] = [];
  for (const group of result.byPass) {
    for (const v of group) {
      if (!seen.has(v)) { seen.add(v); out.push(v); }
    }
  }
  return out;
}

// Transforme une passe en segments « de X à Y » (paires de points consécutifs).
// C'est la forme littérale de la règle d'origine.
export function segments(pass: number[]): Array<[number, number]> {
  const out: Array<[number, number]> = [];
  for (let i = 0; i < pass.length - 1; i++) out.push([pass[i], pass[i + 1]]);
  return out;
}

// Recette : breakpoints responsive entre une largeur min et max, alignés sur 10 px.
// Un minGap large donne peu de breakpoints, un minGap court en donne davantage.
export function responsiveBreakpoints(minPx: number, maxPx: number, minGapPx = 280): number[] {
  return bisect(minPx, maxPx, {
    minGap: minGapPx,
    snap: (v) => Math.round(v / 10) * 10,
  }).points;
}

// Recette : axe géométrique (srcset, échelle modulaire). On bissecte le logarithme,
// ce qui donne des pas multiplicatifs réguliers au lieu de pas additifs.
export function geometricSteps(min: number, max: number, minRatio = 1.4): number[] {
  const r = bisect(Math.log(min), Math.log(max), {
    minGap: Math.log(minRatio),
    snap: (v) => v,
  });
  return r.points.map((v) => Math.round(Math.exp(v)));
}
