import '../motor/aleator.dart';

enum PasSprijin { incearca, evidentiaza, ascunde, pulseaza }

/// Scara de sprijin (spec §7.2): după fiecare greșeală, puțin mai mult ajutor.
/// 1: „Mai încearcă!”; 2: răspunsul corect e conturat; 3: jumătate din
/// variantele greșite dispar; 4+: răspunsul corect pulsează.
class ScaraSprijin {
  ScaraSprijin(this.variante, this.corect);

  final int variante;
  final int corect;
  int greseli = 0;
  bool rezolvat = false;
  final ascunse = <int>{};
  int? evidentiat;
  bool pulseaza = false;

  /// Treptele de ajutor folosite (0–3), pentru scor.
  int get ajutoare => (greseli - 1).clamp(0, 3);

  bool vizibila(int i) => !ascunse.contains(i);

  PasSprijin greseste(Aleator a) {
    greseli++;
    switch (greseli) {
      case 1:
        return PasSprijin.incearca;
      case 2:
        evidentiat = corect;
        return PasSprijin.evidentiaza;
      case 3:
        final gresite = a.amesteca([
          for (var i = 0; i < variante; i++)
            if (i != corect) i,
        ]);
        final cate = gresite.length <= 1 ? gresite.length : gresite.length ~/ 2;
        ascunse.addAll(gresite.take(cate));
        return PasSprijin.ascunde;
      default:
        pulseaza = true;
        return PasSprijin.pulseaza;
    }
  }

  /// Înregistrează alegerea; întoarce dacă e corectă.
  bool alege(int i, {Aleator? a}) {
    if (rezolvat) return false;
    if (i == corect) {
      rezolvat = true;
      return true;
    }
    greseste(a ?? Aleator(greseli));
    return false;
  }
}
