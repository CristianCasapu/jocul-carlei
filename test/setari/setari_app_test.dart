import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/core/atingere/controller_atingere.dart';
import 'package:jocul_carlei/core/db/baza.dart';
import 'package:jocul_carlei/setari/setari_app.dart';

void main() {
  test('implicit: două atingeri, 4 s, viteză 0,45, ton 1,05', () {
    const s = SetariApp();
    expect(s.modAtingere, ModAtingere.dubla);
    expect(s.fereastra, const Duration(seconds: 4));
    expect(s.voceViteza, .45);
    expect(s.voceTon, 1.05);
  });

  test('se salvează și se recitesc din baza de date', () async {
    final baza = BazaJoc(NativeDatabase.memory());
    final repo = SetariRepo(baza);
    expect((await repo.citeste()).modAtingere, ModAtingere.dubla);
    await repo.scrie(
      const SetariApp(modAtingere: ModAtingere.simpla, fereastraMs: 3000, voceId: 'ro-x', voceViteza: .5),
    );
    final s = await repo.citeste();
    expect(s.modAtingere, ModAtingere.simpla);
    expect(s.fereastraMs, 3000);
    expect(s.voceId, 'ro-x');
    expect(s.voceViteza, .5);
    await baza.close();
  });

  test('valori stricate → implicite', () {
    final s = SetariApp.dinChei({'atingere.mod': '"xyz"', 'atingere.fereastraMs': '999', 'voce.ton': 'nu-e-json'});
    expect(s.modAtingere, ModAtingere.dubla);
    expect(s.fereastraMs, 4000);
    expect(s.voceTon, 1.05);
  });
}
