import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../continut/obiecte.dart';
import '../core/atingere/atingere_provider.dart';
import '../core/atingere/buton_mare.dart';
import '../core/tema/tokeni.dart';
import '../core/text/gramatica.dart';
import '../core/voce/voce_provider.dart';
import '../motor/abilitati.dart';
import '../motor/motor_provider.dart';
import '../motor/motor_repo.dart';
import '../motor/set_zilnic_model.dart';
import '../ui/elemente.dart';
import 'autoevaluare.dart';
import 'stickere.dart';

const _ordinale = [
  'prima',
  'a doua',
  'a treia',
  'a patra',
  'a cincea',
  'a șasea',
  'a șaptea',
  'a opta',
  'a noua',
  'a zecea',
];

/// „Hai la prima fișă!”, „Hai la fișa a treia!”
String haiLaFisa(int i) => i == 0 ? 'Hai la prima fișă!' : 'Hai la fișa ${_ordinale[i.clamp(0, 9)]}!';

IconData icoanaDomeniu(Domeniu d) => switch (d) {
  Domeniu.numere => Icons.pin_outlined,
  Domeniu.litere => Icons.abc_rounded,
  Domeniu.logica => Icons.extension_outlined,
  Domeniu.grafisme => Icons.gesture_rounded,
  Domeniu.lumea => Icons.public_rounded,
  Domeniu.colorat => Icons.brush_outlined,
};

/// Traseul zilei: stațiile setului pe un drum curb, butonul „Hai la fișă!”,
/// iar la capăt autoevaluarea și stickerul.
class EcranTraseu extends ConsumerStatefulWidget {
  const EcranTraseu({super.key});

  @override
  ConsumerState<EcranTraseu> createState() => _EcranTraseuState();
}

class _EcranTraseuState extends ConsumerState<EcranTraseu> {
  String? _spus;
  bool _tocmaiPrimit = false;

  /// Setul cu stickerul tocmai primit (rămâne afișat până se pleacă de pe ecran).
  SetZilnic? _incheiat;
  bool _lucreaza = false;

  String _text(SetZilnic s) {
    if (!s.terminat) {
      return 'Azi avem ${numarInLitere(s.itemi.length, gen: GenGramatical.feminin)} fișe. ${haiLaFisa(s.progres)}';
    }
    if (s.autoevaluare == null) return 'Ai terminat toate fișele de azi! Cum ți s-a părut?';
    if (_tocmaiPrimit) return 'Ai primit un sticker! Îl găsești în albumul tău.';
    return 'Gata pe azi! Ne vedem mâine cu fișe noi.';
  }

  void _rosteste(String t) {
    if (_spus == t) return;
    _spus = t;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(atingereProvider.notifier).dezarmeaza();
      ref.read(voceProvider).spune(t);
    });
  }

  Future<void> _autoevaluare(SetZilnic s, int fata) async {
    if (_lucreaza) return;
    _lucreaza = true;
    final repo = ref.read(motorRepoProvider);
    await repo.autoevaluare(s.profilId, s.zi, fata);
    await _daSticker(s, fata);
  }

  Future<void> _daSticker(SetZilnic s, int fata) async {
    final repo = ref.read(motorRepoProvider);
    final obiecte = await ref.read(obiecteProvider.future);
    final primite = await repo.stickere(s.profilId).first;
    final sticker = stickerNou(s.profilId, obiecte, primite);
    await repo.daSticker(s.profilId, s.zi, sticker);
    if (!mounted) return;
    // setul încheiat rămâne pe ecran (cel nou al zilei se poate încărca între timp)
    setState(() {
      _tocmaiPrimit = true;
      _incheiat = SetZilnic(
        profilId: s.profilId,
        zi: s.zi,
        temaId: s.temaId,
        itemi: s.itemi,
        progres: s.progres,
        autoevaluare: fata,
        stickerId: sticker,
      );
    });
    ref.invalidate(setulZileiProvider);
    _lucreaza = false;
  }

  @override
  Widget build(BuildContext context) {
    final p = ref.watch(profilActivProvider);
    if (p == null) return const SizedBox.shrink();
    final s = _incheiat ?? ref.watch(setulZileiProvider(cheiaZilei(p.id, ref.read(ceasProvider)()))).value;
    if (s == null) return const EcranCopil(inapoi: '/acasa', child: SizedBox.shrink());
    final text = _text(s);
    _rosteste(text);
    // autoevaluarea făcută, dar stickerul nu (aplicația s-a închis între ele)
    if (s.terminat && s.autoevaluare != null && s.stickerId == null && !_lucreaza) {
      _lucreaza = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _daSticker(s, s.autoevaluare!));
    }
    final t = Theme.of(context).textTheme;
    return EcranCopil(
      inapoi: '/acasa',
      child: Stack(
        children: [
          Positioned.fill(
            child: FittedBox(
              fit: BoxFit.contain,
              child: SizedBox(width: 1280, height: 800, child: s.terminat ? _final(s, t) : _drum(s)),
            ),
          ),
          const Positioned(top: margine, left: margine, child: ButonColt.acasa()),
          Positioned(
            top: margine,
            left: margine + 132 + Tokeni.space5,
            right: margine + 132 + Tokeni.space5,
            child: Align(
              alignment: Alignment.topLeft,
              child: Bula(
                titlu: s.terminat
                    ? (s.autoevaluare == null
                          ? 'Cum ți s-a părut?'
                          : (_tocmaiPrimit ? 'Ai primit un sticker!' : 'Gata pe azi!'))
                    : haiLaFisa(s.progres),
              ),
            ),
          ),
          Positioned(
            top: margine,
            right: margine,
            child: ButonRepeta(text: text),
          ),
        ],
      ),
    );
  }

  Widget _final(SetZilnic s, TextTheme t) => Center(
    child: Padding(
      padding: const EdgeInsets.only(top: 140),
      child: s.autoevaluare == null
          ? Autoevaluare(laAlegere: (f) => _autoevaluare(s, f))
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (s.stickerId != null) StickerNou(fisier: fisierSticker(s.stickerId!), confetti: _tocmaiPrimit),
                const SizedBox(height: Tokeni.space5),
                ButonMare(
                  id: 'acasa-final',
                  eticheta: 'Acasă',
                  icoana: const Icon(Icons.home_outlined),
                  latime: 200,
                  inaltime: 160,
                  culoare: Tokeni.primary,
                  culoareText: Tokeni.onPrimary,
                  laActivare: () => context.go('/acasa'),
                ),
              ],
            ),
    ),
  );

  Widget _drum(SetZilnic s) {
    final n = s.itemi.length;
    final xs = [for (var i = 0; i < n; i++) n == 1 ? 580.0 : 130 + 900 * i / (n - 1)];
    final ys = [for (var i = 0; i < n; i++) i.isEven ? 640.0 : 500.0];
    final cur = s.progres;
    // butonul stă într-o bandă a lui, deasupra drumului, ca să nu acopere nicio stație
    const butTop = 236.0;
    final butLeft = (xs[cur] - 100).clamp(28.0, 1052.0);
    final dom = abilitate(s.itemi[cur].abilitate).domeniu;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(child: CustomPaint(painter: _Cale(xs, ys))),
        for (var i = 0; i < n; i++)
          Positioned(
            left: xs[i] - 70,
            top: ys[i] - 70,
            width: 140,
            height: 140,
            child: Center(
              child: _Statie(index: i, item: s.itemi[i], cur: cur),
            ),
          ),
        Positioned(
          left: 1150 - 70,
          top: 500 - 70,
          width: 140,
          height: 140,
          child: Container(
            decoration: BoxDecoration(
              color: Tokeni.surfaceContainerLowest,
              shape: BoxShape.circle,
              border: Border.all(color: Tokeni.outlineVariant, width: 5),
            ),
            child: const Icon(Icons.star_rounded, size: 72, color: Tokeni.outlineVariant),
          ),
        ),
        Positioned(
          left: butLeft,
          top: butTop,
          child: ButonMare(
            id: 'hai-la-fisa',
            eticheta: 'Hai la fișă!',
            icoana: Icon(icoanaDomeniu(dom)),
            latime: 200,
            inaltime: 160,
            culoare: Tokeni.primary,
            culoareText: Tokeni.onPrimary,
            laActivare: () => context.go('/fisa'),
          ),
        ),
      ],
    );
  }
}

class _Statie extends StatelessWidget {
  const _Statie({required this.index, required this.item, required this.cur});

  final int index;
  final ItemSet item;
  final int cur;

  @override
  Widget build(BuildContext context) {
    final dom = abilitate(item.abilitate).domeniu;
    final (stare, marime, fundal, contur, icoana, culoareIcoana) = index < cur
        ? ('facuta', 92.0, Tokeni.secondary, Tokeni.surfaceContainerLowest, Icons.check_rounded, Tokeni.onSecondary)
        : index == cur
        ? (
            'curenta',
            132.0,
            Tokeni.accent[dom.index],
            Tokeni.surfaceContainerLowest,
            icoanaDomeniu(dom),
            Tokeni.onAccent[dom.index],
          )
        : ('urmeaza', 92.0, Tokeni.surfaceContainerLowest, Tokeni.outlineVariant, icoanaDomeniu(dom), Tokeni.outline);
    return Container(
      key: ValueKey('statie-$index-$stare'),
      width: marime,
      height: marime,
      decoration: BoxDecoration(
        color: fundal,
        shape: BoxShape.circle,
        border: Border.all(color: contur, width: 6),
        boxShadow: [BoxShadow(color: Tokeni.shadow.withValues(alpha: .1), blurRadius: 14, offset: const Offset(0, 5))],
      ),
      child: Icon(icoana, color: culoareIcoana, size: marime * .5),
    );
  }
}

class _Cale extends CustomPainter {
  const _Cale(this.xs, this.ys);
  final List<double> xs, ys;

  @override
  void paint(Canvas c, Size s) {
    final p = Path()..moveTo(xs[0], ys[0]);
    for (var i = 1; i < xs.length; i++) {
      final mx = (xs[i - 1] + xs[i]) / 2;
      p.cubicTo(mx, ys[i - 1], mx, ys[i], xs[i], ys[i]);
    }
    p.cubicTo(1090, ys.last, 1110, 500, 1150, 500);
    c.drawPath(
      p,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 44
        ..strokeCap = StrokeCap.round
        ..color = Tokeni.surfaceContainerHigh,
    );
    c.drawPath(
      p,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round
        ..color = Tokeni.surfaceContainerLowest,
    );
  }

  @override
  bool shouldRepaint(_Cale old) => true;
}
