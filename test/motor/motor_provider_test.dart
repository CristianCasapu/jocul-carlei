import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/app/providers.dart';
import 'package:jocul_carlei/core/atingere/atingere_provider.dart';
import 'package:jocul_carlei/core/db/baza.dart';
import 'package:jocul_carlei/motor/motor_provider.dart';
import 'package:jocul_carlei/motor/motor_repo.dart';
import 'package:jocul_carlei/motor/set_zilnic_model.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late BazaJoc baza;
  late int carla;

  setUp(() async {
    baza = BazaJoc(NativeDatabase.memory());
    carla = await baza
        .into(baza.profiluri)
        .insert(
          ProfiluriCompanion.insert(
            nume: 'Carla',
            gen: 'fata',
            varstaDeclarata: 5,
            declaratLa: DateTime(2026, 12),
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

  ProviderContainer container(DateTime acum) =>
      ProviderContainer(overrides: [bazaProvider.overrideWithValue(baza), ceasProvider.overrideWithValue(() => acum)]);

  test('setul se construiește o dată și se păstrează toată ziua', () async {
    final c1 = container(DateTime(2026, 12, 17, 9));
    final s1 = await c1.read(setulZileiProvider(cheiaZilei(carla, DateTime(2026, 12, 17))).future);
    c1.dispose();
    await MotorRepo(baza).avanseaza(carla, '2026-12-17', 2);
    final c2 = container(DateTime(2026, 12, 17, 18));
    final s2 = await c2.read(setulZileiProvider(cheiaZilei(carla, DateTime(2026, 12, 17))).future);
    c2.dispose();
    expect(s2.itemi.map((i) => i.samanta), s1.itemi.map((i) => i.samanta));
    expect(s2.progres, 2);
    expect(s1.zi, '2026-12-17');
  });

  double mediaNivel(SetZilnic s) => s.itemi.map((i) => i.nivel).reduce((a, b) => a + b) / s.itemi.length;

  test('setul de ieri neterminat → azi P_t mai ușor', () async {
    // aceeași zi „azi” pe 25 de profiluri: cu și fără abandon ieri
    var cu = 0.0, fara = 0.0;
    for (var i = 0; i < 25; i++) {
      final id = await baza
          .into(baza.profiluri)
          .insert(
            ProfiluriCompanion.insert(
              nume: 'P$i',
              gen: 'baiat',
              varstaDeclarata: 6,
              declaratLa: DateTime(2026, 12),
              avatar: 'vulpita',
              culoare: 1,
              numeEducatoare: 'Ana',
              infatisareEducatoare: 'educatoare-1',
              setSunete: 'bule',
              ordine: i + 1,
            ),
          );
      final c = container(DateTime(2026, 12, 17, 9));
      fara += mediaNivel(await c.read(setulZileiProvider(cheiaZilei(id, DateTime(2026, 12, 17))).future));
      c.dispose();
      await (baza.delete(baza.seturiZilnice)..where((s) => s.profilId.equals(id))).go();
      await MotorRepo(baza).salveazaSet(
        SetZilnic(
          profilId: id,
          zi: '2026-12-16',
          temaId: 'craciun',
          itemi: const [ItemSet(abilitate: 'logica.forme', generator: 'forme', nivel: 0, samanta: 1)],
        ),
      );
      final c2 = container(DateTime(2026, 12, 17, 9));
      cu += mediaNivel(await c2.read(setulZileiProvider(cheiaZilei(id, DateTime(2026, 12, 17))).future));
      c2.dispose();
    }
    expect(cu, lessThan(fara));
  });

  test('ultima sesiune neterminată, de acum trei zile (vineri → luni) → azi P_t mai ușor', () async {
    // aceeași zi „azi” pe 25 de profiluri: cu și fără abandon ieri
    var cu = 0.0, fara = 0.0;
    for (var i = 0; i < 25; i++) {
      final id = await baza
          .into(baza.profiluri)
          .insert(
            ProfiluriCompanion.insert(
              nume: 'V$i',
              gen: 'baiat',
              varstaDeclarata: 6,
              declaratLa: DateTime(2026, 12),
              avatar: 'vulpita',
              culoare: 1,
              numeEducatoare: 'Ana',
              infatisareEducatoare: 'educatoare-1',
              setSunete: 'bule',
              ordine: i + 100,
            ),
          );
      final c = container(DateTime(2026, 12, 17, 9));
      fara += mediaNivel(await c.read(setulZileiProvider(cheiaZilei(id, DateTime(2026, 12, 17))).future));
      c.dispose();
      await (baza.delete(baza.seturiZilnice)..where((s) => s.profilId.equals(id))).go();
      await MotorRepo(baza).salveazaSet(
        SetZilnic(
          profilId: id,
          zi: '2026-12-14',
          temaId: 'craciun',
          itemi: const [ItemSet(abilitate: 'logica.forme', generator: 'forme', nivel: 0, samanta: 1)],
        ),
      );
      final c2 = container(DateTime(2026, 12, 17, 9));
      cu += mediaNivel(await c2.read(setulZileiProvider(cheiaZilei(id, DateTime(2026, 12, 17))).future));
      c2.dispose();
    }
    expect(cu, lessThan(fara));
  });
}
