import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/providers.dart';
import '../core/atingere/atingere_provider.dart';
import '../core/db/baza.dart';
import 'aleator.dart';
import 'calendar.dart';
import 'motor_repo.dart';
import 'set_zilnic.dart';
import 'set_zilnic_model.dart';

/// Setul zilei pentru un copil: citit din bază sau construit și salvat o dată pe zi.
final setulZileiProvider = FutureProvider.family<SetZilnic, int>((ref, profilId) async {
  final repo = ref.watch(motorRepoProvider);
  final acum = ref.watch(ceasProvider)();
  final zi = DateTime(acum.year, acum.month, acum.day);
  final cheie = cheieZi(zi);
  final existent = await repo.setul(profilId, cheie);
  if (existent != null) return existent;
  final profil = await ref.watch(profilRepoProvider).unul(profilId);
  if (profil == null) throw StateError('Profilul $profilId nu există');
  final calendar = await ref.watch(calendarProvider.future);
  final ieri = await repo.setul(profilId, cheieZi(DateTime(zi.year, zi.month, zi.day - 1)));
  final s = construiesteSet(
    profilId: profilId,
    zi: zi,
    varsta: varstaCurenta(profil, zi),
    stari: await repo.stari(profilId),
    tema: temaZilei(calendar, zi),
    abandonIeri: ieri != null && !ieri.terminat,
  );
  await repo.salveazaSet(s);
  return s;
});
