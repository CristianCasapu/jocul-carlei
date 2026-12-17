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
    // grupul: din categoria majoritară, fără nimic care să țină și de categoria intrusului;
    // intrusul: din altă categorie, fără să țină și de cea majoritară (răspuns unic, laudă adevărată)
    List<Obiect> grupPosibil(Categorie maj, Categorie ci) => pe[maj]!.where((o) => !apartine(o, ci)).toList();
    List<Obiect> intrusiPosibili(Categorie maj, Categorie ci) => pe[ci]!.where((o) => !apartine(o, maj)).toList();
    List<Categorie> categoriiIntrus(Categorie maj) => pe.keys
        .where(
          (x) =>
              x != maj &&
              categoriiApropiate(x, maj) == subtil &&
              grupPosibil(maj, x).length >= n - 1 &&
              intrusiPosibili(maj, x).isNotEmpty,
        )
        .toList();
    final candidati = pe.keys.where((k) => categoriiIntrus(k).isNotEmpty).toList();
    final tema = candidati.where(c.categoriiTema.contains).toList();
    final maj = a.alege(tema.isNotEmpty && a.real() < 2 / 3 ? tema : candidati);
    final catIntrus = a.alege(categoriiIntrus(maj));
    final grup = a.amesteca(grupPosibil(maj, catIntrus)).take(n - 1).toList();
    final intrus = a.alege(intrusiPosibili(maj, catIntrus));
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
