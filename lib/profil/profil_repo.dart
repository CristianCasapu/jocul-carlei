import 'package:drift/drift.dart';

import '../core/db/baza.dart';
import '../core/text/diacritice.dart';

const maximProfiluri = 6;

class LimitaProfiluri implements Exception {
  const LimitaProfiluri();
  @override
  String toString() => 'Cel mult $maximProfiluri profiluri.';
}

class NumeInvalid implements Exception {
  const NumeInvalid();
}

class ProfilRepo {
  ProfilRepo(this._baza);
  final BazaJoc _baza;

  Stream<List<Profil>> toate() => (_baza.select(_baza.profiluri)
        ..orderBy([(t) => OrderingTerm(expression: t.ordine), (t) => OrderingTerm(expression: t.id)]))
      .watch();

  Future<Profil?> unul(int id) =>
      (_baza.select(_baza.profiluri)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<int> creeaza(ProfiluriCompanion p) => _baza.transaction(() async {
        final nume = curataNume(p.nume.value);
        if (nume == null) throw const NumeInvalid();
        final numar = _baza.profiluri.id.count();
        final cate = await (_baza.selectOnly(_baza.profiluri)..addColumns([numar]))
            .map((r) => r.read(numar)!)
            .getSingle();
        if (cate >= maximProfiluri) throw const LimitaProfiluri();
        return _baza.into(_baza.profiluri).insert(
            p.copyWith(nume: Value(nume), ordine: Value(cate)));
      });

  Future<void> actualizeaza(Profil p) async {
    final nume = curataNume(p.nume);
    if (nume == null) throw const NumeInvalid();
    await _baza.update(_baza.profiluri).replace(p.copyWith(nume: nume));
  }

  Future<void> sterge(int id) =>
      (_baza.delete(_baza.profiluri)..where((t) => t.id.equals(id))).go();
}
