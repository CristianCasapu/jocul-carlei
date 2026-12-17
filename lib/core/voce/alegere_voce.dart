/// Marcaje din numele vocilor Google despre care se știe că sunt feminine.
const marcajeFeminine = ['vfv', 'female', 'femeie'];

bool _eRomana(Map<String, String> v) {
  final l = (v['locale'] ?? '').toLowerCase().replaceAll('_', '-');
  return l == 'ro-ro' || l == 'ro';
}

/// Alege vocea românească: întâi locală (fără rețea), apoi feminină,
/// altfel prima românească; `null` dacă nu există română.
Map<String, String>? alegeVoceFeminina(List<Map<String, String>> voci,
    {List<String> marcaje = marcajeFeminine}) {
  final ro = voci.where(_eRomana).toList();
  if (ro.isEmpty) return null;
  int scor(Map<String, String> v) {
    final nume = (v['name'] ?? '').toLowerCase();
    final locala = v['network_required'] != '1' && !nume.contains('network');
    final feminina = v['gender']?.toLowerCase() == 'female' ||
        marcaje.any((m) => nume.contains(m));
    return (locala ? 2 : 0) + (feminina ? 1 : 0);
  }

  var best = ro.first;
  for (final v in ro) {
    if (scor(v) > scor(best)) best = v;
  }
  return best;
}
