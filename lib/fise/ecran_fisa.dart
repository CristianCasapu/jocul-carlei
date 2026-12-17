import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../continut/obiecte.dart';
import '../core/atingere/atingere_provider.dart';
import '../core/atingere/buton_mare.dart';
import '../core/tema/tokeni.dart';
import '../core/text/gramatica.dart';
import '../core/voce/voce_provider.dart';
import '../motor/abilitati.dart';
import '../motor/aleator.dart';
import '../motor/evaluare.dart';
import '../motor/set_zilnic_model.dart';
import '../ui/elemente.dart';
import 'compara/ecran.dart';
import 'compara/generator.dart';
import 'culori/ecran.dart';
import 'culori/generator.dart';
import 'fisa.dart';
import 'forme/ecran.dart';
import 'forme/generator.dart';
import 'generatoare.dart';
import 'intrus/ecran.dart';
import 'intrus/generator.dart';
import 'labirint/ecran.dart';
import 'labirint/generator.dart';
import 'numara/ecran.dart';
import 'numara/generator.dart';
import 'perechi/ecran.dart';
import 'perechi/generator.dart';
import 'scara_sprijin.dart';
import 'ui_fisa.dart';

/// Carcasa unei fișe: sus Acasă, mini-traseul și Repetă; bula cu instrucțiunea;
/// zona de joc; la reușită lauda și „Mai departe”.
class EcranFisa extends ConsumerStatefulWidget {
  const EcranFisa({
    super.key,
    required this.item,
    required this.index,
    required this.total,
    required this.laGata,
    this.categoriiTema = const [],
    this.inapoi = '/traseu',
  });

  final ItemSet item;

  /// A câta fișă din set (de la 0) și câte sunt.
  final int index;
  final int total;
  final ValueChanged<JurnalItem> laGata;
  final List<Categorie> categoriiTema;
  final String inapoi;

  @override
  ConsumerState<EcranFisa> createState() => _EcranFisaState();
}

class _EcranFisaState extends ConsumerState<EcranFisa> {
  Fisa? _fisa;
  ScaraSprijin? _scara;
  int _corect = 0;
  int _greseliMiscare = 0;
  bool _rezolvat = false;
  late DateTime _start;
  DateTime? _instructiuneGata;
  final _atingeri = <Atingere>[];

  DateTime _acum() => ref.read(ceasProvider)();

  void _spune(String text) => ref.read(voceProvider).spune(text);

  void _pregateste(List<Obiect> obiecte) {
    final p = ref.read(profilActivProvider);
    final f = generatoare[widget.item.generator]!.genereaza(
      widget.item.nivel,
      Aleator(widget.item.samanta),
      ContextFisa(
        obiecte: obiecte,
        categoriiTema: widget.categoriiTema,
        gen: Gen.dinText(p?.gen ?? 'fata'),
        numeCopil: p?.nume ?? '',
      ),
    );
    final variante = switch (f) {
      FisaNumara f => (f.variante.length, f.variante.indexOf(f.n)),
      FisaCompara f => (f.grupuri.length, f.corect),
      FisaForme f => (f.elemente.length, f.corect),
      FisaCulori f => (f.buline.length, f.corect),
      FisaIntrus f => (f.elemente.length, f.intrus),
      _ => null,
    };
    _fisa = f;
    if (variante != null) {
      _scara = ScaraSprijin(variante.$1, variante.$2);
      _corect = variante.$2;
    }
    _start = _acum();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      ref.read(atingereProvider.notifier).dezarmeaza();
      await ref.read(voceProvider).spune(f.instructiune);
      if (mounted) _instructiuneGata ??= _acum();
    });
  }

  void _alege(int i) {
    final s = _scara;
    if (s == null || _rezolvat) return;
    ref.read(atingereProvider.notifier).apasaImediat(() {});
    final bine = i == _corect;
    _atingeri.add(Atingere(_acum(), i, bine));
    if (s.alege(i, a: Aleator(widget.item.samanta + s.greseli))) {
      _reusita();
      return;
    }
    setState(() {});
    _spune(switch (s.greseli) {
      1 => 'Mai încearcă!',
      2 => 'Uite, te ajut puțin. Mai încearcă!',
      3 => 'Am luat câteva deoparte. Mai încearcă!',
      _ => 'Atinge aici!',
    });
  }

  void _mutare(bool bine) {
    if (_rezolvat || bine) return;
    _atingeri.add(Atingere(_acum(), null, false));
    setState(() => _greseliMiscare++);
    _spune(_fisa is FisaLabirint ? 'Pe aici nu se poate. Caută alt drum!' : 'Mai încearcă!');
  }

  void _reusita() {
    final p = ref.read(profilActivProvider);
    final gen = Gen.dinText(p?.gen ?? 'fata');
    final motiv = _fisa is FisaIntrus ? '${(_fisa! as FisaIntrus).motiv} ' : '';
    final nume = (p?.nume ?? '').isEmpty ? 'Bravo!' : 'Bravo, ${p!.nume}!';
    setState(() => _rezolvat = true);
    _spune('$nume $motiv${laudaAleatoare(gen, Random(widget.item.samanta))}');
  }

  void _maiDeparte() {
    final s = _scara;
    widget.laGata(
      JurnalItem(
        instructiuneTerminata: _instructiuneGata ?? _start,
        atingeri: List.unmodifiable(_atingeri),
        ajutoare: s?.ajutoare ?? (_greseliMiscare - 1).clamp(0, 3),
        variante: s?.variante ?? 1,
      ),
    );
  }

  StareVariante get _stare {
    final s = _scara;
    if (s == null) return StareVariante(ajutor: _greseliMiscare >= 2, corectAles: _rezolvat ? 0 : null);
    return StareVariante(
      ascunse: s.ascunse,
      evidentiat: s.evidentiat,
      pulseaza: s.pulseaza,
      corectAles: _rezolvat ? _corect : null,
    );
  }

  Widget _joc(Fisa f) => switch (f) {
    FisaNumara f => JocNumara(fisa: f, stare: _stare, alege: _alege, spune: _spune),
    FisaCompara f => JocCompara(fisa: f, stare: _stare, alege: _alege),
    FisaForme f => JocForme(fisa: f, stare: _stare, alege: _alege),
    FisaCulori f => JocCulori(fisa: f, stare: _stare, alege: _alege),
    FisaIntrus f => JocIntrus(fisa: f, stare: _stare, alege: _alege),
    FisaPerechi f => JocPerechi(fisa: f, stare: _stare, mutare: _mutare, gata: _reusita),
    FisaLabirint f => JocLabirint(fisa: f, stare: _stare, mutare: _mutare, gata: _reusita),
    _ => const SizedBox.shrink(),
  };

  @override
  Widget build(BuildContext context) {
    final obiecte = ref.watch(obiecteProvider).value;
    if (_fisa == null && obiecte != null) _pregateste(obiecte);
    final f = _fisa;
    return EcranCopil(
      inapoi: widget.inapoi,
      child: f == null
          ? const SizedBox.shrink()
          : Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(margine),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const ButonColt.acasa(),
                          Expanded(
                            child: Center(
                              child: MiniTraseu(
                                index: widget.index,
                                total: widget.total,
                                domeniu: abilitate(widget.item.abilitate).domeniu,
                              ),
                            ),
                          ),
                          ButonRepeta(text: f.instructiune),
                        ],
                      ),
                      const SizedBox(height: Tokeni.space3),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 980),
                        child: Bula(titlu: f.instructiune, coada: false),
                      ),
                      const SizedBox(height: Tokeni.space4),
                      Expanded(
                        child: FittedBox(fit: BoxFit.scaleDown, child: _joc(f)),
                      ),
                    ],
                  ),
                ),
                if (_rezolvat)
                  Positioned(
                    right: margine,
                    bottom: margine,
                    child: ButonMare(
                      id: 'mai-departe',
                      eticheta: 'Mai departe',
                      icoana: const Icon(Icons.arrow_forward_rounded),
                      latime: 200,
                      inaltime: 160,
                      culoare: Tokeni.primary,
                      culoareText: Tokeni.onPrimary,
                      laActivare: _maiDeparte,
                    ),
                  ),
              ],
            ),
    );
  }
}

/// Stațiile setului, mici: făcute (bifă), cea curentă (în culoarea domeniului), cele de urmat.
class MiniTraseu extends StatelessWidget {
  const MiniTraseu({super.key, required this.index, required this.total, required this.domeniu});

  final int index;
  final int total;
  final Domeniu domeniu;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Fișa ${index + 1} din $total',
    child: FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < total; i++) ...[
            if (i > 0) Container(width: 20, height: 6, color: i <= index ? Tokeni.secondary : Tokeni.outlineVariant),
            if (i < index)
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(color: Tokeni.secondary, shape: BoxShape.circle),
                child: const Icon(Icons.check_rounded, color: Tokeni.onSecondary, size: 26),
              )
            else if (i == index)
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Tokeni.accent[domeniu.index],
                  shape: BoxShape.circle,
                  border: Border.all(color: Tokeni.surfaceContainerLowest, width: 5),
                ),
              )
            else
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: Tokeni.surfaceContainerLowest,
                  shape: BoxShape.circle,
                  border: Border.all(color: Tokeni.outlineVariant, width: 4),
                ),
              ),
          ],
          Container(width: 20, height: 6, color: Tokeni.outlineVariant),
          const Icon(Icons.star_rounded, color: Tokeni.tertiary, size: 44),
        ],
      ),
    ),
  );
}
