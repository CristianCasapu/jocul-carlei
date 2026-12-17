import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/providers.dart';
import '../core/db/baza.dart';
import 'abilitati.dart';
import 'set_zilnic_model.dart';

/// Tot ce ține motorul zilei în bază: stări pe abilitate, răspunsuri, seturi, stickere.
class MotorRepo {
  MotorRepo(this._b);

  final BazaJoc _b;

  Future<Map<String, StareAbilitate>> stari(int profilId) async {
    final r = await (_b.select(_b.stariAbilitati)..where((s) => s.profilId.equals(profilId))).get();
    return {
      for (final s in r)
        s.abilitate: StareAbilitate(
          id: s.abilitate,
          theta: s.theta,
          n: s.n,
          ultimaData: s.ultimaData,
          cutie: s.cutie,
          scadenta: s.scadenta,
        ),
    };
  }

  Future<void> salveazaStare(int profilId, StareAbilitate s) => _b
      .into(_b.stariAbilitati)
      .insertOnConflictUpdate(
        StariAbilitatiCompanion.insert(
          profilId: profilId,
          abilitate: s.id,
          theta: s.theta,
          n: Value(s.n),
          ultimaData: Value(s.ultimaData),
          cutie: Value(s.cutie),
          scadenta: Value(s.scadenta),
        ),
      );

  Future<void> salveazaRaspuns({
    required int profilId,
    required String abilitate,
    required String generator,
    required int nivel,
    required double d,
    required double scor,
    required int ajutoare,
    required bool filtrat,
    required DateTime la,
  }) => _b
      .into(_b.raspunsuri)
      .insert(
        RaspunsuriCompanion.insert(
          profilId: profilId,
          abilitate: abilitate,
          generator: generator,
          nivel: nivel,
          d: d,
          scor: scor,
          ajutoare: ajutoare,
          filtrat: filtrat,
          la: la,
        ),
      );

  SetZilnic _set(SeturiZilniceData r) => SetZilnic(
    profilId: r.profilId,
    zi: r.zi,
    temaId: r.temaId,
    itemi: SetZilnic.itemiDinJson(r.itemi),
    progres: r.progres,
    autoevaluare: r.autoevaluare,
    stickerId: r.stickerId,
  );

  Future<SetZilnic?> setul(int profilId, String zi) async {
    final r = await (_b.select(
      _b.seturiZilnice,
    )..where((s) => s.profilId.equals(profilId) & s.zi.equals(zi))).getSingleOrNull();
    return r == null ? null : _set(r);
  }

  Future<SetZilnic?> ultimulSetInainte(int profilId, String zi) async {
    final r =
        await (_b.select(_b.seturiZilnice)
              ..where((s) => s.profilId.equals(profilId) & s.zi.isSmallerThanValue(zi))
              ..orderBy([(s) => OrderingTerm.desc(s.zi)])
              ..limit(1))
            .getSingleOrNull();
    return r == null ? null : _set(r);
  }

  Future<void> salveazaSet(SetZilnic s) => _b
      .into(_b.seturiZilnice)
      .insertOnConflictUpdate(
        SeturiZilniceCompanion.insert(
          profilId: s.profilId,
          zi: s.zi,
          temaId: s.temaId,
          itemi: SetZilnic.itemiInJson(s.itemi),
          progres: Value(s.progres),
          autoevaluare: Value(s.autoevaluare),
          stickerId: Value(s.stickerId),
        ),
      );

  /// Mută progresul înainte; niciodată înapoi.
  Future<void> avanseaza(int profilId, String zi, int progres) => _b.customUpdate(
    'UPDATE seturi_zilnice SET progres = MAX(progres, ?) WHERE profil_id = ? AND zi = ?',
    variables: [Variable.withInt(progres), Variable.withInt(profilId), Variable.withString(zi)],
    updates: {_b.seturiZilnice},
  );

  Future<void> autoevaluare(int profilId, String zi, int fata) =>
      (_b.update(_b.seturiZilnice)..where((s) => s.profilId.equals(profilId) & s.zi.equals(zi))).write(
        SeturiZilniceCompanion(autoevaluare: Value(fata)),
      );

  Future<void> daSticker(int profilId, String zi, String stickerId) => _b.transaction(() async {
    await (_b.update(_b.seturiZilnice)..where((s) => s.profilId.equals(profilId) & s.zi.equals(zi))).write(
      SeturiZilniceCompanion(stickerId: Value(stickerId)),
    );
    await _b
        .into(_b.stickere)
        .insert(
          StickereCompanion.insert(profilId: profilId, stickerId: stickerId, obtinutLa: DateTime.now()),
          mode: InsertMode.insertOrIgnore,
        );
  });

  Stream<List<String>> stickere(int profilId) =>
      (_b.select(_b.stickere)
            ..where((s) => s.profilId.equals(profilId))
            ..orderBy([(s) => OrderingTerm.asc(s.obtinutLa)]))
          .map((s) => s.stickerId)
          .watch();
}

final motorRepoProvider = Provider<MotorRepo>((ref) => MotorRepo(ref.watch(bazaProvider)));
