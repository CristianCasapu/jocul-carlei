import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/db/baza.dart';
import '../profil/liste_nume.dart';
import '../profil/profil_repo.dart';
import '../setari/setari_app.dart';

/// Baza de date (în teste: în memorie).
final bazaProvider = Provider<BazaJoc>((ref) {
  final baza = BazaJoc.deschide();
  ref.onDispose(baza.close);
  return baza;
});

/// Setările citite la pornire (în `main`); implicite în teste.
final setariInitialeProvider = Provider<SetariApp>((ref) => const SetariApp());

class SetariNotifier extends Notifier<SetariApp> {
  @override
  SetariApp build() => ref.watch(setariInitialeProvider);

  /// Schimbă doar în memorie (ex. cât se trage de un cursor).
  void previzualizeaza(SetariApp Function(SetariApp) f) => state = f(state);

  Future<void> schimba(SetariApp Function(SetariApp) f) async {
    state = f(state);
    await SetariRepo(ref.read(bazaProvider)).scrie(state);
  }
}

final setariProvider = NotifierProvider<SetariNotifier, SetariApp>(SetariNotifier.new);

final profilRepoProvider = Provider<ProfilRepo>((ref) => ProfilRepo(ref.watch(bazaProvider)));

final profiluriProvider = StreamProvider<List<Profil>>((ref) => ref.watch(profilRepoProvider).toate());

/// Copilul care se joacă acum.
class ProfilActivNotifier extends Notifier<Profil?> {
  @override
  Profil? build() {
    // ține profilul activ la zi după editări (ștergerea îl golește explicit,
    // prin [uitaDaca], ca o listă veche din flux să nu-l golească din greșeală)
    ref.listen(profiluriProvider, (_, urm) {
      final p = state;
      final nou = p == null ? null : urm.value?.where((x) => x.id == p.id).firstOrNull;
      if (nou != null) state = nou;
    });
    return null;
  }

  /// După ștergerea profilului [id]: dacă era cel activ, nu mai e nimeni activ.
  void uitaDaca(int id) {
    if (state?.id == id) state = null;
  }

  void alege(Profil? p) => state = p;
}

final profilActivProvider = NotifierProvider<ProfilActivNotifier, Profil?>(ProfilActivNotifier.new);

final listeNumeProvider = FutureProvider<ListeNume>((ref) async {
  final l = ListeNume(rootBundle);
  await l.incarca();
  return l;
});
