import 'dart:math' as math;

import '../fise/generatoare.dart';
import 'abilitati.dart';
import 'aleator.dart';
import 'calendar.dart';
import 'elo.dart';
import 'set_zilnic_model.dart';

/// Câte fișe pe zi, pe vârstă.
(int, int) marimeSet(int varsta) => switch (varsta) {
  <= 3 => (4, 5),
  4 => (5, 6),
  5 => (6, 8),
  _ => (8, 10),
};

const _pUsor = 0.93;

/// Pragul de deblocare: θ-ul cerinței trece de nivelul 3 al generatorului ei.
bool deblocata(Abilitate a, int varsta, StareAbilitate Function(String) stare) =>
    varsta >= 5 || a.cere.every((c) => stare(c).theta >= generatoare[abilitate(c).generator]!.niveluri[3].d);

/// Nivelul cu probabilitatea de reușită cea mai apropiată de [pt]; la întâmplare între primii trei.
int alegeNivel(String generator, double theta, double pt, Aleator a) {
  final niv = generatoare[generator]!.niveluri;
  final dist = [for (final n in niv) (probabilitate(theta, n.d, n.k) - pt).abs()];
  final best = dist.reduce(math.min);
  // varietate doar între nivelurile aproape la fel de potrivite ca cel mai bun
  final candidati = [
    for (var i = 0; i < niv.length; i++)
      if (dist[i] <= best + toleranta) i,
  ];
  return a.alege(candidati);
}

/// Cât de departe (în probabilitate de reușită) poate fi un nivel de cel mai potrivit ca să mai fie ales.
const toleranta = 0.06;

/// Setul zilei (spec §7.1): încălzire, recapitulări Leitner, frontieră, final ușor.
/// Determinist pentru același copil și aceeași zi.
SetZilnic construiesteSet({
  required int profilId,
  required DateTime zi,
  required int varsta,
  required Map<String, StareAbilitate> stari,
  required Tema tema,
  bool abandonIeri = false,
}) {
  final a = Aleator(samantaZi(profilId, zi));
  StareAbilitate stare(String id) => stari[id] ?? StareAbilitate.initiala(id, varsta);
  final azi = DateTime(zi.year, zi.month, zi.day);
  final (lo, hi) = marimeSet(varsta);
  final n = a.intre(lo, hi);
  final deblocate = a.amesteca(abilitati.where((x) => deblocata(x, varsta, stare)));

  double pTinta() {
    final p = a.normal(0.80, 0.07).clamp(0.65, 0.95) + (abandonIeri ? 0.07 : 0);
    return math.min(p, 0.97);
  }

  ItemSet item(Abilitate ab, double pt) => ItemSet(
    abilitate: ab.id,
    generator: ab.generator,
    nivel: alegeNivel(ab.generator, stare(ab.id).theta, pt, a),
    samanta: a.intreg(0x7FFFFFFF),
  );

  // încălzirea: abilitatea cea mai sigură; finalul: labirint sau culori, ușor
  final ultima = abilitate(a.real() < 0.5 ? 'grafisme.labirint' : 'logica.culori');
  final prima = deblocate.where((x) => x != ultima).reduce((p, q) => stare(q.id).theta > stare(p.id).theta ? q : p);

  final scadente = deblocate
      .where((x) => x != prima && stare(x.id).scadenta != null && !stare(x.id).scadenta!.isAfter(azi))
      .toList();
  final m = n - 2;
  var deRecapitulat = scadente.isEmpty ? 0 : math.max(1, (0.25 * m).round());

  final ales = <Abilitate>[prima];
  final folosite = <String, int>{prima.id: 1};
  bool permis(Abilitate x, int poz) {
    final d = x.domeniu;
    if (ales.length >= 2 && ales[ales.length - 1].domeniu == d && ales[ales.length - 2].domeniu == d) return false;
    // ultimul din mijloc nu are voie să facă trei la rând cu finalul
    if (poz == m && ales.last.domeniu == d && ultima.domeniu == d) return false;
    return true;
  }

  for (var poz = 1; poz <= m; poz++) {
    final recap = scadente.where((x) => permis(x, poz) && !folosite.containsKey(x.id)).toList();
    final Abilitate x;
    if (deRecapitulat > 0 && recap.isNotEmpty) {
      x = recap.first;
      deRecapitulat--;
    } else {
      final cand = deblocate.where((y) => permis(y, poz)).toList();
      final minim = cand.map((y) => (folosite[y.id] ?? 0) + (y == ales.last ? 10 : 0)).reduce(math.min);
      x = a.alege(cand.where((y) => (folosite[y.id] ?? 0) + (y == ales.last ? 10 : 0) == minim).toList());
    }
    ales.add(x);
    folosite[x.id] = (folosite[x.id] ?? 0) + 1;
  }

  return SetZilnic(
    profilId: profilId,
    zi: cheieZi(zi),
    temaId: tema.id,
    itemi: [item(prima, _pUsor), for (final x in ales.skip(1)) item(x, pTinta()), item(ultima, _pUsor)],
  );
}
