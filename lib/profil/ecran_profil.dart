import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../core/atingere/armabil.dart';
import '../core/atingere/buton_mare.dart';
import '../core/db/baza.dart';
import '../core/tema/tokeni.dart';
import '../core/text/diacritice.dart';
import '../core/text/gramatica.dart';
import '../core/voce/voce_provider.dart';
import '../ui/elemente.dart';
import '../ui/personaje.dart';
import '../ui/tastatura.dart';
import 'liste_nume.dart';
import 'profil_repo.dart';

/// Nume propuse cât timp câmpul e gol.
const _populare = [
  NumePropus('Carla', Gen.fata),
  NumePropus('Matei', Gen.baiat),
  NumePropus('Ana', Gen.fata),
  NumePropus('Andrei', Gen.baiat),
  NumePropus('Antonia', Gen.fata),
  NumePropus('Alexandru', Gen.baiat),
  NumePropus('Bianca', Gen.fata),
  NumePropus('Bogdan', Gen.baiat),
  NumePropus('Clara', Gen.fata),
  NumePropus('Daria', Gen.fata),
  NumePropus('David', Gen.baiat),
  NumePropus('Denisa', Gen.fata),
  NumePropus('Eduard', Gen.baiat),
  NumePropus('Elena', Gen.fata),
  NumePropus('Filip', Gen.baiat),
  NumePropus('Ilinca', Gen.fata),
  NumePropus('Luca', Gen.baiat),
  NumePropus('Maria', Gen.fata),
  NumePropus('Mihai', Gen.baiat),
  NumePropus('Sofia', Gen.fata),
  NumePropus('Tudor', Gen.baiat),
  NumePropus('Sara', Gen.fata),
  NumePropus('Vlad', Gen.baiat),
  NumePropus('Zoe', Gen.fata),
];

const _rostiri = [
  'Scrie numele copilului sau alege-l din listă.',
  'Câți ani are? Și este băiețel sau fetiță?',
  'Alege un avatar și culoarea preferată.',
];

/// Profil nou ([id] == null) sau editarea unui profil existent. Se ajunge
/// aici doar după poarta pentru părinte; butoanele reacționează din prima.
class EcranProfil extends ConsumerStatefulWidget {
  const EcranProfil({super.key, this.id});
  final int? id;

  @override
  ConsumerState<EcranProfil> createState() => _EcranProfilState();
}

class _EcranProfilState extends ConsumerState<EcranProfil> {
  final _nume = TextEditingController();
  final _focus = FocusNode();
  int _pas = 0;
  int? _varsta;
  Gen? _gen;
  String? _avatar;
  int _culoare = 0;
  Profil? _existent;
  bool _salveaza = false;

  bool get _editare => widget.id != null;
  String get _inapoi => _editare ? '/parinte' : (ref.read(profiluriProvider).value?.isEmpty ?? true ? '/intro' : '/');

  @override
  void initState() {
    super.initState();
    _nume.addListener(() => setState(() {}));
    if (_editare) _incarca();
  }

  Future<void> _incarca() async {
    final p = await ref.read(profilRepoProvider).unul(widget.id!);
    if (!mounted || p == null) return;
    setState(() {
      _existent = p;
      _nume.text = p.nume;
      _varsta = p.varstaDeclarata;
      _gen = Gen.dinText(p.gen);
      _avatar = p.avatar;
      _culoare = p.culoare;
    });
  }

  @override
  void dispose() {
    _nume.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _spune(String s) => ref.read(voceProvider).spune(s);

  void _mergiLa(int pas) {
    setState(() => _pas = pas);
    _spune(_rostiri[pas]);
  }

  void _maiDeparte() {
    switch (_pas) {
      case 0:
        if (curataNume(_nume.text) == null) {
          _spune('Scrie mai întâi numele copilului.');
          return;
        }
        _mergiLa(1);
      case 1:
        if (_varsta == null) {
          _spune('Alege câți ani are.');
          return;
        }
        if (_gen == null) {
          _spune('Alege: băiețel sau fetiță?');
          return;
        }
        _avatar ??= _gen == Gen.baiat ? 'baietel' : 'fetita';
        _mergiLa(2);
      default:
        _salvare();
    }
  }

  void _inapoiPas() => _pas == 0 ? context.go(_inapoi) : _mergiLa(_pas - 1);

  Future<void> _salvare() async {
    if (_salveaza) return;
    _salveaza = true;
    final repo = ref.read(profilRepoProvider);
    try {
      if (_existent case final p?) {
        final nou = p.copyWith(
          nume: _nume.text,
          gen: _gen!.text,
          varstaDeclarata: _varsta!,
          declaratLa: _varsta == p.varstaDeclarata ? p.declaratLa : DateTime.now(),
          avatar: _avatar!,
          culoare: _culoare,
        );
        await repo.actualizeaza(nou);
        if (mounted) context.go('/parinte');
      } else {
        final id = await repo.creeaza(
          ProfiluriCompanion.insert(
            nume: _nume.text,
            gen: _gen!.text,
            varstaDeclarata: _varsta!,
            declaratLa: DateTime.now(),
            avatar: _avatar!,
            culoare: _culoare,
            numeEducatoare: 'Ana',
            infatisareEducatoare: '1',
            setSunete: 'bule',
            ordine: 0,
          ),
        );
        final p = await repo.unul(id);
        if (!mounted) return;
        ref.read(profilActivProvider.notifier).alege(p);
        context.go('/acasa');
      }
    } on LimitaProfiluri {
      _spune('Sunt deja $maximProfiluri profiluri.');
    } on NumeInvalid {
      _mergiLa(0);
    } finally {
      _salveaza = false;
    }
  }

  Future<void> _sterge() async {
    final p = _existent;
    if (p == null) return;
    Future<bool> intreaba(String titlu, String text, String da) async =>
        await showDialog<bool>(
          context: context,
          builder: (c) => AlertDialog(
            title: Text(titlu),
            content: Text(text),
            actions: [
              TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Renunță')),
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: Tokeni.error, foregroundColor: Tokeni.onError),
                onPressed: () => Navigator.pop(c, true),
                child: Text(da),
              ),
            ],
          ),
        ) ??
        false;
    if (!await intreaba(
      'Ștergi profilul lui ${p.nume}?',
      'Se șterg numele, setările și progresul lui.',
      'Da, șterge',
    )) {
      return;
    }
    if (!mounted) return;
    if (!await intreaba('Sigur?', 'Profilul lui ${p.nume} nu mai poate fi recuperat.', 'Șterge definitiv')) return;
    await ref.read(profilRepoProvider).sterge(p.id);
    ref.read(profilActivProvider.notifier).uitaDaca(p.id);
    if (mounted) context.go('/parinte');
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final ultim = _pas == 2;
    final gata = switch (_pas) {
      0 => curataNume(_nume.text) != null,
      1 => _varsta != null && _gen != null,
      _ => true,
    };
    return EcranCopil(
      inapoi: _inapoi,
      rostire: _editare ? null : _rostiri[0],
      child: Stack(
        children: [
          Positioned(
            top: margine,
            left: margine,
            child: ButonColt.inapoi(imediat: true, laActivare: _inapoiPas),
          ),
          Positioned(
            top: margine + Tokeni.space4,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Text(_editare ? 'Profilul lui ${_existent?.nume ?? ''}' : 'Profil nou', style: t.headlineMedium),
                const SizedBox(height: Tokeni.space3),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < 3; i++)
                      AnimatedContainer(
                        duration: Tokeni.durMedium,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: i == _pas ? 40 : 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: i <= _pas ? Tokeni.ring : Tokeni.outlineVariant,
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            top: margine,
            right: margine,
            child: Opacity(
              opacity: gata ? 1 : .45,
              child: ButonMare(
                id: ultim ? 'salveaza' : 'mai-departe',
                eticheta: ultim ? 'Salvează' : 'Mai departe',
                icoana: Icon(ultim ? Icons.check_rounded : Icons.chevron_right_rounded),
                imediat: true,
                latime: 208,
                inaltime: 132,
                culoare: Tokeni.primary,
                culoareText: Tokeni.onPrimary,
                laActivare: _maiDeparte,
              ),
            ),
          ),
          Positioned.fill(
            top: 184,
            child: switch (_pas) {
              0 => _pasNume(t),
              1 => _pasVarsta(t),
              _ => _pasAvatar(t),
            },
          ),
        ],
      ),
    );
  }

  Widget _pasNume(TextTheme t) {
    final liste = ref.watch(listeNumeProvider).value;
    final text = _nume.text.trim();
    final propuse = (text.isEmpty || liste == null ? _populare : liste.cauta(text)).take(24).toList();
    return Column(
      children: [
        SizedBox(
          width: 780,
          child: TextField(
            controller: _nume,
            focusNode: _focus,
            keyboardType: TextInputType.none,
            autocorrect: false,
            enableSuggestions: false,
            maxLength: lungimeMaximaNume,
            textCapitalization: TextCapitalization.words,
            style: t.headlineLarge,
            decoration: InputDecoration(
              counterText: '',
              hintText: 'Scrie sau alege un nume',
              hintStyle: t.headlineLarge!.copyWith(color: Tokeni.onSurfaceVariant),
              prefixIcon: const Padding(
                padding: EdgeInsets.only(left: 20, right: 8),
                child: Icon(Icons.search_rounded, size: 36),
              ),
              filled: true,
              fillColor: Tokeni.surfaceContainerHighest,
              contentPadding: const EdgeInsets.symmetric(vertical: 22, horizontal: 24),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(Tokeni.radiusFull),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(height: Tokeni.space4),
        SizedBox(
          height: 204,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: margine + 12, vertical: 6),
            itemCount: (propuse.length / 2).ceil(),
            separatorBuilder: (_, _) => const SizedBox(width: Tokeni.space4),
            itemBuilder: (context, i) => Column(
              children: [
                for (final n in propuse.skip(i * 2).take(2))
                  Padding(
                    padding: const EdgeInsets.only(bottom: Tokeni.space3),
                    child: Armabil(
                      id: 'nume-${n.nume}',
                      eticheta: n.nume,
                      imediat: true,
                      raza: Tokeni.radiusFull,
                      laActivare: () {
                        _nume.text = n.nume;
                        _nume.selection = TextSelection.collapsed(offset: n.nume.length);
                        _gen ??= n.gen;
                        _spune(n.nume);
                      },
                      child: Container(
                        width: 188,
                        height: 80,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Tokeni.surfaceContainerLowest,
                          borderRadius: BorderRadius.circular(Tokeni.radiusFull),
                          boxShadow: [
                            BoxShadow(
                              color: Tokeni.shadow.withValues(alpha: .06),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Text(n.nume, style: t.headlineSmall!.copyWith(fontFamily: Tokeni.fontText)),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: Tokeni.space2),
        Tastatura(controller: _nume, maxim: lungimeMaximaNume),
      ],
    );
  }

  Widget _alegere({
    required String id,
    required String eticheta,
    required bool ales,
    required VoidCallback laAlegere,
    required Widget child,
    double raza = Tokeni.radiusXl,
    bool cerc = false,
  }) => Armabil(
    id: id,
    eticheta: eticheta,
    imediat: true,
    selectat: ales,
    raza: raza,
    cerc: cerc,
    laActivare: () {
      laAlegere();
      _spune(eticheta);
    },
    child: child,
  );

  BoxDecoration _card() => BoxDecoration(
    color: Tokeni.surfaceContainerLowest,
    borderRadius: BorderRadius.circular(Tokeni.radiusXl),
    boxShadow: [BoxShadow(color: Tokeni.shadow.withValues(alpha: .07), blurRadius: 14, offset: const Offset(0, 5))],
  );

  Widget _pasVarsta(TextTheme t) => Column(
    children: [
      Text('Câți ani are?', style: t.headlineSmall),
      const SizedBox(height: Tokeni.space4),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (final v in [3, 4, 5, 6]) ...[
            _alegere(
              id: 'varsta-$v',
              eticheta: '${numarInLitere(v)} ani',
              ales: _varsta == v,
              laAlegere: () => setState(() => _varsta = v),
              child: Container(
                width: 164,
                height: 164,
                decoration: _card(),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('$v', style: t.displayLarge!.copyWith(height: 1)),
                    Text('ani', style: t.titleLarge),
                  ],
                ),
              ),
            ),
            if (v != 6) const SizedBox(width: Tokeni.space6),
          ],
        ],
      ),
      const SizedBox(height: Tokeni.space7),
      Text('Băiețel sau fetiță?', style: t.headlineSmall),
      const SizedBox(height: Tokeni.space4),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (final (g, eticheta, avatar) in [(Gen.baiat, 'Băiețel', 'baietel'), (Gen.fata, 'Fetiță', 'fetita')]) ...[
            _alegere(
              id: 'gen-${g.text}',
              eticheta: eticheta,
              ales: _gen == g,
              laAlegere: () => setState(() {
                if (_gen != g && (_avatar == 'baietel' || _avatar == 'fetita')) _avatar = null;
                _gen = g;
              }),
              child: Container(
                width: 312,
                height: 184,
                decoration: _card(),
                padding: const EdgeInsets.symmetric(horizontal: Tokeni.space5),
                child: Row(
                  children: [
                    SizedBox.square(dimension: 140, child: Portret(avatare[avatar]!)),
                    const SizedBox(width: Tokeni.space4),
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(eticheta, style: t.headlineMedium),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (g == Gen.baiat) const SizedBox(width: Tokeni.space6),
          ],
        ],
      ),
    ],
  );

  Widget _pasAvatar(TextTheme t) => Column(
    children: [
      Text('Avatarul', style: t.headlineSmall),
      const SizedBox(height: Tokeni.space4),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (final a in avatare.values) ...[
            _alegere(
              id: 'avatar-${a.cheie}',
              eticheta: a.nume,
              ales: _avatar == a.cheie,
              cerc: true,
              laAlegere: () => setState(() => _avatar = a.cheie),
              child: SizedBox.square(dimension: 144, child: Portret(a, contur: culoareProfil(_culoare))),
            ),
            const SizedBox(width: Tokeni.space5),
          ],
        ],
      ),
      const SizedBox(height: Tokeni.space7),
      Text('Culoarea preferată', style: t.headlineSmall),
      const SizedBox(height: Tokeni.space4),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < culoriProfil.length; i++) ...[
            _alegere(
              id: 'culoare-$i',
              eticheta: culoriProfil[i].$2,
              ales: _culoare == i,
              cerc: true,
              laAlegere: () => setState(() => _culoare = i),
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: culoriProfil[i].$1,
                  shape: BoxShape.circle,
                  border: Border.all(color: Tokeni.shadow.withValues(alpha: .12), width: 2),
                ),
              ),
            ),
            const SizedBox(width: Tokeni.space5),
          ],
        ],
      ),
      if (_editare) ...[
        const Spacer(),
        Padding(
          padding: const EdgeInsets.only(bottom: margine),
          child: TextButton.icon(
            style: TextButton.styleFrom(foregroundColor: Tokeni.error),
            onPressed: _sterge,
            icon: const Icon(Icons.delete_outline_rounded),
            label: const Text('Șterge profilul'),
          ),
        ),
      ],
    ],
  );
}
