import '../continut/obiecte.dart';
import '../core/text/gramatica.dart';
import '../motor/aleator.dart';

/// Un nivel de dificultate al unui generator: d pe scara θ, k = câte variante
/// are copilul (pentru ghicire în formula Elo; 1 = fără ghicire).
class Nivel {
  const Nivel(this.d, this.k);

  final double d;
  final int k;
}

/// Ce primește un generator în afară de nivel și sămânță.
class ContextFisa {
  const ContextFisa({required this.obiecte, required this.categoriiTema, required this.gen, required this.numeCopil});

  final List<Obiect> obiecte;

  /// Categoriile temei zilei; obiectele lor sunt preferate.
  final List<Categorie> categoriiTema;
  final Gen gen;
  final String numeCopil;
}

/// Descrierea declarativă a unei fișe (fără widgeturi): ce se arată, ce se
/// rostește, care e răspunsul. Ecranul o desenează separat.
abstract class Fisa {
  const Fisa({required this.generator, required this.nivel, required this.instructiune});

  final String generator;
  final int nivel;

  /// Ce rostește educatoarea la intrare (și la „Repetă”).
  final String instructiune;
}

abstract class GeneratorFisa<F extends Fisa> {
  String get id;
  List<Nivel> get niveluri;
  F genereaza(int nivel, Aleator a, ContextFisa c);
}

/// Un obiect, de preferință din tema zilei (de două ori din trei, când tema are obiecte).
Obiect alegeObiect(Aleator a, ContextFisa c, {bool numarabil = true, Iterable<Obiect> exclus = const []}) {
  final ex = {for (final o in exclus) o.id};
  final toate = c.obiecte.where((o) => (!numarabil || o.numarabil) && !ex.contains(o.id)).toList();
  final tema = toate.where((o) => c.categoriiTema.contains(o.categorie)).toList();
  final r = a.real();
  return a.alege(tema.isNotEmpty && r < 2 / 3 ? tema : toate);
}
