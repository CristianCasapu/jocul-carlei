import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../core/atingere/atingere_provider.dart';
import '../core/db/baza.dart';
import '../fise/ecran_fisa.dart';
import '../fise/generatoare.dart';
import '../motor/abilitati.dart';
import '../motor/calendar.dart';
import '../motor/evaluare.dart';
import '../motor/motor_provider.dart';
import '../motor/motor_repo.dart';
import '../motor/set_zilnic_model.dart';
import '../ui/elemente.dart';

/// Fișa curentă din setul zilei: o deschide și, la final, notează răspunsul,
/// actualizează nivelul copilului și mută progresul.
class EcranFisaZilei extends ConsumerStatefulWidget {
  const EcranFisaZilei({super.key});

  @override
  ConsumerState<EcranFisaZilei> createState() => _EcranFisaZileiState();
}

class _EcranFisaZileiState extends ConsumerState<EcranFisaZilei> {
  bool _salveaza = false;

  /// Fișa terminată rămâne pe ecran cât pleacă pagina (setul s-a mutat deja la următoarea).
  Widget? _ultim;

  Future<void> _gata(SetZilnic s, ItemSet item, JurnalItem j) async {
    if (_salveaza) return;
    _salveaza = true;
    final p = ref.read(profilActivProvider)!;
    final repo = ref.read(motorRepoProvider);
    final acum = ref.read(ceasProvider)();
    final azi = DateTime(acum.year, acum.month, acum.day);
    final stari = await repo.stari(p.id);
    final inainte = stari[item.abilitate] ?? StareAbilitate.initiala(item.abilitate, varstaCurenta(p, azi));
    final nivel = generatoare[item.generator]!.niveluri[item.nivel];
    await repo.salveazaStare(p.id, evalueaza(inainte, nivel, j, azi));
    await repo.salveazaRaspuns(
      profilId: p.id,
      abilitate: item.abilitate,
      generator: item.generator,
      nivel: item.nivel,
      d: nivel.d,
      scor: scorItem(j),
      ajutoare: j.ajutoare,
      filtrat: eZgomot(j),
      la: acum,
    );
    await repo.avanseaza(p.id, s.zi, s.progres + 1);
    ref.invalidate(setulZileiProvider);
    if (mounted) context.go('/traseu');
  }

  @override
  Widget build(BuildContext context) {
    if (_salveaza && _ultim != null) return _ultim!;
    final p = ref.watch(profilActivProvider);
    final s = p == null ? null : ref.watch(setulZileiProvider(cheiaZilei(p.id, ref.read(ceasProvider)()))).value;
    final cal = ref.watch(calendarProvider).value;
    if (s == null || cal == null) return const EcranCopil(inapoi: '/traseu', child: SizedBox.shrink());
    if (s.terminat) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) context.go('/traseu');
      });
      return const EcranCopil(inapoi: '/traseu', child: SizedBox.shrink());
    }
    final item = s.itemi[s.progres];
    return _ultim = EcranFisa(
      key: ValueKey('fisa-${s.zi}-${s.progres}'),
      item: item,
      index: s.progres,
      total: s.itemi.length,
      categoriiTema: temaZilei(cal, DateTime.parse(s.zi)).categorii,
      laGata: (j) => _gata(s, item, j),
    );
  }
}
