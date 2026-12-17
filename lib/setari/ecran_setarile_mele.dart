import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../core/atingere/armabil.dart';
import '../core/atingere/buton_mare.dart';
import '../core/db/baza.dart';
import '../core/sunete/sunete.dart';
import '../core/sunete/sunete_provider.dart';
import '../core/tema/tokeni.dart';
import '../core/text/diacritice.dart';
import '../core/voce/voce_provider.dart';
import '../ui/elemente.dart';
import '../ui/personaje.dart';
import '../ui/tastatura.dart';

const _rostire = 'Aici alegi cum arată doamna educatoare, cum o cheamă, avatarul tău și sunetele.';

enum _Fila { educatoare, avatar, sunete }

const _seturi = [
  (SetSunete.bule, 'Bule', Icons.bubble_chart_outlined),
  (SetSunete.xilofon, 'Xilofon', Icons.piano_outlined),
  (SetSunete.animalute, 'Animăluțe', Icons.pets_outlined),
  (SetSunete.boing, 'Boing', Icons.sports_basketball_outlined),
  (SetSunete.clopotei, 'Clopoței', Icons.notifications_none_rounded),
  (SetSunete.fara, 'Fără sunete', Icons.volume_off_outlined),
];

class EcranSetarileMele extends ConsumerStatefulWidget {
  const EcranSetarileMele({super.key});

  @override
  ConsumerState<EcranSetarileMele> createState() => _EcranSetarileMeleState();
}

class _EcranSetarileMeleState extends ConsumerState<EcranSetarileMele> {
  _Fila _fila = _Fila.educatoare;

  Future<void> _salveaza(Profil nou) => ref.read(profilRepoProvider).actualizeaza(nou);
  void _spune(String s) => ref.read(voceProvider).spune(s);

  @override
  Widget build(BuildContext context) {
    final p = ref.watch(profilActivProvider);
    if (p == null) return const SizedBox.shrink();
    final t = Theme.of(context).textTheme;

    Widget fila(_Fila f, String eticheta, IconData icoana) => Padding(
      padding: const EdgeInsets.only(bottom: Tokeni.space5),
      child: ButonMare(
        id: 'fila-${f.name}',
        eticheta: eticheta,
        icoana: Icon(icoana),
        latime: 216,
        inaltime: 156,
        culoare: _fila == f ? Tokeni.primary : Tokeni.surfaceContainerLowest,
        culoareText: _fila == f ? Tokeni.onPrimary : Tokeni.onSurface,
        laActivare: () => setState(() => _fila = f),
      ),
    );

    return EcranCopil(
      inapoi: '/acasa',
      rostire: _rostire,
      child: Stack(
        children: [
          const Positioned(top: margine, left: margine, child: ButonColt.acasa()),
          const Positioned(
            top: margine,
            right: margine,
            child: ButonRepeta(text: _rostire),
          ),
          Positioned(
            top: margine + 30,
            left: 0,
            right: 0,
            child: Center(child: Text('Setările mele', style: t.displaySmall)),
          ),
          Positioned(
            top: 196,
            left: margine,
            child: Column(
              children: [
                fila(_Fila.educatoare, 'Doamna educatoare', Icons.account_circle_outlined),
                fila(_Fila.avatar, 'Avatarul meu', Icons.star_outline_rounded),
                fila(_Fila.sunete, 'Sunetele', Icons.volume_up_outlined),
              ],
            ),
          ),
          Positioned(
            top: 188,
            left: margine + 216 + Tokeni.space6,
            right: 0,
            bottom: 0,
            child: switch (_fila) {
              _Fila.educatoare => _educatoare(p, t),
              _Fila.avatar => _avatar(p, t),
              _Fila.sunete => _sunete(p, t),
            },
          ),
        ],
      ),
    );
  }

  Widget _titlu(String s, TextTheme t) => Padding(
    padding: const EdgeInsets.only(bottom: Tokeni.space3),
    child: Text(
      s,
      style: t.headlineSmall!.copyWith(fontFamily: Tokeni.fontText, fontWeight: FontWeight.w700),
    ),
  );

  BoxDecoration _card([Color? c]) => BoxDecoration(
    color: c ?? Tokeni.surfaceContainerLowest,
    borderRadius: BorderRadius.circular(Tokeni.radiusXl),
    boxShadow: [BoxShadow(color: Tokeni.shadow.withValues(alpha: .07), blurRadius: 14, offset: const Offset(0, 5))],
  );

  Widget _educatoare(Profil p, TextTheme t) {
    final nume = ref.watch(listeNumeProvider).value?.numeEducatoare ?? const <String>[];
    return ListView(
      padding: const EdgeInsets.only(right: margine, bottom: margine, top: 8, left: 8),
      children: [
        _titlu('Cum arată', t),
        Row(
          children: [
            for (final e in infatisari.entries) ...[
              Armabil(
                id: 'infatisare-${e.key}',
                eticheta: 'Așa',
                selectat: p.infatisareEducatoare == e.key,
                raza: Tokeni.radiusL,
                laActivare: () {
                  _salveaza(p.copyWith(infatisareEducatoare: e.key));
                  _spune('Așa arăt acum!');
                },
                child: SizedBox.square(dimension: 152, child: Portret(e.value, patrat: true)),
              ),
              const SizedBox(width: Tokeni.space5),
            ],
          ],
        ),
        const SizedBox(height: Tokeni.space5),
        _titlu('Cum o cheamă', t),
        SizedBox(
          height: 276,
          child: GridView.count(
            scrollDirection: Axis.horizontal,
            crossAxisCount: 2,
            mainAxisSpacing: Tokeni.space4,
            crossAxisSpacing: Tokeni.space4,
            childAspectRatio: 124 / 176,
            padding: const EdgeInsets.all(6),
            children: [
              Armabil(
                id: 'scrie-nume-educatoare',
                eticheta: 'Scrie alt nume',
                laActivare: () => _scrieNume(p),
                child: Container(
                  decoration: _card(Tokeni.secondaryContainer),
                  alignment: Alignment.center,
                  padding: const EdgeInsets.all(Tokeni.space2),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.edit_outlined, size: 36, color: Tokeni.onSecondaryContainer),
                        Text(
                          'Scrie alt nume',
                          textAlign: TextAlign.center,
                          style: t.titleLarge!.copyWith(color: Tokeni.onSecondaryContainer),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              for (final n in nume)
                Armabil(
                  id: 'educatoare-$n',
                  eticheta: n,
                  selectat: p.numeEducatoare == n,
                  laActivare: () => _numeEducatoare(p, n),
                  child: Container(
                    decoration: _card(),
                    alignment: Alignment.center,
                    child: Text(n, style: t.titleLarge),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  void _numeEducatoare(Profil p, String n) {
    _salveaza(p.copyWith(numeEducatoare: n));
    _spune('Acum mă cheamă doamna educatoare $n!');
  }

  Future<void> _scrieNume(Profil p) async {
    final c = TextEditingController();
    final n = await showDialog<String>(
      context: context,
      builder: (context) => Dialog(
        insetPadding: const EdgeInsets.all(Tokeni.space4),
        child: Padding(
          padding: const EdgeInsets.all(Tokeni.space5),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: c,
                      keyboardType: TextInputType.none,
                      style: Theme.of(context).textTheme.headlineLarge,
                      decoration: const InputDecoration(hintText: 'Numele doamnei educatoare', counterText: ''),
                      maxLength: lungimeMaximaNume,
                    ),
                  ),
                  const SizedBox(width: Tokeni.space4),
                  ButonMare(
                    id: 'gata-nume',
                    eticheta: 'Gata',
                    icoana: const Icon(Icons.check_rounded),
                    imediat: true,
                    latime: 160,
                    inaltime: 128,
                    culoare: Tokeni.primary,
                    culoareText: Tokeni.onPrimary,
                    laActivare: () => Navigator.of(context).pop(c.text),
                  ),
                ],
              ),
              const SizedBox(height: Tokeni.space4),
              Tastatura(controller: c),
            ],
          ),
        ),
      ),
    );
    c.dispose();
    final curat = n == null ? null : curataNume(n);
    if (curat != null) _numeEducatoare(p, curat);
  }

  Widget _avatar(Profil p, TextTheme t) => Padding(
    padding: const EdgeInsets.only(top: 8, left: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _titlu('Avatarul meu', t),
        Wrap(
          spacing: Tokeni.space6,
          runSpacing: Tokeni.space6,
          children: [
            for (final a in avatare.values)
              Armabil(
                id: 'avatar-${a.cheie}',
                eticheta: a.nume,
                cerc: true,
                selectat: p.avatar == a.cheie,
                laActivare: () => _salveaza(p.copyWith(avatar: a.cheie)),
                child: SizedBox.square(dimension: 176, child: Portret(a, contur: culoareProfil(p.culoare))),
              ),
          ],
        ),
      ],
    ),
  );

  Widget _sunete(Profil p, TextTheme t) => Padding(
    padding: const EdgeInsets.only(top: 8, left: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _titlu('Sunetele butoanelor', t),
        Wrap(
          spacing: Tokeni.space6,
          runSpacing: Tokeni.space6,
          children: [
            for (final (s, eticheta, icoana) in _seturi)
              ButonMare(
                id: 'sunete-${s.name}',
                eticheta: eticheta,
                icoana: Icon(icoana),
                selectat: SetSunete.dinText(p.setSunete) == s,
                latime: 216,
                inaltime: 156,
                culoare: Tokeni.surfaceContainerLowest,
                culoareText: Tokeni.onSurface,
                laActivare: () async {
                  await _salveaza(p.copyWith(setSunete: s.name));
                  final sunete = await ref.read(suneteProvider.future);
                  await sunete.alegeSet(s);
                  await sunete.buton(s);
                },
              ),
          ],
        ),
      ],
    ),
  );
}
