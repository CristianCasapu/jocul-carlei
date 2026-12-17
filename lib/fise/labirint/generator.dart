import '../../continut/obiecte.dart';
import '../../motor/aleator.dart';
import '../fisa.dart';

class Celula {
  const Celula(this.x, this.y);

  final int x;
  final int y;

  bool vecinCu(Celula o) => (x - o.x).abs() + (y - o.y).abs() == 1;

  @override
  bool operator ==(Object other) => other is Celula && other.x == x && other.y == y;

  @override
  int get hashCode => Object.hash(x, y);

  @override
  String toString() => '($x,$y)';
}

/// Peretele dintre două celule învecinate (neordonat).
class Perete {
  factory Perete(Celula a, Celula b) => (a.y < b.y || (a.y == b.y && a.x < b.x)) ? Perete._(a, b) : Perete._(b, a);
  const Perete._(this.a, this.b);

  final Celula a;
  final Celula b;

  @override
  bool operator ==(Object other) => other is Perete && other.a == a && other.b == b;

  @override
  int get hashCode => Object.hash(a, b);
}

/// Fișa 14: „Ajută iepurele să ajungă la morcov.”
class FisaLabirint extends Fisa {
  const FisaLabirint({
    required super.nivel,
    required super.instructiune,
    required this.lat,
    required this.inalt,
    required this.pereti,
    required this.drum,
    required this.cine,
    required this.unde,
  }) : super(generator: 'labirint');

  final int lat;
  final int inalt;

  /// Pereții interiori închiși; marginea e mereu închisă.
  final Set<Perete> pereti;

  /// Drumul bun, de la start la țintă (pentru indiciu).
  final List<Celula> drum;
  final Obiect cine;
  final Obiect unde;

  Celula get start => const Celula(0, 0);
  Celula get tinta => Celula(lat - 1, inalt - 1);

  bool inauntru(Celula c) => c.x >= 0 && c.y >= 0 && c.x < lat && c.y < inalt;

  Iterable<Celula> vecini(Celula c) =>
      [Celula(c.x + 1, c.y), Celula(c.x - 1, c.y), Celula(c.x, c.y + 1), Celula(c.x, c.y - 1)].where(inauntru);

  bool deschis(Celula a, Celula b) => inauntru(a) && inauntru(b) && a.vecinCu(b) && !pereti.contains(Perete(a, b));
}

/// Cine pleacă și unde ajunge; id-uri din catalog.
const _drumuri = [('iepure', 'morcov'), ('catel', 'minge'), ('urs', 'mar'), ('arici', 'frunza'), ('vaca', 'floare')];

class GeneratorLabirint extends GeneratorFisa<FisaLabirint> {
  static const _dim = [(3, 3), (4, 3), (4, 4), (5, 4), (6, 5), (8, 6)];

  @override
  String get id => 'labirint';

  @override
  final niveluri = const [Nivel(-1.8, 1), Nivel(-1.0, 1), Nivel(-0.3, 1), Nivel(0.3, 1), Nivel(0.9, 1), Nivel(1.6, 1)];

  @override
  FisaLabirint genereaza(int nivel, Aleator a, ContextFisa c) {
    final (lat, inalt) = _dim[nivel];
    final deschise = nivel <= 1 ? _coridor(lat, inalt, a) : _backtracker(lat, inalt, a);
    final pereti = <Perete>{};
    for (var x = 0; x < lat; x++) {
      for (var y = 0; y < inalt; y++) {
        final p = Celula(x, y);
        for (final q in [Celula(x + 1, y), Celula(x, y + 1)]) {
          if (q.x < lat && q.y < inalt && !deschise.contains(Perete(p, q))) pereti.add(Perete(p, q));
        }
      }
    }
    final (idCine, idUnde) = a.alege(_drumuri);
    Obiect gaseste(String id) => c.obiecte.firstWhere((o) => o.id == id);
    final cine = gaseste(idCine), unde = gaseste(idUnde);
    final f = FisaLabirint(
      nivel: nivel,
      instructiune: 'Ajută ${cine.articulat} să ajungă la ${unde.singular}. Trage cu degetul pe drum.',
      lat: lat,
      inalt: inalt,
      pereti: pereti,
      drum: const [],
      cine: cine,
      unde: unde,
    );
    return FisaLabirint(
      nivel: nivel,
      instructiune: f.instructiune,
      lat: lat,
      inalt: inalt,
      pereti: pereti,
      drum: _drum(f),
      cine: cine,
      unde: unde,
    );
  }

  /// Un șarpe prin toate celulele, de la (0,0) la colțul opus: pe rânduri când
  /// numărul de rânduri e impar, pe coloane când numărul de coloane e impar.
  Set<Perete> _coridor(int lat, int inalt, Aleator a) {
    final pr = inalt.isOdd, pc = lat.isOdd;
    final peRanduri = pr && pc ? a.real() < 0.5 : pr;
    final ordine = <Celula>[];
    if (peRanduri) {
      for (var y = 0; y < inalt; y++) {
        for (var i = 0; i < lat; i++) {
          ordine.add(Celula(y.isEven ? i : lat - 1 - i, y));
        }
      }
    } else {
      for (var x = 0; x < lat; x++) {
        for (var i = 0; i < inalt; i++) {
          ordine.add(Celula(x, x.isEven ? i : inalt - 1 - i));
        }
      }
    }
    return {for (var i = 1; i < ordine.length; i++) Perete(ordine[i - 1], ordine[i])};
  }

  /// Labirint perfect (recursive backtracker, iterativ).
  Set<Perete> _backtracker(int lat, int inalt, Aleator a) {
    final vizitat = <Celula>{const Celula(0, 0)};
    final stiva = [const Celula(0, 0)];
    final deschise = <Perete>{};
    while (stiva.isNotEmpty) {
      final c = stiva.last;
      final noi = [
        Celula(c.x + 1, c.y),
        Celula(c.x - 1, c.y),
        Celula(c.x, c.y + 1),
        Celula(c.x, c.y - 1),
      ].where((v) => v.x >= 0 && v.y >= 0 && v.x < lat && v.y < inalt && !vizitat.contains(v)).toList();
      if (noi.isEmpty) {
        stiva.removeLast();
        continue;
      }
      final v = a.alege(noi);
      deschise.add(Perete(c, v));
      vizitat.add(v);
      stiva.add(v);
    }
    return deschise;
  }

  List<Celula> _drum(FisaLabirint f) {
    final parinte = <Celula, Celula>{};
    final coada = [f.start];
    final vazut = {f.start};
    for (var i = 0; i < coada.length; i++) {
      final x = coada[i];
      if (x == f.tinta) break;
      for (final y in f.vecini(x)) {
        if (f.deschis(x, y) && vazut.add(y)) {
          parinte[y] = x;
          coada.add(y);
        }
      }
    }
    final d = [f.tinta];
    while (d.last != f.start) {
      d.add(parinte[d.last]!);
    }
    return d.reversed.toList();
  }
}
