import '../../continut/obiecte.dart';
import '../../motor/aleator.dart';
import '../fisa.dart';

/// Perechile de categorii ușor de încurcat (criteriul „subtil”).
const _apropiate = {
  {Categorie.fructe, Categorie.legume},
  {Categorie.animaleDomestice, Categorie.animaleSalbatice},
  {Categorie.natura, Categorie.iarna},
};

bool categoriiApropiate(Categorie a, Categorie b) => _apropiate.any((p) => p.contains(a) && p.contains(b) && a != b);

/// Fișa 10: „Caută intrusul”.
class FisaIntrus extends Fisa {
  const FisaIntrus({
    required super.nivel,
    required super.instructiune,
    required this.elemente,
    required this.intrus,
    required this.motiv,
  }) : super(generator: 'intrus');

  final List<Obiect> elemente;
  final int intrus;

  /// Lauda după răspuns: „Vaporul nu e un fruct.”
  final String motiv;
}

class GeneratorIntrus extends GeneratorFisa<FisaIntrus> {
  @override
  String get id => 'intrus';

  @override
  final niveluri = const [Nivel(-1.5, 3), Nivel(-0.8, 4), Nivel(0.2, 4), Nivel(0.9, 5)];

  @override
  FisaIntrus genereaza(int nivel, Aleator a, ContextFisa c) {
    final n = niveluri[nivel].k;
    final pe = <Categorie, List<Obiect>>{};
    for (final o in c.obiecte) {
      (pe[o.categorie] ??= []).add(o);
    }
    final subtil = nivel >= 2;
    // categoriile majoritare posibile: destule obiecte și, la nivel subtil, o categorie apropiată
    final candidati = pe.keys.where((k) {
      if (pe[k]!.length < n - 1) return false;
      final intrusi = pe.keys.where((x) => x != k && categoriiApropiate(x, k) == subtil);
      return intrusi.isNotEmpty;
    }).toList();
    final tema = candidati.where(c.categoriiTema.contains).toList();
    final maj = a.alege(tema.isNotEmpty && a.real() < 2 / 3 ? tema : candidati);
    final catIntrus = a.alege(pe.keys.where((x) => x != maj && categoriiApropiate(x, maj) == subtil).toList());
    final grup = a.amesteca(pe[maj]!).take(n - 1).toList();
    final intrus = a.alege(pe[catIntrus]!);
    final e = a.amesteca([...grup, intrus]);
    final art = intrus.articulat;
    return FisaIntrus(
      nivel: nivel,
      instructiune: 'Care nu se potrivește cu celelalte?',
      elemente: e,
      intrus: e.indexOf(intrus),
      motiv: '${art[0].toUpperCase()}${art.substring(1)} nu e ${maj.unul}.',
    );
  }
}
