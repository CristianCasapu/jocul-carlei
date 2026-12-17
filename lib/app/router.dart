import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../acasa/ecran_acasa.dart';
import '../core/tema/tokeni.dart';
import '../intro/ecran_intro.dart';
import '../parinte/ecran_zona_parinte.dart';
import '../profil/ecran_alege_profil.dart';
import '../profil/ecran_profil.dart';
import '../setari/ecran_setarile_mele.dart';
import '../traseu/ecran_fisa_zilei.dart';
import '../traseu/ecran_traseu.dart';
import 'providers.dart';

/// Prima rulare (fără profiluri) → intro; altfel alegerea profilului.
final rutaInitialaProvider = FutureProvider<String>((ref) async {
  final profiluri = await ref.watch(profilRepoProvider).toate().first;
  return profiluri.isEmpty ? '/intro' : '/';
});

const _cuProfil = {'/acasa', '/setarile-mele', '/traseu', '/fisa'};

CustomTransitionPage<void> _pagina(GoRouterState s, Widget ecran) => CustomTransitionPage(
  key: s.pageKey,
  child: ecran,
  transitionDuration: Tokeni.durMedium,
  reverseTransitionDuration: Tokeni.durMedium,
  transitionsBuilder: (context, a, _, child) => FadeTransition(
    opacity: CurvedAnimation(parent: a, curve: Tokeni.easeStandard),
    child: child,
  ),
);

final routerProvider = Provider<GoRouter>((ref) {
  final r = GoRouter(
    initialLocation: ref.watch(rutaInitialaProvider).requireValue,
    redirect: (context, s) =>
        _cuProfil.contains(s.matchedLocation) && ref.read(profilActivProvider) == null ? '/' : null,
    routes: [
      GoRoute(path: '/', pageBuilder: (c, s) => _pagina(s, const EcranAlegeProfil())),
      GoRoute(path: '/intro', pageBuilder: (c, s) => _pagina(s, const EcranIntro())),
      GoRoute(path: '/profil/nou', pageBuilder: (c, s) => _pagina(s, const EcranProfil())),
      GoRoute(
        path: '/profil/:id',
        pageBuilder: (c, s) => _pagina(s, EcranProfil(id: int.tryParse(s.pathParameters['id'] ?? ''))),
      ),
      GoRoute(path: '/acasa', pageBuilder: (c, s) => _pagina(s, const EcranAcasa())),
      GoRoute(path: '/setarile-mele', pageBuilder: (c, s) => _pagina(s, const EcranSetarileMele())),
      GoRoute(path: '/traseu', pageBuilder: (c, s) => _pagina(s, const EcranTraseu())),
      GoRoute(path: '/fisa', pageBuilder: (c, s) => _pagina(s, const EcranFisaZilei())),
      GoRoute(path: '/parinte', pageBuilder: (c, s) => _pagina(s, const EcranZonaParinte())),
    ],
  );
  ref.onDispose(r.dispose);
  return r;
});
