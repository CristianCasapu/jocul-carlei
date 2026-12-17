import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/providers.dart';
import '../core/db/baza.dart';
import 'aleator.dart';
import 'calendar.dart';
import 'motor_repo.dart';
import 'set_zilnic.dart';
import 'set_zilnic_model.dart';

/// Ce set se cere: al cui copil și pentru ce zi (`yyyy-mm-dd`).
typedef CheieSet = ({int profil, String zi});

/// Cheia setului de azi. Se calculează la fiecare construire a ecranului, ca să prindă trecerea
/// peste miezul nopții (la revenirea din fundal, `CiclulVietii` invalidează setul).
CheieSet cheiaZilei(int profilId, DateTime acum) => (profil: profilId, zi: cheieZi(acum));

/// Setul zilei pentru un copil: citit din bază sau construit și salvat o dată pe zi.
/// Dacă setul de ieri s-a terminat după miezul nopții fără autoevaluare sau sticker,
/// el vine întâi, ca fetița să-și primească stickerul; apoi se face setul de azi.
final setulZileiProvider = FutureProvider.family<SetZilnic, CheieSet>((ref, k) async {
  final repo = ref.watch(motorRepoProvider);
  final existent = await repo.setul(k.profil, k.zi);
  if (existent != null) return existent;
  final zi = DateTime.parse(k.zi);
  final anterior = await repo.ultimulSetInainte(k.profil, k.zi);
  final ieri = cheieZi(DateTime(zi.year, zi.month, zi.day - 1));
  if (anterior != null &&
      anterior.zi == ieri &&
      anterior.terminat &&
      (anterior.autoevaluare == null || anterior.stickerId == null)) {
    return anterior;
  }
  final profil = await ref.watch(profilRepoProvider).unul(k.profil);
  if (profil == null) throw StateError('Profilul ${k.profil} nu există');
  final calendar = await ref.watch(calendarProvider.future);
  final s = construiesteSet(
    profilId: k.profil,
    zi: zi,
    varsta: varstaCurenta(profil, zi),
    stari: await repo.stari(k.profil),
    tema: temaZilei(calendar, zi),
    // abandonul se uită la sesiunea de dinainte (vineri → luni), nu doar la ziua calendaristică de ieri
    abandonIeri: anterior != null && !anterior.terminat,
  );
  await repo.salveazaSet(s);
  return s;
});
