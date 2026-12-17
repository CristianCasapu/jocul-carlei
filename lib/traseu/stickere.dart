import '../continut/obiecte.dart';
import '../motor/aleator.dart';
import '../ui/personaje.dart';

/// Ordinea în care un copil primește stickerele: întâi personajele, apoi obiectele;
/// amestecate o dată pe profil, ca frații să nu primească același șir.
List<String> ordineStickere(int profilId, List<Obiect> obiecte) => [
  ...Aleator(profilId).amesteca(avatare.keys),
  ...Aleator(profilId + 7919).amesteca(obiecte.map((o) => o.id)),
];

/// Următorul sticker neprimit; după ce le are pe toate, o ia de la capăt.
String stickerNou(int profilId, List<Obiect> obiecte, List<String> primite) {
  final ordine = ordineStickere(profilId, obiecte);
  final p = primite.toSet();
  return ordine.firstWhere((s) => !p.contains(s), orElse: () => ordine[primite.length % ordine.length]);
}

String fisierSticker(String id) => avatare.containsKey(id) ? 'assets/personaje/$id.svg' : 'assets/obiecte/$id.svg';
