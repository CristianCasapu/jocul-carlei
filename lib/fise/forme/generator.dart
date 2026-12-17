import '../../motor/aleator.dart';
import '../culori_joc.dart';
import '../fisa.dart';

enum Forma {
  cerc('cercul'),
  patrat('pătratul'),
  triunghi('triunghiul'),
  dreptunghi('dreptunghiul');

  const Forma(this.articulat);
  final String articulat;
}

class ElementForma {
  const ElementForma(this.forma, this.culoare, {this.mare = true});

  final Forma forma;
  final CuloareJoc culoare;
  final bool mare;
}

/// Ce caută copilul; [culoare] și [mare] contează doar când [criterii] le cere.
enum Criteriu { forma, formaCuloare, formaMarime }

/// Fișa 6: „Atinge cercul” → „Atinge triunghiul galben” → „Atinge pătratul mic”.
class FisaForme extends Fisa {
  const FisaForme({
    required super.nivel,
    required super.instructiune,
    required this.tinta,
    required this.criteriu,
    required this.elemente,
    required this.corect,
  }) : super(generator: 'forme');

  final ElementForma tinta;
  final Criteriu criteriu;
  final List<ElementForma> elemente;
  final int corect;

  bool potrivit(ElementForma e) =>
      e.forma == tinta.forma &&
      switch (criteriu) {
        Criteriu.forma => true,
        Criteriu.formaCuloare => e.culoare == tinta.culoare,
        Criteriu.formaMarime => e.mare == tinta.mare,
      };
}

class GeneratorForme extends GeneratorFisa<FisaForme> {
  @override
  String get id => 'forme';

  @override
  final niveluri = const [Nivel(-1.8, 2), Nivel(-1.0, 3), Nivel(-0.2, 4), Nivel(0.6, 4), Nivel(1.2, 4)];

  @override
  FisaForme genereaza(int nivel, Aleator a, ContextFisa c) {
    final culori = a.amesteca(CuloareJoc.values);
    final List<ElementForma> e;
    final ElementForma tinta;
    var criteriu = Criteriu.forma;
    if (nivel <= 2) {
      final forme = switch (nivel) {
        0 => [
          Forma.cerc,
          a.alege([Forma.patrat, Forma.triunghi]),
        ],
        1 => a.amesteca([Forma.cerc, Forma.patrat, Forma.triunghi]),
        _ => a.amesteca(Forma.values),
      };
      e = [for (var i = 0; i < forme.length; i++) ElementForma(forme[i], culori[i])];
      tinta = nivel == 0 ? e[0] : a.alege(e);
    } else {
      final forme = a.amesteca(Forma.values);
      final f = forme[0], alta = forme[1], a3 = forme[2];
      if (nivel == 3) {
        criteriu = Criteriu.formaCuloare;
        tinta = ElementForma(f, culori[0]);
        e = [tinta, ElementForma(f, culori[1]), ElementForma(alta, culori[0]), ElementForma(a3, culori[2])];
      } else {
        criteriu = Criteriu.formaMarime;
        final mare = a.real() < 0.5;
        tinta = ElementForma(f, culori[0], mare: mare);
        e = [
          tinta,
          ElementForma(f, culori[1], mare: !mare),
          ElementForma(alta, culori[2], mare: mare),
          ElementForma(a3, culori[3], mare: !mare),
        ];
      }
    }
    final ordine = a.amesteca(e);
    final text = switch (criteriu) {
      Criteriu.forma => tinta.forma.articulat,
      Criteriu.formaCuloare => '${tinta.forma.articulat} ${tinta.culoare.masculin}',
      Criteriu.formaMarime => '${tinta.forma.articulat} ${tinta.mare ? 'mare' : 'mic'}',
    };
    return FisaForme(
      nivel: nivel,
      instructiune: 'Atinge $text.',
      tinta: tinta,
      criteriu: criteriu,
      elemente: ordine,
      corect: ordine.indexOf(tinta),
    );
  }
}
