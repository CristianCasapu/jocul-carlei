final _re = RegExp(r'^v?(\d+)\.(\d+)\.(\d+)(?:-([0-9A-Za-z.-]+))?$');

/// Compară două versiuni `MAJOR.MINOR.PATCH[-sufix]` (prefixul `v` e acceptat).
/// `null` dacă una nu are forma asta. O versiune cu sufix e mai mică decât
/// aceeași fără sufix.
int? comparaSemver(String a, String b) {
  final x = _re.firstMatch(a.trim()), y = _re.firstMatch(b.trim());
  if (x == null || y == null) return null;
  for (var i = 1; i <= 3; i++) {
    final c = int.parse(x[i]!).compareTo(int.parse(y[i]!));
    if (c != 0) return c;
  }
  final sx = x[4], sy = y[4];
  if (sx == sy) return 0;
  if (sx == null) return 1;
  if (sy == null) return -1;
  return sx.compareTo(sy);
}
