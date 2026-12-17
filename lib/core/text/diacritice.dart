/// Româna se scrie cu ș/ț cu virgulă; formele cu sedilă (U+015E/F, U+0162/3) (din tastaturi vechi)
/// se transformă în forma corectă.
String normalizeazaDiacritice(String s) => s
    .replaceAll('\u015E', 'Ș')
    .replaceAll('\u015F', 'ș')
    .replaceAll('\u0162', 'Ț')
    .replaceAll('\u0163', 'ț');

const _faraDiac = {
  'ă': 'a', 'â': 'a', 'î': 'i', 'ș': 's', 'ț': 't',
  'á': 'a', 'é': 'e', 'í': 'i', 'ó': 'o', 'ú': 'u', 'ö': 'o', 'ü': 'u',
};

/// Litere mici, fără diacritice — pentru căutare.
String faraDiacritice(String s) => normalizeazaDiacritice(s)
    .toLowerCase()
    .split('')
    .map((c) => _faraDiac[c] ?? c)
    .join();

const lungimeMaximaNume = 20;

/// Normalizează, taie și comprimă spațiile, pune majusculă la început;
/// `null` dacă rămâne gol; maxim [lungimeMaximaNume] caractere.
String? curataNume(String s) {
  final t = normalizeazaDiacritice(s).trim().replaceAll(RegExp(r'\s+'), ' ');
  if (t.isEmpty) return null;
  final runes = t.runes.toList();
  final scurt = String.fromCharCodes(runes.take(lungimeMaximaNume)).trimRight();
  return scurt[0].toUpperCase() + scurt.substring(1);
}
