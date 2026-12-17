/// Recapitularea Leitner: cutiile 1–5 revin după 1, 2, 4, 7, 14 zile.
const zileCutie = [1, 2, 4, 7, 14];

int urmatoareaCutie(int cutie, {required bool reusit}) => reusit ? (cutie + 1).clamp(1, 5) : 1;

/// Ziua (la miezul nopții) în care abilitatea din [cutie] revine la recapitulare.
DateTime scadenta(DateTime ultima, int cutie) =>
    DateTime(ultima.year, ultima.month, ultima.day + zileCutie[cutie.clamp(1, 5) - 1]);
