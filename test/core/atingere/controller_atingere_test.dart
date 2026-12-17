import 'package:flutter_test/flutter_test.dart';
import 'package:jocul_carlei/core/atingere/controller_atingere.dart';

void main() {
  final t0 = DateTime(2026, 12, 17, 10);
  DateTime t(int ms) => t0.add(Duration(milliseconds: ms));
  ControllerAtingere dubla() => ControllerAtingere(mod: ModAtingere.dubla, fereastra: const Duration(seconds: 4));

  group('mod dubla', () {
    test('primul tap rostește și armează', () {
      final c = dubla();
      expect(c.apasa('A', t0, vorbesteInca: false), const Rosteste('A'));
      expect(c.armat, 'A');
    });

    test('al doilea tap sub 450 ms e ignorat', () {
      final c = dubla()..apasa('A', t0, vorbesteInca: false);
      expect(c.apasa('A', t(300), vorbesteInca: false), const Ignora());
      expect(c.armat, 'A');
    });

    test('al doilea tap cât încă vorbește e ignorat', () {
      final c = dubla()..apasa('A', t0, vorbesteInca: false);
      expect(c.apasa('A', t(1000), vorbesteInca: true), const Ignora());
    });

    test('al doilea tap în fereastră, după rostire, activează', () {
      final c = dubla()..apasa('A', t0, vorbesteInca: false);
      expect(c.apasa('A', t(1000), vorbesteInca: false), const Activeaza('A'));
      expect(c.armat, isNull);
    });

    test('după fereastră, tapul re-armează', () {
      final c = dubla()..apasa('A', t0, vorbesteInca: false);
      expect(c.apasa('A', t(4100), vorbesteInca: false), const Rosteste('A'));
      expect(c.armat, 'A');
    });

    test('A apoi B: B armat, A nu se activează', () {
      final c = dubla()..apasa('A', t0, vorbesteInca: false);
      expect(c.apasa('B', t(1000), vorbesteInca: false), const Rosteste('B'));
      expect(c.armat, 'B');
      expect(c.apasa('A', t(2000), vorbesteInca: false), const Rosteste('A'));
    });

    test('alternarea rapidă A, B, A, B nu activează nimic', () {
      final c = dubla();
      final r = [for (var i = 0; i < 8; i++) c.apasa(i.isEven ? 'A' : 'B', t(i * 600), vorbesteInca: false)];
      expect(r.whereType<Activeaza>(), isEmpty);
    });

    test('fereastra se socotește de la sfârșitul rostirii', () {
      final c = ControllerAtingere(mod: ModAtingere.dubla, fereastra: const Duration(seconds: 3))
        ..apasa('A', t0, vorbesteInca: false);
      expect(c.timp(t(3500), vorbesteInca: true), isNull);
      expect(c.armat, 'A');
      c.sfarsitRostire(t(5000));
      expect(c.apasa('A', t(6000), vorbesteInca: false), const Activeaza('A'));
    });

    test('timp: dezarmează la capătul ferestrei', () {
      final c = dubla()..apasa('A', t0, vorbesteInca: false);
      expect(c.timp(t(3999)), isNull);
      expect(c.timp(t(4000)), const Dezarmeaza());
      expect(c.armat, isNull);
      expect(c.timp(t(5000)), isNull);
    });

    test('progres liniar 0 → 1', () {
      final c = dubla();
      expect(c.progres(t0), 0);
      c.apasa('A', t0, vorbesteInca: false);
      expect(c.progres(t0), 0);
      expect(c.progres(t(1000)), closeTo(.25, 1e-9));
      expect(c.progres(t(2000)), closeTo(.5, 1e-9));
      expect(c.progres(t(9000)), 1);
    });

    test('dezarmeaza() golește starea', () {
      final c = dubla()..apasa('A', t0, vorbesteInca: false);
      c.dezarmeaza();
      expect(c.armat, isNull);
    });
  });

  test('mod simpla: primul tap activează', () {
    final c = ControllerAtingere(mod: ModAtingere.simpla, fereastra: const Duration(seconds: 4));
    expect(c.apasa('A', t0, vorbesteInca: false), const Activeaza('A'));
    expect(c.armat, isNull);
  });

  test('mod simplaCuRostire: primul tap activează', () {
    final c = ControllerAtingere(mod: ModAtingere.simplaCuRostire, fereastra: const Duration(seconds: 3));
    expect(c.apasa('A', t0, vorbesteInca: true), const Activeaza('A'));
  });

  test('fereastra de 3 s se respectă', () {
    final c = ControllerAtingere(mod: ModAtingere.dubla, fereastra: const Duration(seconds: 3))
      ..apasa('A', t0, vorbesteInca: false);
    expect(c.apasa('A', t(3100), vorbesteInca: false), const Rosteste('A'));
  });
}
