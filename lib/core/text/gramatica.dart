import 'dart:math';

enum Gen {
  baiat('baiat'),
  fata('fata');

  const Gen(this.text);
  final String text;

  static Gen dinText(String s) => s == 'fata' ? Gen.fata : Gen.baiat;
}

enum GenGramatical { masculin, feminin, neutru }

String acord(Gen g, {required String m, required String f}) => g == Gen.fata ? f : m;

const _numere = [
  'zero',
  'un',
  'doi',
  'trei',
  'patru',
  'cinci',
  'șase',
  'șapte',
  'opt',
  'nouă',
  'zece',
  'unsprezece',
  'doisprezece',
  'treisprezece',
  'paisprezece',
  'cincisprezece',
  'șaisprezece',
  'șaptesprezece',
  'optsprezece',
  'nouăsprezece',
  'douăzeci',
];

/// Numeralul cardinal 0–20, acordat cu substantivul care urmează
/// („un măr”, „o pară”, „două mere”, „douăsprezece pere”).
String numarInLitere(int n, {GenGramatical gen = GenGramatical.masculin}) {
  if (n < 0 || n > 20) throw RangeError.range(n, 0, 20, 'n');
  final f = gen != GenGramatical.masculin;
  if (n == 1 && gen == GenGramatical.feminin) return 'o';
  if (n == 2 && f) return 'două';
  if (n == 12 && f) return 'douăsprezece';
  return _numere[n];
}

/// Întrebarea de cantitate acordată cu genul pluralului: „Câți urși”, „Câte mere”.
String cate(GenGramatical g) => g == GenGramatical.masculin ? 'Câți' : 'Câte';

/// Laude centrate pe efort, nu pe talent.
List<String> laude(Gen g) {
  String a(String m, String f) => acord(g, m: m, f: f);
  return [
    'Ești foarte ${a('harnic', 'harnică')}!',
    'Ai lucrat cu mare grijă!',
    'Bravo, nu te-ai lăsat!',
    'Ai încercat și ai reușit!',
    'Ce ${a('atent', 'atentă')} ai fost!',
    'Ai muncit frumos!',
    'Văd că te-ai străduit!',
    'Ești ${a('răbdător', 'răbdătoare')} și ${a('curajos', 'curajoasă')}!',
    'Așa se face, pas cu pas!',
    'Ai gândit bine!',
    'Felicitări pentru efort!',
    'Ai fost ${a('concentrat', 'concentrată')} până la capăt!',
    'Bună treabă, ai încercat din nou!',
    'Sunt mândră de cât te-ai străduit!',
  ];
}

String laudaAleatoare(Gen g, Random r) {
  final l = laude(g);
  return l[r.nextInt(l.length)];
}

/// „mulți brazi”, dar „multe mere” (feminin și neutru au același plural).
String multe(GenGramatical g) => g == GenGramatical.masculin ? 'mulți' : 'multe';

/// „puțini brazi”, dar „puține mere”.
String putine(GenGramatical g) => g == GenGramatical.masculin ? 'puțini' : 'puține';

/// „tot atâția brazi”, dar „tot atâtea mere”.
String atatea(GenGramatical g) => g == GenGramatical.masculin ? 'atâția' : 'atâtea';
