import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../sunete/sunete.dart';
import '../sunete/sunete_provider.dart';
import '../voce/voce_provider.dart';
import 'controller_atingere.dart';

/// Ceasul (înlocuibil în teste).
final ceasProvider = Provider<DateTime Function()>((ref) => DateTime.now);

@immutable
class SetariAtingere {
  const SetariAtingere({this.mod = ModAtingere.dubla, this.fereastra = const Duration(seconds: 4)});
  final ModAtingere mod;
  final Duration fereastra;

  SetariAtingere copyWith({ModAtingere? mod, Duration? fereastra}) =>
      SetariAtingere(mod: mod ?? this.mod, fereastra: fereastra ?? this.fereastra);
}

class SetariAtingereNotifier extends Notifier<SetariAtingere> {
  SetariAtingereNotifier([this._initial]);
  final SetariAtingere? _initial;

  @override
  SetariAtingere build() {
    if (_initial != null) return _initial;
    final s = ref.watch(setariProvider);
    return SetariAtingere(mod: s.modAtingere, fereastra: s.fereastra);
  }

  void seteaza(SetariAtingere s) => state = s;
}

final setariAtingereProvider = NotifierProvider<SetariAtingereNotifier, SetariAtingere>(SetariAtingereNotifier.new);

/// Setul de sunete al copilului curent.
final setSuneteProvider = Provider<SetSunete>((ref) {
  final p = ref.watch(profilActivProvider);
  return p == null ? SetSunete.bule : SetSunete.dinText(p.setSunete);
});

/// Butonul armat acum (cel mult unul pe ecran) și momentul armării.
@immutable
class StareArmare {
  const StareArmare(this.id, this.la);
  final String id;
  final DateTime la;
}

class AtingereNotifier extends Notifier<StareArmare?> {
  late ControllerAtingere _c;
  Timer? _expirare;

  @override
  StareArmare? build() {
    final s = ref.watch(setariAtingereProvider);
    _c = ControllerAtingere(mod: s.mod, fereastra: s.fereastra);
    // fereastra pentru a doua atingere curge de la sfârșitul rostirii numelui
    final sub = ref.read(voceProvider).vorbeste.listen((vorbeste) {
      final st = state;
      if (vorbeste || st == null || _c.armat == null) return;
      final acum = ref.read(ceasProvider)();
      _c.sfarsitRostire(acum);
      _expirare?.cancel();
      _expirare = Timer(_c.fereastra, _expira);
      state = StareArmare(st.id, acum);
    });
    ref.onDispose(() {
      _expirare?.cancel();
      sub.cancel();
    });
    return null;
  }

  Duration get fereastra => _c.fereastra;

  /// Tratează o atingere pe butonul [id].
  void apasa({required String id, required String eticheta, required VoidCallback laActivare}) {
    final voce = ref.read(voceProvider);
    final acum = ref.read(ceasProvider)();
    final r = _c.apasa(id, acum, vorbesteInca: voce.vorbesteAcum);
    switch (r) {
      case Rosteste():
        _expirare?.cancel();
        _expirare = Timer(_c.fereastra, _expira);
        state = StareArmare(id, acum);
        sunet();
        unawaited(voce.spune(eticheta));
      case Activeaza():
        _expirare?.cancel();
        state = null;
        sunet();
        if (_c.mod == ModAtingere.simplaCuRostire) {
          unawaited(voce.spune(eticheta));
        } else {
          unawaited(voce.opreste());
        }
        laActivare();
      case Ignora():
      case Dezarmeaza():
        break;
    }
  }

  void _expira() {
    final r = _c.timp(ref.read(ceasProvider)(), vorbesteInca: ref.read(voceProvider).vorbesteAcum);
    if (r is Dezarmeaza || _c.armat == null) {
      state = null;
    } else {
      // ceasul nu a ajuns încă (ex. teste); reîncearcă la capăt
      _expirare = Timer(const Duration(milliseconds: 100), _expira);
    }
  }

  /// Butoanele pentru adult (ex. profilul): reacționează din prima, cu sunet,
  /// fără rostire.
  void apasaImediat(VoidCallback laActivare) {
    dezarmeaza();
    sunet();
    laActivare();
  }

  /// Golește starea (ex. la schimbarea ecranului).
  void dezarmeaza() {
    _expirare?.cancel();
    _c.dezarmeaza();
    state = null;
  }

  void sunet() {
    final set = ref.read(setSuneteProvider);
    final sunete = ref.read(suneteProvider).value;
    if (sunete != null) {
      unawaited(sunete.buton(set));
    } else {
      unawaited(ref.read(suneteProvider.future).then((s) => s.buton(set), onError: (Object _) {}));
    }
  }
}

final atingereProvider = NotifierProvider<AtingereNotifier, StareArmare?>(AtingereNotifier.new);
