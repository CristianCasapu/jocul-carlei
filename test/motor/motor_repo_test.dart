import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/core/db/baza.dart';
import 'package:jocul_carlei/motor/abilitati.dart';
import 'package:jocul_carlei/motor/motor_repo.dart';
import 'package:jocul_carlei/motor/set_zilnic_model.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late BazaJoc baza;
  late MotorRepo repo;
  late int carla;

  setUp(() async {
    baza = BazaJoc(NativeDatabase.memory());
    repo = MotorRepo(baza);
    carla = await baza
        .into(baza.profiluri)
        .insert(
          ProfiluriCompanion.insert(
            nume: 'Carla',
            gen: 'fata',
            varstaDeclarata: 5,
            declaratLa: DateTime(2026),
            avatar: 'vulpita',
            culoare: 1,
            numeEducatoare: 'Ana',
            infatisareEducatoare: 'educatoare-1',
            setSunete: 'bule',
            ordine: 0,
          ),
        );
  });
  tearDown(() => baza.close());

  SetZilnic set(String zi) => SetZilnic(
    profilId: carla,
    zi: zi,
    temaId: 'iarna',
    itemi: const [
      ItemSet(abilitate: 'numere.numarare', generator: 'numara', nivel: 2, samanta: 11),
      ItemSet(abilitate: 'logica.forme', generator: 'forme', nivel: 0, samanta: 12),
    ],
  );

  test('stările se salvează și se citesc', () async {
    await repo.salveazaStare(
      carla,
      StareAbilitate(id: 'logica.forme', theta: 0.7, n: 3, cutie: 2, ultimaData: DateTime(2026, 12, 17)),
    );
    final s = (await repo.stari(carla))['logica.forme']!;
    expect(s.theta, 0.7);
    expect(s.n, 3);
    expect(s.cutie, 2);
    expect(s.ultimaData, DateTime(2026, 12, 17));
  });

  test('setul zilei: salvat, citit identic, progresul nu scade', () async {
    await repo.salveazaSet(set('2026-12-17'));
    final s = (await repo.setul(carla, '2026-12-17'))!;
    expect(s.itemi.length, 2);
    expect(s.itemi[1].generator, 'forme');
    expect(s.itemi[0].samanta, 11);
    await repo.avanseaza(carla, '2026-12-17', 2);
    await repo.avanseaza(carla, '2026-12-17', 1);
    expect((await repo.setul(carla, '2026-12-17'))!.progres, 2);
    expect(await repo.setul(carla, '2026-12-18'), isNull);
  });

  test('ultimul set dinainte de o zi', () async {
    await repo.salveazaSet(set('2026-12-15'));
    await repo.salveazaSet(set('2026-12-16'));
    expect((await repo.ultimulSetInainte(carla, '2026-12-17'))!.zi, '2026-12-16');
    expect(await repo.ultimulSetInainte(carla, '2026-12-15'), isNull);
  });

  test('autoevaluarea și stickerul se notează', () async {
    await repo.salveazaSet(set('2026-12-17'));
    await repo.autoevaluare(carla, '2026-12-17', 2);
    await repo.daSticker(carla, '2026-12-17', 'urs');
    final s = (await repo.setul(carla, '2026-12-17'))!;
    expect(s.autoevaluare, 2);
    expect(s.stickerId, 'urs');
    expect(await repo.stickere(carla).first, ['urs']);
  });

  test('ștergerea profilului șterge în cascadă', () async {
    await repo.salveazaSet(set('2026-12-17'));
    await repo.salveazaStare(carla, const StareAbilitate(id: 'logica.forme', theta: 0));
    await (baza.delete(baza.profiluri)..where((p) => p.id.equals(carla))).go();
    expect(await baza.select(baza.seturiZilnice).get(), isEmpty);
    expect(await baza.select(baza.stariAbilitati).get(), isEmpty);
  });
}
