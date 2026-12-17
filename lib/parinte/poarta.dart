import 'dart:math';

/// Întrebarea porții pentru părinte: o adunare cu două numere de câte două
/// cifre, pe care un copil de grădiniță nu o poate rezolva.
class IntrebarePoarta {
  const IntrebarePoarta(this.a, this.b, this.variante);
  final int a, b;
  final List<int> variante;
  int get corect => a + b;
}

(int, int)? _ultima;

IntrebarePoarta genereazaPoarta(Random r) {
  int a, b;
  do {
    a = 11 + r.nextInt(39);
    b = 11 + r.nextInt(39);
  } while (_ultima == (a, b));
  _ultima = (a, b);
  final s = a + b;
  final distractori = [s - 1, s + 1, s - 10, s + 10, s - 11, s + 11]..shuffle(r);
  final variante = [s, ...distractori.take(3)]..shuffle(r);
  return IntrebarePoarta(a, b, variante);
}
