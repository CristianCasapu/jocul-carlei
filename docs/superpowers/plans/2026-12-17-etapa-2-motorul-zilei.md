# Etapa 2 — Motorul zilei și primele fișe — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Copilul apasă „Fișele zilei” și primește un set zilnic adaptiv (traseu cu stații, fișele 1, 3, 6, 7, 10, 12, 14, scara de sprijin, autoevaluare, sticker), iar fiecare răspuns își actualizează nivelul pe abilitate.

**Architecture:** Motor pur Dart în `lib/motor` (aleator cu sămânță, graf de abilități, Elo, Leitner, construirea setului, calendar), generatoare pure în `lib/fise/<gen>/generator.dart` care întorc descrieri declarative, ecrane separate în `lib/fise/<gen>/ecran.dart` plus o carcasă comună. Starea persistă în drift (schema v2, migrare care păstrează profilurile). Obiectele ilustrate vin dintr-un catalog JSON cu metadate gramaticale.

**Tech Stack:** Flutter 3.50.3, Dart ^3.14, material_ui, Riverpod 3, go_router, drift (+make-migrations), flutter_svg, flutter_tts (prin `Voce`), Recraft (stil `b5768add-b240-4ea9-89da-560787a16d71`), resvg-py pentru unelte.

**Spec:** `docs/superpowers/specs/2026-12-16-jocul-carlei-design.md` (§6.6, §6.7, §7.1, §7.2, §8, §15 etapa 2)

## Global Constraints

- Texte în română cu ș/ț cu virgulă (`bash tool/check_sedila.sh` → „Diacritice OK”); numerele rostite în litere, cu acord („doi pești”, „două mere”) prin `numarInLitere`.
- Tabletă peisaj 1280×800 dp; ținte 128–160 dp; cel mult 4–6 alegeri pe ecran; nimic interactiv în ultimii 28 dp de la margine; trebuie să încapă și la 1024×600.
- În interiorul activităților atingerea e simplă; dubla atingere doar pentru navigare (`ButonMare` armabil).
- Laude centrate pe efort, fără „greșit”; fiecare fișă se termină cu succes.
- Elo (spec §7.1): P = 1/k + (1−1/k)·σ(θ−d); θ += K·(scor − P); K = max(0,2; 1/(1+0,05·n)) + min(0,3; zile_pauză/30); greșelile (scor < P) cu factor 0,6; scor 1,0 / 0,7 / 0,4 / 0,0 după 0 / 1 / 2 / ≥3 ajutoare; timpul nu penalizează.
- Țintă P_t ~ N(0,80; 0,07) limitată la [0,65; 0,95]; nivelul ales are |P − P_t| minim, tragere la sorți între primii trei.
- Recapitulare Leitner 1–2–4–7–14 zile.
- Mărimea setului: 3 ani 4–5 itemi, 4 ani 5–6, 5 ani 6–8, 6 ani (și 7) 8–10. Încălzire ușoară, ~25% recapitulare, ~60% nou la frontieră, final ușor; cel mult doi itemi la rând din același domeniu.
- Set determinist (sămânță = profil + dată) și același toată ziua; reluare de unde a rămas.
- Filtre de zgomot: atingeri înainte de terminarea instrucțiunii, ≥3 atingeri/s, „toate variantele pe rând” → nu actualizează θ. Abandonul nu e greșeală.
- Nicio migrare nu șterge date ale copilului; schema versionată în `drift_schemas/`, test de migrare.
- Formatare 120 de coloane; `flutter analyze` curat; teste înainte de commit; emulator `vr_tab10` înainte de merge.

## Review Focus

1. Setul pornit la 23:58 și continuat după miezul nopții → setul nou e al zilei noi, cel vechi neterminat contează ca abandon (Task 8: test `setul de ieri neterminat → azi P_t mai ușor`).
2. Aplicația omorâtă în mijlocul unei fișe → la redeschidere, aceeași stație și exact aceeași fișă (sămânța e stocată) (Task 8: `reia aceeași fișă după repornire`).
3. Copilul atinge toate variantele la rând sau foarte repede → θ nu se schimbă, dar fișa tot se termină cu succes (Task 7: `toate variantele pe rând nu actualizează θ`).
4. Orice nivel × 300 de semințe → răspuns unic, variante fără dubluri, obiecte fără suprapunere în zona de joc (Task 4–6: testele `proprietăți pe 300 de semințe`).
5. Doi copii în aceeași zi → seturi diferite; același copil, aceeași zi → set identic (Task 8).

---

### Task 2.1: Catalogul de obiecte ilustrate

**Files:**
- Create: `design/obiecte/*.svg` (originale Recraft), `assets/obiecte/*.svg` (curățate), `assets/obiecte/LICENSE`, `assets/data/obiecte.json`, `tool/importa_obiecte.py`, `lib/continut/obiecte.dart`
- Modify: `pubspec.yaml` (asset `assets/obiecte/`), `lib/core/text/gramatica.dart`
- Test: `test/continut/obiecte_test.dart`, `test/core/text/gramatica_test.dart`

**Interfaces:**
- Produces: `enum Categorie { fructe, legume, animaleDomestice, animaleSalbatice, vehicule, natura, iarna }`; `class Obiect { String id; String singular; String plural; GenGramatical gen; Categorie categorie; String get svg => 'assets/obiecte/$id.svg'; }`; `Future<List<Obiect>> incarcaObiecte(AssetBundle b)`; `final obiecteProvider = FutureProvider<List<Obiect>>`; `String cate(GenGramatical g)` („Câți” / „Câte”); `String cantitate(int n, Obiect o)` („un măr”, „o pară”, „trei mere”).

- [ ] **Step 1:** Generează cu Recraft (`input_style_id` din `design/personaje/STIL.md`, „single object only, centered, no text”) 30 de obiecte: fructe (măr, pară, banană, cireașă, portocală), legume (morcov, roșie, ardei, castravete), animale domestice (pisică, cățel, vacă, găină, rață, porc), animale sălbatice (urs, vulpe, iepure, arici, bufniță), vehicule (mașină, autobuz, tren, avion, bicicletă, vapor), natură (floare, copac, frunză), iarnă (clopoțel). Cost estimat 120 de credite; notează în `STIL.md`.
- [ ] **Step 2:** `tool/importa_obiecte.py`: scoate `<metadata>` și dreptunghiul alb de fundal (aceeași expresie ca în `tool/gen_icon.py`), decupează viewBox-ul la conținut (resvg bbox), scrie în `assets/obiecte/`. Verifică vizual o foaie de contact PNG cu toate 30.
- [ ] **Step 3: Testele**

```dart
test('fiecare obiect are fișier, plural și o categorie cu ≥3 obiecte', () async { ... expect(File(o.svg).existsSync(), isTrue); ... });
test('cantitate acordă numeralul', () {
  expect(cantitate(1, mar), 'un măr'); expect(cantitate(1, para), 'o pară');
  expect(cantitate(2, mar), 'două mere'); expect(cantitate(3, urs), 'trei urși');
});
test('cate', () { expect(cate(GenGramatical.masculin), 'Câți'); expect(cate(GenGramatical.neutru), 'Câte'); });
```

- [ ] **Step 4:** Rulează (RED), implementează (`cantitate` folosește `numarInLitere(n, gen: o.gen)` + singular la 1, plural altfel; neutrul la 1 e „un”), rulează (GREEN), commit „Catalogul de obiecte pentru fișe”.

### Task 2.2: Aleator cu sămânță, graf de abilități, Elo, Leitner

**Files:**
- Create: `lib/motor/aleator.dart`, `lib/motor/abilitati.dart`, `lib/motor/elo.dart`, `lib/motor/leitner.dart`
- Test: `test/motor/aleator_test.dart`, `test/motor/elo_test.dart`, `test/motor/leitner_test.dart`, `test/motor/abilitati_test.dart`

**Interfaces:**
- Produces:
  - `class Aleator { Aleator(int samanta); int intreg(int max); int intre(int min, int max); double real(); double normal(double medie, double sd); T alege<T>(List<T> l); List<T> amesteca<T>(List<T> l); Aleator copil(String eticheta); }` — PRNG propriu (splitmix64/xorshift pe 32 de biți, nu `dart:math Random`), stabil pe toate platformele; `int samantaZi(int profilId, DateTime zi)` (hash FNV-1a pe `"$profilId|yyyy-mm-dd"`).
  - `enum Domeniu { numere, litere, logica, grafisme, lumea, colorat }` (ordinea = indicele culorii `Tokeni.accent`).
  - `class Abilitate { String id; Domeniu domeniu; String generator; List<String> cere; double theta0(int varsta); }` și `const abilitati = <Abilitate>[...]` cu: `numere.numarare` (gen. `numara`), `numere.comparare` (cere numarare, gen. `compara`), `logica.forme` (`forme`), `logica.culori` (`culori`), `logica.intrus` (`intrus`), `logica.perechi` (`perechi`), `grafisme.labirint` (`labirint`).
  - `double probabilitate(double theta, double d, int k)`; `double scorDinAjutoare(int ajutoare)`; `double factorK(int n, int zilePauza)`; `double actualizeaza(double theta, double d, int k, double scor, int n, int zilePauza)`.
  - `int urmatoareaCutie(int cutie, bool reusit)` (1..5; reușit → +1 max 5; altfel 1); `DateTime scadenta(DateTime ultima, int cutie)` (zile 1, 2, 4, 7, 14).

- [ ] **Step 1: Testele**

```dart
test('aceeași sămânță → același șir; sămânțe diferite → șiruri diferite', ...);
test('samantaZi diferă între profiluri și între zile, nu și între ore', ...);
test('probabilitate: θ=d, k=4 → 0,625; k=0 (răspuns liber) → σ', () {
  expect(probabilitate(0, 0, 4), closeTo(0.625, 1e-9)); expect(probabilitate(1, 0, 1), closeTo(0.7311, 1e-4));
});
test('scorDinAjutoare 0..3+ → 1,0 0,7 0,4 0,0', ...);
test('factorK: n=0 → 1,0; n=100 → 0,2; pauză 30 de zile adaugă 0,3', ...);
test('greșeala mișcă θ cu 0,6 din pasul reușitei echivalente', () {
  final sus = actualizeaza(0, 0, 4, 1.0, 50, 0) - 0, jos = 0 - actualizeaza(0, 0, 4, 0.25, 50, 0);
  // P=0,625: reușita +K·0,375; scorul 0,25 −K·0,375·0,6
  expect(jos / sus, closeTo(0.6, 1e-9));
});
test('Leitner: 1→2→3→4→5→5; greșeala → 1; scadențele 1/2/4/7/14 zile', ...);
test('graful: fiecare `cere` există, fără cicluri, fiecare generator e unul din cele 7', ...);
```

`theta0(varsta)`: 3 → −1,0; 4 → −0,3; 5 → 0,4; 6 → 1,0; 7 → 1,4 (calibrare manuală, valori de pornire).
- [ ] **Step 2:** RED → implementare → GREEN; commit „Motorul: aleator, abilități, Elo, Leitner”.

### Task 2.3: Schema v2 și depozitul motorului

**Files:**
- Modify: `lib/core/db/tabele.dart`, `lib/core/db/baza.dart`, `drift_schemas/` (dump v2), `test/core/db/` (migrare)
- Create: `lib/motor/motor_repo.dart`
- Test: `test/core/db/migrari_test.dart` (extins), `test/motor/motor_repo_test.dart`

**Interfaces:**
- Produces: tabelele
  - `StariAbilitati` (profilId FK cascade, abilitate, theta real, n int, ultimaData dateTime?, cutie int default 1, scadenta dateTime?; PK {profilId, abilitate})
  - `Raspunsuri` (id, profilId FK, abilitate, generator, nivel int, d real, scor real, ajutoare int, filtrat bool, la dateTime)
  - `SeturiZilnice` (profilId FK, zi text `yyyy-mm-dd`, itemi text JSON, progres int default 0, autoevaluare int?, stickerId text?; PK {profilId, zi})
  - `Stickere` (profilId FK, stickerId, obtinutLa; PK {profilId, stickerId})
- `class MotorRepo { Future<Map<String, StareAbilitate>> stari(int profilId); Future<void> salveazaRaspuns(...); Future<SetZilnic?> setul(int profilId, String zi); Future<SetZilnic?> ultimulSetInainte(int profilId, String zi); Future<void> salveazaSet(SetZilnic s); Future<void> avanseaza(int profilId, String zi, int progres); Future<void> autoevaluare(int profilId, String zi, int fata); Future<void> daSticker(int profilId, String zi, String stickerId); Stream<List<String>> stickere(int profilId); }`; `motorRepoProvider`.

- [ ] **Step 1:** Teste: migrare v1→v2 păstrează profilurile și setările (SchemaVerifier, ca în `migrari_test` existent); ștergerea profilului șterge în cascadă stările lui; `setul` întoarce exact ce s-a salvat; `avanseaza` nu scade progresul.
- [ ] **Step 2:** RED → `schemaVersion = 2`, `onUpgrade: m.createTable(...)` pentru cele 4 tabele (pas `from1To2` generat cu `dart run drift_dev make-migrations`) → GREEN; commit „Baza v2: stări, răspunsuri, seturi, stickere”.

### Task 2.4: Contractul fișelor și generatoarele de numere (1, 3)

**Files:**
- Create: `lib/fise/fisa.dart`, `lib/fise/numara/generator.dart`, `lib/fise/compara/generator.dart`, `lib/fise/asezare.dart`
- Test: `test/fise/numara_test.dart`, `test/fise/compara_test.dart`, `test/fise/asezare_test.dart`

**Interfaces:**
- Produces:
  - `class Nivel { double d; int k; }` (k = numărul de variante, pentru P)
  - `abstract class Fisa { String generator; int nivel; String instructiune; }` (descriere declarativă, fără widgeturi)
  - `abstract class GeneratorFisa<F extends Fisa> { String get id; List<Nivel> get niveluri; F genereaza(int nivel, Aleator a, ContextFisa c); }` cu `class ContextFisa { List<Obiect> obiecte; Tema tema; Gen gen; String numeCopil; }`
  - `List<Offset> aseaza(int n, Size zona, double diametru, Aleator a, {bool grupat})` — poziții fără suprapunere (încercări aleatoare, apoi grilă de rezervă).
  - `FisaNumara { Obiect obiect; int n; List<Offset> pozitii; List<int> variante; }` — niveluri: 1–3 grupat 2 variante (d −2,0), 1–3 împrăștiat 3 var. (−1,4), 1–5 grupat 3 var. (−0,8), 1–5 împrăștiat 3 var. (−0,2), 1–10 3 var. (0,6), 1–10 4 var. (1,1), 1–20 4 var. (1,8). Instrucțiune: `'${cate(o.gen)} ${o.plural} vezi? Atinge cifra potrivită.'`.
  - `FisaCompara { Obiect obiect; int stanga; int dreapta; Intrebare intrebare /* maiMulte, maiPutine, totAtatea */; }` — niveluri: diferență ≥3 până la 5, „mai multe” (−1,5); dif. ≥3, „mai puține” (−0,9); dif. 2 până la 7 (−0,2); dif. 1 până la 10 (0,6); „tot atâtea” printre 3 grupuri până la 8 (1,2). Răspuns: latura corectă (`int corect` = 0/1/2).
- [ ] **Step 1: Testele**

```dart
test('aceeași sămânță și nivel → aceeași fișă', ...);
test('proprietăți pe 300 de semințe × fiecare nivel', () {
  // numara: n în interval, variantele conțin n o singură dată, fără dubluri, toate ≥1, pozițiile nu se suprapun (distanța ≥ diametru) și încap în zonă
  // compara: grupurile respectă diferența nivelului; la maiMulte/maiPutine latura corectă e unică; la totAtatea exact două grupuri egale
});
test('instrucțiunea acordă: „Câți urși vezi?”, „Câte mere vezi?”', ...);
test('aseaza: 20 de obiecte de 96 în 900×420 fără suprapuneri', ...);
```

- [ ] **Step 2:** RED → implementare → GREEN; commit „Fișele 1 și 3: generatoare”.

### Task 2.5: Generatoarele de logică (6, 7, 10, 12)

**Files:**
- Create: `lib/fise/forme/generator.dart`, `lib/fise/culori/generator.dart`, `lib/fise/intrus/generator.dart`, `lib/fise/perechi/generator.dart`
- Test: câte un fișier în `test/fise/`

**Interfaces:**
- Produces:
  - `enum Forma { cerc, patrat, triunghi, dreptunghi }`; `class CuloareJoc { String nume; Color c; GenGramatical? ... }` cu 6 culori: roșu, galben, albastru, verde, portocaliu, mov (nume la feminin pentru „bulina roșie”).
  - `FisaForme { Forma tinta; List<ElementForma> elemente; }` cu `ElementForma { Forma f; CuloareJoc c; bool mare; }` — niveluri: cerc printre 2 forme (−1,8), 3 forme cerc/pătrat/triunghi (−1,0), 4 forme cu dreptunghi (−0,2), 2 criterii formă+culoare („triunghiul galben”) (0,6), 2 criterii formă+mărime (1,2). Exact un element corespunde țintei.
  - `FisaCulori { CuloareJoc tinta; List<CuloareJoc> buline; Obiect? obiect; }` — niveluri: 2 culori (−2,0), 3 (−1,2), 4 (−0,5), 6 (0,3), apropiate (portocaliu/roșu, albastru/mov) 4 (0,8). Instrucțiune „Atinge bulina roșie.”
  - `FisaIntrus { List<Obiect> elemente; int intrus; String motiv; }` — niveluri: 3 obiecte categorii depărtate (animal vs vehicul) (−1,5), 4 depărtate (−0,8), 4 apropiate (fruct vs legumă, domestic vs sălbatic) (0,2), 5 apropiate (0,9). Laudă cu motivul: „Vaporul nu e un fruct.”
  - `FisaPerechi { List<Obiect> obiecte; bool umbre; List<int> ordineDreapta; }` — niveluri: 2 perechi identice (−1,6), 3 identice (−0,9), 3 cu umbra (−0,2), 4 cu umbra (0,5), 6 cu umbra (1,2). Atingere-atingere: stânga apoi dreapta.
- [ ] **Step 1:** Teste cu sămânță și proprietăți pe 300 de semințe: răspuns unic (o singură formă-țintă, un singur intrus pe criteriul categoriei, perechile o bijecție, ordinea din dreapta ≠ cea din stânga când n ≥ 2), fără obiecte repetate.
- [ ] **Step 2:** RED → implementare → GREEN; commit „Fișele 6, 7, 10, 12: generatoare”.

### Task 2.6: Labirintul (14)

**Files:**
- Create: `lib/fise/labirint/generator.dart`
- Test: `test/fise/labirint_test.dart`

**Interfaces:**
- Produces: `FisaLabirint { int lat; int inalt; Set<Perete> pereti; Celula start; Celula tinta; String cine; String unde; }`, `bool deschis(Celula a, Celula b)`; personaje: iepure → morcov, vulpe → … din catalog (`cine`/`unde` sunt id-uri de obiect). Niveluri: 3×3 coridor (−1,8), 4×3 coridor (−1,0), 4×4 labirint (−0,3), 5×4 (0,3), 6×5 (0,9), 8×6 (1,6). Coridor = un singur drum fără ramificații (drum șerpuit start→țintă prin toate celulele); labirint = recursive backtracker cu sămânță.
- [ ] **Step 1:** Teste: toate celulele accesibile; labirintul e perfect (muchii deschise = celule − 1); coridorul nu are celule cu >2 deschideri; start și țintă în colțuri opuse; determinism.
- [ ] **Step 2:** RED → implementare → GREEN; commit „Fișa 14: labirintul”.

### Task 2.7: Evaluarea unui item (scor, filtre, actualizare)

**Files:**
- Create: `lib/motor/evaluare.dart`
- Test: `test/motor/evaluare_test.dart`

**Interfaces:**
- Consumes: `actualizeaza`, `scorDinAjutoare`, `urmatoareaCutie`, `MotorRepo.salveazaRaspuns`.
- Produces: `class JurnalItem { DateTime instructiuneTerminata; List<Atingere> atingeri; int ajutoare; int variante; }` cu `Atingere { DateTime la; int? varianta; bool corecta; }`; `bool eZgomot(JurnalItem j)` — adevărat dacă vreo atingere-răspuns e înaintea `instructiuneTerminata`, sau ≥3 atingeri-răspuns într-o secundă, sau copilul a atins toate variantele distincte (variante ≥3) fără pauză >1,5 s între ele; `StareAbilitate evalueaza(StareAbilitate s, Nivel nivel, JurnalItem j, DateTime azi)` — dacă e zgomot întoarce starea neschimbată (doar n și ultimaData nu se mișcă), altfel θ nou, n+1, cutie Leitner (reușit = scor ≥ 0,7), scadență.
- [ ] **Step 1:** Teste: `toate variantele pe rând nu actualizează θ`; atingere înainte de sfârșitul instrucțiunii → zgomot; 3 atingeri în 900 ms → zgomot; răspuns corect din prima → θ crește, cutia +1; 2 ajutoare → scor 0,4, cutia 1; pauză de 10 zile mărește pasul.
- [ ] **Step 2:** RED → implementare → GREEN; commit „Evaluarea răspunsurilor”.

### Task 2.8: Calendarul tematic și setul zilnic

**Files:**
- Create: `assets/data/calendar.json`, `lib/motor/calendar.dart`, `lib/motor/set_zilnic.dart`, `lib/motor/motor_provider.dart`
- Test: `test/motor/calendar_test.dart`, `test/motor/set_zilnic_test.dart`

**Interfaces:**
- Produces:
  - `class Tema { String id; String nume; int cifra; String litera; List<Categorie> categorii; Anotimp anotimp; }`; `Tema temaZilei(Calendar c, DateTime zi)`: sărbătorile au prioritate pe intervalul lor (Moș Nicolae 1–6 dec., 1 Decembrie 27 nov.–1 dec., Crăciun 15–27 dec., Mărțișor 24 feb.–3 mar., 8 Martie 4–8 mar., Paște calculat (ortodox, ±7 zile), Ziua Copilului 28 mai–1 iun., Ziua Iei 20–24 iun.); altfel proiectul săptămânii (rotire pe săptămâna ISO prin 10 proiecte: toamna, animale domestice, animale sălbatice, meserii, transport, familia, corpul uman, fructe și legume, iarna, „Vom fi școlari”), filtrat pe anotimp.
  - `class ItemSet { String abilitate; String generator; int nivel; int samanta; }`; `class SetZilnic { int profilId; String zi; String temaId; List<ItemSet> itemi; int progres; int? autoevaluare; String? stickerId; }` (JSON pentru coloana `itemi`).
  - `SetZilnic construiesteSet({required int profilId, required DateTime zi, required int varsta, required Map<String, StareAbilitate> stari, required Tema tema, bool abandonIeri = false})` — determinist din `samantaZi`. Pași: mărimea din interval pe vârstă; abilitățile deblocate = `cere` toate cu θ ≥ d al nivelului 3 al cerinței (sau vârsta ≥ 5); P_t din `normal(0,80; 0,07)` limitat, +0,07 (mai ușor) dacă `abandonIeri`; primul item încălzire (P_t 0,93 pe abilitatea cu θ maxim), ultimul ușor (P_t 0,93, preferă `labirint` sau `culori`), ~25% din abilitățile scadente Leitner, restul la frontieră; nivelul = cel cu |P − P_t| minim, alegere între primii trei; reordonare lacomă: cel mult doi itemi la rând din același domeniu.
  - `final setulZileiProvider = FutureProvider.family<SetZilnic, int>` — citește setul zilei din bază sau îl construiește și îl salvează (o singură dată pe zi).
- [ ] **Step 1:** Teste: Moș Nicolae pe 6 dec., Mărțișor pe 1 mar., Paștele 2027 (2 mai) → tema Paște; o zi obișnuită de octombrie → un proiect de toamnă; mărimile pe vârstă (3 → 4–5, 6 și 7 → 8–10) pe 50 de zile; același profil+zi → set identic; profiluri diferite → seturi diferite; niciodată 3 itemi la rând din același domeniu; `abandonIeri` → media d a setului mai mică; `comparare` lipsește cât timp `numarare` e sub prag; `reia aceeași fișă după repornire` (setul salvat + `ItemSet.samanta` → aceeași fișă generată); `setul de ieri neterminat → azi P_t mai ușor` prin provider cu bază în memorie.
- [ ] **Step 2:** RED → implementare → GREEN; commit „Calendarul tematic și setul zilnic”.

### Task 2.9: Carcasa fișei, scara de sprijin și ecranele celor 7 fișe

**Files:**
- Create: `lib/fise/scara_sprijin.dart`, `lib/fise/ecran_fisa.dart`, `lib/fise/<gen>/ecran.dart` (7), `lib/fise/desen_forme.dart`
- Modify: `lib/app/router.dart` (ruta `/fisa`), `lib/core/text/gramatica.dart` (laude pentru fișe)
- Test: `test/fise/scara_sprijin_test.dart`, `test/fise/ecran_fisa_test.dart`, câte un test de widget per fișă în `test/fise/ecrane_test.dart`

**Interfaces:**
- Consumes: `Fisa`, `GeneratorFisa`, `JurnalItem`, `evalueaza`, `Voce.spune`, `ButonMare`, `ButonRepeta`, `Bula`.
- Produces:
  - `class ScaraSprijin { ScaraSprijin(int variante, int corect); int ajutoare; Set<int> ascunse; int? evidentiat; bool pulseaza; PasSprijin greseste(Aleator a); }` — greșeala 1: „Mai încearcă!”; 2: evidențiere (bordură `Tokeni.hint` pe varianta corectă); 3: jumătate din variantele greșite dispar; 4+: răspunsul corect pulsează. Ajutoarele intră în scor.
  - `class EcranFisa extends ConsumerStatefulWidget { ItemSet item; int index; int total; VoidCallback laGata; }` — sus: Acasă (armabil), mini-traseu (stații făcute/curentă/de urmat), Repetă; bula educatoarei cu instrucțiunea (rostită la intrare); zona de joc din `ecran.dart` al genului; la reușită: sunet „bravo”, laudă cu numele și acord, butonul armabil „Mai departe”.
  - Fiecare `ecran.dart` primește fișa și un `RaspunsFisa` callback (`void Function(int varianta)` sau, la labirint/perechi, `void Function(bool corect)` per mișcare) și desenează: numără (obiecte atingibile care se numerotează și se rostesc + 2–4 cifre mari), compară (2–3 grupuri pe cartonașe), forme (forme desenate cu `CustomPainter`), culori (buline 128 dp), intrus (3–5 cartonașe), perechi (două coloane, atingere-atingere, linie la potrivire), labirint (grilă desenată, personajul urmează degetul prin celule vecine deschise).
- [ ] **Step 1:** Teste: scara (4 pași în ordine, `ascunse` nu include corectul, după 4 greșeli tot se poate răspunde corect); widget: fiecare fișă se randează fără depășiri la 1280×800 și 1024×600, răspunsul corect arată „Mai departe”, două greșeli evidențiază corectul (numără), labirintul ajunge la țintă prin atingeri pe celule, perechile se potrivesc toate.
- [ ] **Step 2:** RED → implementare → GREEN; commit „Ecranele fișelor și scara de sprijin”.

### Task 2.10: Traseul zilei, autoevaluarea, stickerul și legarea în Acasă

**Files:**
- Create: `lib/traseu/ecran_traseu.dart`, `lib/traseu/autoevaluare.dart`
- Modify: `lib/acasa/ecran_acasa.dart` („Fișele zilei” → `/traseu`), `lib/app/router.dart` (`/traseu`, `/fisa` în `_cuProfil`)
- Test: `test/traseu/ecran_traseu_test.dart`, `test/app/navigare_test.dart`

**Interfaces:**
- Consumes: `setulZileiProvider`, `MotorRepo`, `EcranFisa`.
- Produces: ecranul `/traseu`: drum curb cu 4–10 stații (icoana domeniului, colorată cu `Tokeni.accent[domeniu]`), stația curentă mărită, butonul armabil „Hai la fișă!”, stickerul la capăt (gol până la final); rostește „Azi avem șapte fișe. Hai la fișa a treia!” (ordinal în litere). La terminarea ultimei fișe: autoevaluarea („Cum ți s-a părut?” — trei fețe mari, o atingere), apoi stickerul nou (din personajele existente, ales determinist din cele neprimite) cu confetti discret și „Ai primit un sticker!”; Acasă.
- [ ] **Step 1:** Teste: din Acasă „Fișele zilei” → traseu cu numărul corect de stații; terminarea unei fișe avansează progresul în bază și revine pe traseu cu stația următoare; după ultima → autoevaluare → sticker salvat → Acasă; repornirea aplicației reia la aceeași stație; Înapoi din fișă → traseu, din traseu → Acasă.
- [ ] **Step 2:** RED → implementare → GREEN; commit „Traseul zilei, autoevaluarea și stickerul”.

### Task 2.11: Verificare pe emulator și release v0.2.0

**Files:**
- Modify: `pubspec.yaml` (`version: 0.2.0+2`), `CHANGELOG.md`

- [ ] **Step 1:** Suita completă, `flutter analyze`, `tool/check_sedila.sh`.
  Expected: All tests passed!, No issues found!, Diacritice OK.
- [ ] **Step 2:** Emulator `vr_tab10` (instalare peste 0.1.0 cu profiluri existente): profilul rămâne; traseul unei zile complete pentru 3 ani și pentru 6 ani; fiecare din cele 7 fișe jucată, cu greșeli pentru a vedea scara; ieșire la mijloc și reluare; autoevaluare și sticker; capturi.
- [ ] **Step 3:** Commit, merge feature → develop → main, tag `v0.2.0`, push; serverul local cu APK-ul pentru tabletă.
