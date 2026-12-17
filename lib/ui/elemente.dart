import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/atingere/atingere_provider.dart';
import '../core/atingere/buton_mare.dart';
import '../core/tema/tokeni.dart';
import '../core/voce/voce_provider.dart';

/// Marginea sigură: nimic interactiv în ultimii 28 dp.
const margine = Tokeni.edgeSafe + Tokeni.space2;

/// Fundalul cald: crem, dealuri albe, doi brăduți palizi.
class Fundal extends StatelessWidget {
  const Fundal({super.key, required this.child, this.decor = true});
  final Widget child;
  final bool decor;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: Tokeni.surface,
    child: Stack(
      children: [
        if (decor) const Positioned.fill(child: CustomPaint(painter: _Dealuri())),
        Positioned.fill(child: child),
      ],
    ),
  );
}

class _Dealuri extends CustomPainter {
  const _Dealuri();
  @override
  void paint(Canvas c, Size s) {
    final punct = Paint()..color = Tokeni.surfaceContainerLowest.withValues(alpha: .8);
    for (final (x, y, r) in [
      (.55, .07, 8.0),
      (.25, .32, 7.0),
      (.72, .19, 4.0),
      (.9, .53, 8.0),
      (.62, .8, 4.0),
      (.4, .43, 4.0),
    ]) {
      c.drawCircle(Offset(s.width * x, s.height * y), r, punct);
    }
    final brad = Paint()..color = const Color(0xFFC3E5C0);
    for (final (x, w, h) in [(.405, 60.0, 170.0), (.465, 40.0, 112.0)]) {
      final b = s.height * .9;
      c.drawPath(
        Path()
          ..moveTo(s.width * x, b - h)
          ..lineTo(s.width * x + w / 2, b)
          ..lineTo(s.width * x - w / 2, b)
          ..close(),
        brad,
      );
    }
    final deal = Paint()..color = Tokeni.surfaceContainerLowest;
    c.drawPath(
      Path()
        ..moveTo(0, s.height * .87)
        ..quadraticBezierTo(s.width * .25, s.height * .78, s.width * .55, s.height * .9)
        ..quadraticBezierTo(s.width * .8, s.height * .8, s.width, s.height * .86)
        ..lineTo(s.width, s.height)
        ..lineTo(0, s.height)
        ..close(),
      deal,
    );
  }

  @override
  bool shouldRepaint(_Dealuri old) => false;
}

/// Bula educatoarei: un titlu mare și, opțional, un rând mai mic.
class Bula extends StatelessWidget {
  const Bula({super.key, required this.titlu, this.subtitlu, this.coada = true});
  final String titlu;
  final String? subtitlu;
  final bool coada;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.fromLTRB(Tokeni.space6, Tokeni.space5, Tokeni.space6, Tokeni.space5),
      decoration: BoxDecoration(
        color: Tokeni.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(Tokeni.radiusXl),
        boxShadow: [BoxShadow(color: Tokeni.shadow.withValues(alpha: .08), blurRadius: 18, offset: const Offset(0, 6))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(titlu, style: t.headlineLarge),
          if (subtitlu != null) ...[
            const SizedBox(height: Tokeni.space1),
            Text(
              subtitlu!,
              style: t.titleLarge!.copyWith(color: Tokeni.onSurfaceVariant, fontWeight: FontWeight.w400),
            ),
          ],
        ],
      ),
    );
  }
}

/// Butonul rotund „Ascultă din nou” (difuzorul), sus în dreapta.
class ButonRepeta extends ConsumerWidget {
  const ButonRepeta({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context, WidgetRef ref) => ButonMare(
    id: 'repeta',
    eticheta: 'Ascultă din nou',
    icoana: const Icon(Icons.volume_up_rounded),
    cerc: true,
    arataEticheta: false,
    latime: 132,
    inaltime: 132,
    culoare: Tokeni.primary,
    culoareText: Tokeni.onPrimary,
    laActivare: () => ref.read(voceProvider).spune(text),
  );
}

/// Butonul rotund din stânga sus („Acasă” sau „Înapoi”).
class ButonColt extends StatelessWidget {
  const ButonColt.acasa({super.key, this.imediat = false, this.laActivare})
    : id = 'acasa',
      eticheta = 'Acasă',
      icoana = Icons.home_outlined,
      ruta = '/acasa';
  const ButonColt.inapoi({super.key, required this.laActivare, this.imediat = false})
    : id = 'inapoi',
      eticheta = 'Înapoi',
      icoana = Icons.arrow_back_rounded,
      ruta = null;

  final String id, eticheta;
  final IconData icoana;
  final String? ruta;
  final bool imediat;
  final VoidCallback? laActivare;

  @override
  Widget build(BuildContext context) => ButonMare(
    id: id,
    eticheta: eticheta,
    icoana: Icon(icoana),
    cerc: true,
    arataEticheta: false,
    imediat: imediat,
    latime: 132,
    inaltime: 132,
    culoare: Tokeni.surfaceContainerLowest,
    culoareText: Tokeni.primaryInk,
    laActivare: laActivare ?? () => context.go(ruta!),
  );
}

/// Ecran al copilului: Înapoi (sistem) duce la [inapoi] (sau nu face nimic),
/// golește butonul armat și rostește [rostire] la intrare.
class EcranCopil extends ConsumerStatefulWidget {
  const EcranCopil({super.key, required this.child, this.inapoi, this.rostire});
  final Widget child;
  final String? inapoi;
  final String? rostire;

  @override
  ConsumerState<EcranCopil> createState() => _EcranCopilState();
}

class _EcranCopilState extends ConsumerState<EcranCopil> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(atingereProvider.notifier).dezarmeaza();
      final r = widget.rostire;
      if (r != null) ref.read(voceProvider).spune(r);
    });
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop && widget.inapoi != null) context.go(widget.inapoi!);
    },
    child: Material(
      type: MaterialType.transparency,
      child: Fundal(child: widget.child),
    ),
  );
}
