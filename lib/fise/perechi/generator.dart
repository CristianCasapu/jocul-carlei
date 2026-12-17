import '../../continut/obiecte.dart';
import '../../motor/aleator.dart';
import '../fisa.dart';

/// Fișa 12: „Unește perechile” / „Unește cu umbra”.
class FisaPerechi extends Fisa {
  const FisaPerechi({
    required super.nivel,
    required super.instructiune,
    required this.obiecte,
    required this.umbre,
    required this.ordineDreapta,
  }) : super(generator: 'perechi');

  /// Coloana din stânga, de sus în jos.
  final List<Obiect> obiecte;

  /// Coloana din dreapta arată umbre (siluete) în loc de desene.
  final bool umbre;

  /// Coloana din dreapta: ordineDreapta[r] = indicele din stânga al obiectului de pe rândul r.
  final List<int> ordineDreapta;
}

class GeneratorPerechi extends GeneratorFisa<FisaPerechi> {
  static const _n = [2, 3, 3, 4, 6];

  @override
  String get id => 'perechi';

  @override
  final niveluri = const [Nivel(-1.6, 2), Nivel(-0.9, 3), Nivel(-0.2, 3), Nivel(0.5, 4), Nivel(1.2, 6)];

  @override
  FisaPerechi genereaza(int nivel, Aleator a, ContextFisa c) {
    final n = _n[nivel];
    final obiecte = <Obiect>[];
    while (obiecte.length < n) {
      obiecte.add(alegeObiect(a, c, numarabil: false, exclus: obiecte));
    }
    final identic = List.generate(n, (i) => i);
    var ordine = a.amesteca(identic);
    while (_egal(ordine, identic)) {
      ordine = a.amesteca(identic);
    }
    final umbre = nivel >= 2;
    return FisaPerechi(
      nivel: nivel,
      instructiune: umbre ? 'Unește fiecare desen cu umbra lui.' : 'Unește fiecare desen cu perechea lui.',
      obiecte: obiecte,
      umbre: umbre,
      ordineDreapta: ordine,
    );
  }
}

bool _egal(List<int> a, List<int> b) {
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
