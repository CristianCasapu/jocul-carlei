# Jocul Carlei · Etapele 0 și 1: design vizual și fundație — plan de implementare

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Un design vizual aprobat de proprietar (design system, personaje, iconiță, prototip clicabil) și o aplicație Flutter instalabilă în care copilul își alege profilul, aude doamna educatoare și ajunge pe ecranul Acasă prin „ascultă, apoi apasă”, iar părintele intră în zona lui prin poartă.

**Architecture:** Etapa 0 produce în `design/` un ghid viu HTML (tokeni → componente → machete → prototip) și asseturile de personaj și iconiță; tokenii aprobați devin în etapa 1 `ThemeData` + `ThemeExtension`. Aplicația are un nucleu (`lib/core`: bază de date drift, voce, sunete, temă, gramatică), un controller pur Dart pentru dubla atingere (testabil fără widgeturi) și ecrane subțiri peste provideri Riverpod.

**Tech Stack:** Flutter 3.50.3 / Dart, Riverpod, go_router, drift (+ make-migrations), flutter_tts, just_audio, flutter_svg, flutter_animate, package_info_plus, url_launcher, http (doar varianta github). Design: HTML/CSS + Python `http.server`; Recraft pentru personaje și iconiță.

**Spec:** `docs/superpowers/specs/2026-12-16-jocul-carlei-design.md` (cercetarea în `reports/`).

## Global Constraints

- Tot textul vizibil și rostit e în română, cu diacritice cu virgulă (ș U+0219, ț U+021B), niciodată cu sedilă; `tool/check_sedila.sh` rulează în CI.
- Doar tabletă, peisaj, ecran complet (immersive); `minSdk = 26`; `applicationId = ro.cristiancasapu.joculcarlei`.
- Ținte tactile 128–160 dp; cel mult 4–6 alegeri pe ecran; nimic interactiv în ultimii 24–32 dp de la margine.
- Vocea: doar TTS-ul tabletei (motor `com.google.android.tts`, ro-RO, voce feminină, locală de preferat).
- Dubla atingere: fereastră implicită 4 s (opțiuni 3/4/5 s), al doilea tap sub 450 ms sau înainte de terminarea rostirii e ignorat; moduri: `dubla`, `simpla`, `simplaCuRostire`; doar pentru navigare.
- Poarta pentru părinte: adunare cu două cifre, 4 variante mari, diferită de fiecare dată.
- Maximum 6 profiluri. Profil: nume, vârstă 3–6 (sau dată de naștere), băiețel/fetiță (doar acord gramatical), avatar, culoare, numele și înfățișarea educatoarei, setul de sunete.
- Fără reclame, analytics, AD_ID, locație. INTERNET doar în varianta `github`, folosit doar din zona părintelui.
- Datele copilului nu se pierd la actualizare: drift cu migrații generate și testate; Auto Backup Android activ.
- Fără streak-uri, cronometre vizibile, „greșit”, sunete de eșec; fără roz/albastru pe gen.
- Asseturi: doar Recraft (plan plătit), proprii, CC0/MIT/Apache/OFL; fiecare folder cu LICENSE propriu; fonturi Andika (text) + Fredoka (titluri), OFL.
- Flux git: `feature/*` → `develop` → `main`, release prin tag `vX.Y.Z`; nimic nu se comite pe develop/main fără testare vizuală + funcțională pe emulatorul de tabletă `vr_tab10`.
- Licența codului: MIT. Repo public `CristianCasapu/jocul-carlei`; release-urile APK în același repo.

## Review Focus

1. Vocea română lipsește sau motorul Google lipsește: aplicația pornește, arată textul mare, anunță părintele, nu se blochează (test în Task 1.5).
2. Copilul atinge repede, în timpul rostirii, sau alternează între două butoane: niciun buton nu se activează din greșeală (teste în Task 1.6).
3. Nume tastate cu sedilă, cu spații în plus, goale sau foarte lungi: se normalizează la virgulă, se taie spațiile, se refuză golul, se limitează la 20 de caractere (test în Task 1.4).
4. Actualizare peste o versiune veche: profilurile și setările rămân (test de migrare în Task 1.3 + verificare manuală de instalare peste în Task 1.10).
5. Aplicația trece în fundal sau se apasă Înapoi în timpul rostirii: vocea se oprește, Înapoi duce la Acasă și nu iese din joc (test în Task 1.9).

---

## Etapa 0 — design vizual

Livrabilele stau în `design/`; se servesc cu `.claude/launch.json` → `{"name":"design","runtimeExecutable":"python","runtimeArgs":["-m","http.server","8766","--directory","design"],"port":8766}`. Proprietarul alege prin AskUserQuestion, cu capturi de ecran trimise prin SendUserFile.

### Task 0.1: Design system cu 3 direcții vizuale

**Files:**
- Create: `design/design-system/styles.css` (tokeni + componente), `design/design-system/index.html` (catalog), `design/design-system/concept.html` (Acasă + o fișă în fiecare direcție), `design/design-system/README.md`, `.claude/launch.json`

**Interfaces:**
- Produces: tokenii aleși, ca variabile CSS cu nume stabile, consumați de Task 0.4 și Task 1.2: `--surface`, `--surface-2`, `--on-surface`, `--primary`, `--on-primary`, `--secondary`, `--on-secondary`, `--accent-1`…`--accent-6` (culorile domeniilor: numere, litere, logică, grafisme, lumea, colorat), `--success-soft`, `--hint`, `--ring` (inelul de numărătoare), `--radius-s/m/l/xl`, `--space-1…8`, `--target-min: 128dp`, `--font-title: Fredoka`, `--font-text: Andika`, scara tipografică (display, title, body, label) în dp.

- [ ] **Step 1:** Invocă skillul `mobile-design-system:mobile-design-system` cu: aplicație Android Flutter pentru tabletă (peisaj), copii 3–6 ani, ne-cititori, calm, cald, fără roz/albastru pe gen, ținte 128–160 dp, fonturi Andika + Fredoka; scopul aplicației îl iei din spec §1, nu din numele folderului.
- [ ] **Step 2:** Produce 3 direcții (blocuri `:root[data-dir="a|b|c"]`), de exemplu: A „Grădina însorită” (piersică, mentă, galben-unt pe crem), B „Cer de seară” (lavandă, turcoaz, coral pe albastru foarte deschis), C „Creioane colorate” (culori primare îndulcite pe hârtie albă). Contrast calculat: text ≥ 4.5:1, UI ≥ 3:1.
- [ ] **Step 3:** Componente în catalog: buton-țintă mare (icoană + etichetă, stare „armat” cu inel de numărătoare), card de profil, buton Acasă/Repetă/Înapoi, bulina de culoare, stația din traseul zilei, sticker, tastatura telefonului, varianta de poartă.
- [ ] **Step 4: Verifică** — preview_start `design`, deschide `concept.html` la 1280×800, capturi pentru A, B, C; zero erori în consolă.
- [ ] **Step 5:** Trimite capturile; AskUserQuestion „Ce direcție vizuală alegi?” (A/B/C, cu descrieri); fixează direcția aleasă ca `:root` implicit.
- [ ] **Step 6: Commit** pe `feature/design`: `git add design .claude/launch.json && git commit -m "Design system: direcția aleasă"`.

### Task 0.2: Personajele (stil Recraft) — educatoarea, mascota, primii prieteni

**Files:**
- Create: `design/personaje/` (SVG + PNG previzualizare), `design/personaje/STIL.md` (ID-ul stilului Recraft, promptul de bază, paleta), `design/personaje/LICENSE` (Recraft plan plătit — drepturi comerciale ale proprietarului)

**Interfaces:**
- Produces: ID-ul stilului Recraft salvat (folosit în etapele 3 și 5 pentru tot restul artei), educatoarea în 3–4 înfățișări × 4 expresii (zâmbește, vorbește, bucuroasă, gânditoare), mascota, 2 copii (o fată, un băiat), 3 animăluțe de test (iepure, urs, pisică).

- [ ] **Step 1:** Cu Recraft (`get_user` → contul personal, plan Basic): creează un stil din 2–3 imagini de referință generate în paleta aleasă (`create_style`), stil „ilustrație plată, contururi rotunjite, prietenoasă pentru copii”. Notează ID-ul în `STIL.md`.
- [ ] **Step 2:** Generează (vectorial) educatoarea: 3 variante de înfățișare pentru alegere, fiecare cu expresia „zâmbește”. Buget: ≤ 30 credite pentru tot taskul.
- [ ] **Step 3:** Trimite capturile; AskUserQuestion „Cum arată doamna educatoare?” (poate alege mai multe → devin înfățișările din setări). Apoi generează cele 4 expresii pentru înfățișările alese, mascota, cei 2 copii și cele 3 animăluțe.
- [ ] **Step 4: Verifică** — fiecare SVG se deschide în browser, fără text în imagine, fundal transparent; contur coerent între personaje.
- [ ] **Step 5: Commit** — `git add design/personaje && git commit -m "Personaje: educatoarea, mascota, copii, primii prieteni"`.

### Task 0.3: Iconița jocului

**Files:**
- Create: `design/iconita/varianta-{1,2,3}.svg`, `design/iconita/aleasa/foreground.png` (432×432), `background.png` (432×432), `monochrome.png`, `play-512.png`, `tool/gen_icon.py` (adaptat din Atelierul de sonerii)

**Interfaces:**
- Produces: straturile iconiței adaptive consumate de Task 1.1 (`android/app/src/main/res/mipmap-*`).

- [ ] **Step 1:** 3 variante: (1) mascota care ține un creion colorat, (2) un „C” rotunjit din creioane cu o stea, (3) fața educatoarei într-o bulă de vorbire. Recraft în stilul din Task 0.2, apoi curățate ca SVG; lizibile la 48 px; zona sigură 66/108.
- [ ] **Step 2:** Capturi la 48, 96, 192 px pe fundal deschis și închis; AskUserQuestion „Care iconiță?”.
- [ ] **Step 3:** `python tool/gen_icon.py design/iconita/varianta-N.svg` produce straturile și `play-512.png`.
- [ ] **Step 4: Commit** — `git add design/iconita tool/gen_icon.py && git commit -m "Iconița Jocul Carlei"`.

### Task 0.4: Machete și prototip clicabil

**Files:**
- Create: `design/prototip/index.html`, `design/prototip/proto.css`, `design/prototip/proto.js`

**Interfaces:**
- Consumes: tokenii din Task 0.1, personajele din Task 0.2.
- Produces: comportamentul de referință pentru Task 1.6–1.9 (ce se vede la „armat”, la expirare, la activare; aranjarea ecranelor).

- [ ] **Step 1:** Ecrane (1280×800): Alege profilul, Profil nou (nume din listă + tastatură, vârstă, băiețel/fetiță, avatar, culoare), Acasă (5 intrări: Fișele zilei, Colorează, Joacă-te, Telefonul, Albumul meu + Setările mele), Setările mele (educatoarea: nume + înfățișare; avatar; sunete), Poarta pentru părinte, Zona părintelui (Interacțiune, Vocea, Sunete, Profiluri, Despre), și machete statice pentru etapele următoare: traseul zilei, o fișă „numără”, colorat, telefonul, ecranul de pauză.
- [ ] **Step 2:** Prototipul implementează „ascultă, apoi apasă” real: primul click armează butonul, rostește eticheta cu Web Speech API (`lang = 'ro-RO'`, voce feminină dacă există) și desenează inelul de 4 s; al doilea click în fereastră navighează; click sub 450 ms ignorat; sunet de buton (WebAudio „pop”).
- [ ] **Step 3: Verifică** — preview_start `design`; parcurge: alege profil → Acasă → Setările mele → schimbă numele educatoarei → Acasă; încearcă dublu-click rapid (nu activează); consolă fără erori; capturi.
- [ ] **Step 4:** Trimite capturile (și o publicare ca artifact privat, dacă ajută proprietarul să încerce pe telefon); AskUserQuestion „Aprobi machetele și comportamentul?” (Aprob / Am modificări). Modificările se aplică și se reiau pașii 3–4.
- [ ] **Step 5: Commit + merge** — `git add design && git commit -m "Machete și prototip clicabil"`; `git switch develop && git merge --no-ff feature/design`.

---

## Etapa 1 — fundația Flutter

Ramura: `feature/fundatie` din `develop`. Emulator: `vr_tab10` (`C:\dev\android-sdk\emulator\emulator -avd vr_tab10`, în fundal).

### Task 1.1: Proiect, repo public, CI, variante de build

**Files:**
- Create: `pubspec.yaml`, `analysis_options.yaml`, `lib/main.dart`, `lib/app/app.dart`, `lib/app/flavor.dart`, `android/…` (generat), `.gitignore`, `README.md`, `CHANGELOG.md`, `LICENSE` (MIT), `tool/check_sedila.sh`, `.github/workflows/android.yml`
- Test: `test/smoke_test.dart`

**Interfaces:**
- Produces: `class JoculCarleiApp extends ConsumerWidget`; `enum Varianta { github, play }` și `const Varianta varianta` (din `appFlavor`); comenzile `flutter run --flavor github` / `--flavor play`.

- [ ] **Step 1:** `flutter create --org ro.cristiancasapu --project-name jocul_carlei --platforms android .`; în `android/app/build.gradle.kts`: `applicationId`/`namespace` = `ro.cristiancasapu.joculcarlei`, `minSdk = 26`, `productFlavors` `github` și `play` (dimensiunea `distributie`); `android:label="Jocul Carlei"`; `screenOrientation="sensorLandscape"`; `android:allowBackup="true"` + `android:fullBackupContent`/`dataExtractionRules` care includ doar `databases/` (nu cache-ul de conținut).
- [ ] **Step 2:** Manifest: `INTERNET` doar în `src/github/AndroidManifest.xml`; `<queries><intent><action android:name="android.intent.action.TTS_SERVICE"/></intent></queries>`; nicio altă permisiune.
- [ ] **Step 3:** Dependențe (ultimele versiuni compatibile): `flutter_riverpod`, `go_router`, `drift`, `drift_flutter`, `path_provider`, `path`, `flutter_tts`, `just_audio`, `flutter_svg`, `flutter_animate`, `package_info_plus`, `url_launcher`, `http`, `crypto`; dev: `flutter_lints`, `drift_dev`, `build_runner`. `version: 0.1.0+1`.
- [ ] **Step 4:** Fonturi Andika (400, 700) și Fredoka (500, 600) în `assets/fonts/` cu `OFL.txt`; verifică ș/ț cu virgulă: `python -c "from fontTools.ttLib import TTFont as T;f=T('assets/fonts/Andika-Regular.ttf');print(all(c in f.getBestCmap() for c in (0x219,0x21B,0x218,0x21A)))"` → `True` (la fel pentru Fredoka).
- [ ] **Step 5:** Iconița din Task 0.3 în `mipmap-*` (adaptive + monochrome).
- [ ] **Step 6: Test smoke** — `test/smoke_test.dart`: `testWidgets('pornește', …)` pompează `ProviderScope(child: JoculCarleiApp())` cu baza în memorie și găsește `MaterialApp`.
- [ ] **Step 7:** `tool/check_sedila.sh` copiat din `android-ringtone-app/tool/check_sedila.sh`, rulat pe `lib android assets/data docs design`.
- [ ] **Step 8:** `.github/workflows/android.yml` după modelul din `android-ringtone-app` (jobul `build`: sedilă, `pub get`, `analyze`, `test`, `build apk --debug --flavor github`); jobul `release` vine în Task 1.10.
- [ ] **Step 9: Verifică** — `flutter analyze && flutter test && bash tool/check_sedila.sh` → `No issues found!`, `All tests passed!`, ieșire 0.
- [ ] **Step 10:** Commit pe `feature/fundatie`; `gh repo create CristianCasapu/jocul-carlei --public --source . --description "Jocul Carlei — joc educativ pentru grădiniță (Flutter, Android)"`; `git push -u origin main develop feature/fundatie`; jobul `build` verde pe GitHub Actions.

### Task 1.2: Tema din tokeni

**Files:**
- Create: `lib/core/tema/tokeni.dart`, `lib/core/tema/tema.dart`
- Test: `test/core/tema/tema_test.dart`

**Interfaces:**
- Consumes: valorile CSS ale direcției alese (Task 0.1).
- Produces: `ThemeData temaJoc()`; `class JocTema extends ThemeExtension<JocTema>` cu `Color accent(Domeniu d)`, `Color inel`, `double tintaMin` (128), `double margineSigura` (28); `enum Domeniu { numere, litere, logica, grafisme, lumea, colorat }`.

- [ ] **Step 1: Test** — `tema_test.dart`: `temaJoc().extension<JocTema>()!.tintaMin == 128`; contrastul `onPrimary`/`primary` ≥ 4.5 (calculat cu luminanța relativă); `textTheme.bodyLarge!.fontFamily == 'Andika'`, `titleLarge!.fontFamily == 'Fredoka'`.
- [ ] **Step 2:** Rulează `flutter test test/core/tema` → FAIL.
- [ ] **Step 3:** Implementează `tokeni.dart` (constante copiate din `design/design-system/styles.css`, direcția aleasă) și `temaJoc()`.
- [ ] **Step 4:** Rulează → PASS. **Step 5:** Commit.

### Task 1.3: Baza de date (drift, schema 1) cu migrații testate

**Files:**
- Create: `lib/core/db/baza.dart`, `lib/core/db/tabele.dart`, `drift_schemas/` (dump-uri), `test/core/db/migrari_test.dart`, `build.yaml`
- Test: `test/core/db/baza_test.dart`

**Interfaces:**
- Produces:
  - `class BazaJoc extends _$BazaJoc` cu `BazaJoc(QueryExecutor e)`, `factory BazaJoc.deschide()` (fișierul `jocul_carlei.sqlite` în directorul `databases`), `int get schemaVersion => 1`.
  - Tabela `Profiluri` (`@DataClassName('Profil')`): `id` int PK auto, `nume` text 1–20, `gen` text (`baiat`|`fata`), `varstaDeclarata` int 3–6, `declaratLa` datetime, `dataNasterii` datetime nullable, `avatar` text, `culoare` int, `numeEducatoare` text, `infatisareEducatoare` text, `setSunete` text, `ordine` int, `creatLa` datetime.
  - Tabela `Setari` (`@DataClassName('Setare')`): `cheie` text PK, `valoare` text (JSON).
  - `int varstaCurenta(Profil p, DateTime azi)` — din `dataNasterii` dacă există, altfel `varstaDeclarata + anii întregi de la declaratLa`, limitat la 3–7.

- [ ] **Step 1: Teste** — `baza_test.dart` (bază în memorie): inserare + citire profil; `varstaCurenta` (declarat 4 la 2026-12-17 → 5 la 2027-12-17; din data nașterii 2021-06-01 → 5 la 2026-12-17); constrângerea de 6 profiluri se verifică în repository (Task 1.4), nu în schemă.
- [ ] **Step 2:** `build.yaml` cu `drift_dev` → `databases: { baza: lib/core/db/baza.dart }`, `schema_dir: drift_schemas/`, `test_dir: test/core/db/`; `dart run build_runner build` + `dart run drift_dev make-migrations`.
- [ ] **Step 3:** `migrari_test.dart` generat de make-migrations (validează schema 1 față de dump); rulează → PASS după implementare.
- [ ] **Step 4:** Rulează `flutter test test/core/db` → PASS. **Step 5:** Commit (inclusiv `drift_schemas/drift_schema_v1.json`).

### Task 1.4: Profiluri, liste de nume și gramatică

**Files:**
- Create: `lib/core/text/diacritice.dart`, `lib/core/text/gramatica.dart`, `lib/profil/profil_repo.dart`, `lib/profil/liste_nume.dart`, `assets/data/prenume.json` (~800: `{"nume":"Carla","gen":"fata"}`), `assets/data/educatoare.json` (18 nume feminine), `assets/data/LICENSE` (CC0, liste proprii)
- Test: `test/core/text/diacritice_test.dart`, `test/core/text/gramatica_test.dart`, `test/profil/profil_repo_test.dart`

**Interfaces:**
- Produces:
  - `String normalizeazaDiacritice(String s)` — U+015F→ș, U+0163→ț, U+015E→Ș, U+0162→Ț.
  - `String? curataNume(String s)` — normalizează, taie și comprimă spațiile, prima literă mare, `null` dacă e gol, maxim 20 de caractere.
  - `enum Gen { baiat, fata }`; `String acord(Gen g, {required String m, required String f})`; `String numarInLitere(int n, {GenGramatical gen = GenGramatical.masculin})` pentru 0–20 („un”/„o”, „doi”/„două”, „doisprezece”/„douăsprezece”); `enum GenGramatical { masculin, feminin, neutru }` (neutru: „un” la 1, „două” la 2).
  - `String laudaAleatoare(Gen g, Random r)` din cel puțin 12 laude, centrate pe efort, cu acord („Ești foarte harnică!” / „harnic”).
  - `class ProfilRepo { Stream<List<Profil>> toate(); Future<int> creeaza(ProfiluriCompanion p); Future<void> actualizeaza(Profil p); Future<void> sterge(int id); }` — `creeaza` aruncă `LimitaProfiluri` la al 7-lea.
  - `class ListeNume { Future<List<NumePropus>> prenume(); Future<List<String>> educatoare(); List<NumePropus> cauta(String prefix) }` — căutare fără diacritice („stef” găsește „Ștefan”).

- [ ] **Step 1: Teste** — `normalizeazaDiacritice('\u015Etefan \u015Fi \u0162u\u0163u') == 'Ștefan și Țuțu'` (în test, sedilele scrise ca escape-uri, ca fișierul să treacă de `check_sedila.sh`); `curataNume('  carla  ') == 'Carla'`; `curataNume('   ') == null`; `curataNume('a'*30)!.length == 20`; `numarInLitere(2, gen: GenGramatical.feminin) == 'două'`; `numarInLitere(12) == 'doisprezece'`; `numarInLitere(12, gen: GenGramatical.feminin) == 'douăsprezece'`; `acord(Gen.fata, m: 'harnic', f: 'harnică') == 'harnică'`; repo: al 7-lea profil → `LimitaProfiluri`; `cauta('stef')` conține „Ștefan”; niciun nume din cele două JSON nu conține sedilă.
- [ ] **Step 2:** Rulează → FAIL. **Step 3:** Implementează. **Step 4:** Rulează → PASS. **Step 5:** Commit.

### Task 1.5: Vocea doamnei educatoare

**Files:**
- Create: `lib/core/voce/voce.dart`, `lib/core/voce/alegere_voce.dart`, `android/app/src/main/kotlin/ro/cristiancasapu/joculcarlei/MainActivity.kt` (canal `ro.cristiancasapu.joculcarlei/tts`)
- Test: `test/core/voce/alegere_voce_test.dart`, `test/core/voce/voce_test.dart`

**Interfaces:**
- Produces:
  - `enum StareVoce { gata, lipsesteLimba, lipsesteMotorul, initializare }`.
  - `Map<String,String>? alegeVoceFeminina(List<Map<String,String>> voci)` — dintre vocile `ro-RO`/`ro_RO`: preferă cele fără `network_required == '1'`; apoi numele care conțin marcaje feminine cunoscute (listă configurabilă, ex. `vfv`) sau `gender == 'female'`; altfel prima ro; `null` dacă nu există ro.
  - `abstract class MotorTts` (adaptor peste `flutter_tts`, ca să fie înlocuibil în teste) și `class Voce { Future<StareVoce> init(); Future<void> spune(String text, {double? ton, double? viteza}); Future<void> opreste(); Stream<bool> get vorbeste; Future<void> instaleazaRomana(); }`.
  - Setări: `voce.viteza` (implicit 0.45 pe scara flutter_tts), `voce.ton` (1.05), `voce.id` (alegerea părintelui, opțional), `voce.volum`.
  - Canal nativ: metodele `instaleazaDate` (intent `TextToSpeech.Engine.ACTION_INSTALL_TTS_DATA` către `com.google.android.tts`) și `deschideMagazinTts` (Play: `com.google.android.tts`).
- [ ] **Step 1: Teste** — `alegeVoceFeminina`: listă fără ro → `null`; ro-network + ro-local → local; listă cu `ro-ro-x-vfv-local` → aceea. `Voce` cu `MotorTts` fals: `init()` fără limbă ro → `lipsesteLimba`; fără motor Google → `lipsesteMotorul`; `spune` normalizează diacriticele înainte de a trimite textul; `spune` în timp ce vorbește oprește rostirea anterioară; `vorbeste` emite `true` apoi `false`.
- [ ] **Step 2:** Rulează → FAIL. **Step 3:** Implementează (`setEngine('com.google.android.tts')`, `isLanguageAvailable('ro-RO')`, `getVoices`, `setVoice`, `awaitSpeakCompletion(true)`, handler-e start/completion/cancel → `vorbeste`). **Step 4:** PASS.
- [ ] **Step 5: Verifică pe emulator** — `flutter run --flavor github -d emulator-5554` cu un ecran temporar de test: log cu lista vocilor ro (o salvezi în `docs/voci-emulator.txt`), rostește „Bună, Carla! Eu sunt doamna educatoare Ana.”; dacă româna lipsește pe emulator, `instaleazaRomana()` deschide ecranul de instalare. **Step 6:** Commit.

### Task 1.6: „Ascultă, apoi apasă” — controller și buton mare

**Files:**
- Create: `lib/core/atingere/controller_atingere.dart`, `lib/core/atingere/buton_mare.dart`, `lib/core/atingere/inel_numaratoare.dart`
- Test: `test/core/atingere/controller_atingere_test.dart`, `test/core/atingere/buton_mare_test.dart`

**Interfaces:**
- Produces:
  - `enum ModAtingere { dubla, simpla, simplaCuRostire }`.
  - `sealed class Reactie` cu `Rosteste(String idButon)`, `Activeaza(String idButon)`, `Ignora()`, `Dezarmeaza()`.
  - `class ControllerAtingere { ControllerAtingere({required ModAtingere mod, required Duration fereastra, Duration minimDublu = const Duration(milliseconds: 450)}); Reactie apasa(String id, DateTime acum, {required bool vorbesteInca}); Reactie? timp(DateTime acum); String? get armat; double progres(DateTime acum); }` — pur Dart, fără Flutter.
  - `class ButonMare extends ConsumerWidget { const ButonMare({required String id, required String eticheta, required Widget icoana, required VoidCallback laActivare, Color? culoare}); }` — folosește controllerul global (un singur buton armat pe ecran), `Voce.spune(eticheta)`, sunetul de buton (Task 1.7), inelul de numărătoare, `Semantics(button: true, label: eticheta)`, dimensiune ≥ `JocTema.tintaMin`.
- [ ] **Step 1: Teste controller** (cu timpi expliciți): mod `dubla`: tap A la t0 → `Rosteste(A)`; tap A la t0+300 ms → `Ignora`; tap A la t0+1 s cu `vorbesteInca: true` → `Ignora`; tap A la t0+1 s, nu mai vorbește → `Activeaza(A)`; tap A la t0+4,1 s (fereastra 4 s) → `Rosteste(A)` (re-armare); tap A apoi tap B → B armat, A nu se activează; `timp(t0+4 s)` → `Dezarmeaza`; mod `simpla` → primul tap `Activeaza`; `simplaCuRostire` → primul tap `Activeaza` (rostirea o face butonul); `progres` 0→1 liniar în fereastră.
- [ ] **Step 2:** FAIL. **Step 3:** Implementează. **Step 4:** PASS.
- [ ] **Step 5: Test widget** — `buton_mare_test.dart` cu `Voce` falsă: primul tap afișează inelul și cheamă `spune('Telefonul')`; al doilea (după ce vocea falsă termină, `pump(1 s)`) cheamă `laActivare`; dimensiunea ≥ 128.
- [ ] **Step 6:** PASS. **Step 7:** Commit.

### Task 1.7: Sunete de butoane și volume

**Files:**
- Create: `lib/core/sunete/sunete.dart`, `assets/sunete/butoane/{bule,xilofon,animalute,boing,clopotei}/*.ogg` (3–5 variante per set, Kenney CC0 / proprii), `assets/sunete/LICENSE`
- Test: `test/core/sunete/sunete_test.dart`

**Interfaces:**
- Produces: `enum SetSunete { bule, xilofon, animalute, boing, clopotei, fara }`; `class Sunete { Future<void> buton(SetSunete s); set volumButoane(double v); set volumMuzica(double v); void coboaraMuzica(bool vorbeste); }` — redare cu `just_audio` dintr-un pool de playere preîncărcate; variantă aleatoare din set; `fara` nu redă nimic; muzica scade la 30% cât `Voce.vorbeste` e `true`.
- [ ] **Step 1: Teste** (adaptor audio fals): `buton(SetSunete.fara)` nu redă; `buton(bule)` redă un fișier din `assets/sunete/butoane/bule/`; `coboaraMuzica(true)` → volum muzică × 0,3; fiecare set are ≥ 3 fișiere (test pe `AssetManifest`).
- [ ] **Step 2–4:** FAIL → implementează → PASS. **Step 5:** Commit.

### Task 1.8: Poarta pentru părinte

**Files:**
- Create: `lib/parinte/poarta.dart` (generator), `lib/parinte/ecran_poarta.dart`
- Test: `test/parinte/poarta_test.dart`

**Interfaces:**
- Produces: `class IntrebarePoarta { final int a, b; final List<int> variante; int get corect => a + b; }`; `IntrebarePoarta genereazaPoarta(Random r)` — `a`, `b` în 11–49, 4 variante distincte, una corectă, distractori la ±1, ±10, ±11 din sumă, amestecate; `Future<bool> cerePoarta(BuildContext context)` — rostește „Roagă un adult să te ajute”, arată întrebarea mare, o singură încercare greșită închide poarta.
- [ ] **Step 1: Teste** — 1000 de întrebări cu `Random(seed)`: `a,b ∈ [11,49]`, 4 variante distincte, exact una egală cu `a+b`, toate pozitive; două apeluri consecutive dau întrebări diferite.
- [ ] **Step 2–4:** FAIL → implementează → PASS. **Step 5:** Commit.

### Task 1.9: Ecranele fundației

**Files:**
- Create: `lib/app/router.dart`, `lib/app/providers.dart`, `lib/app/imersiv.dart`, `lib/profil/ecran_alege_profil.dart`, `lib/profil/ecran_profil.dart`, `lib/acasa/ecran_acasa.dart`, `lib/acasa/in_curand.dart`, `lib/setari/ecran_setarile_mele.dart`, `lib/parinte/ecran_zona_parinte.dart`, `lib/parinte/sectiune_voce.dart`, `lib/parinte/sectiune_interactiune.dart`, `lib/intro/ecran_intro.dart`
- Test: `test/app/navigare_test.dart`, `test/profil/ecran_profil_test.dart`

**Interfaces:**
- Consumes: Task 1.2–1.8.
- Produces: rutele `/` (alege profil), `/intro`, `/profil/nou`, `/profil/:id`, `/acasa`, `/setarile-mele`, `/parinte`; `profilActivProvider` (`StateProvider<Profil?>`); `setariProvider` cu cheile `atingere.mod`, `atingere.fereastraMs`, `voce.*`, `sunete.volumButoane`, `sunete.volumMuzica`.
- Comportament (după machetele aprobate în Task 0.4):
  - Alege profil: carduri mari (avatar + nume rostit), „+” pentru profil nou (după poartă); fără profiluri → intro → profil nou.
  - Profil nou/editare (după poartă): nume (listă cu căutare + tastatură), vârstă 3/4/5/6 + dată de naștere opțională, băiețel/fetiță, avatar (8), culoare (8); ștergere cu confirmare dublă.
  - Intro (prima rulare): verifică vocea (dacă lipsește: mesaj mare pentru părinte + „Instalează vocea română”), educatoarea se prezintă și îl învață gestul („Atinge o dată ca să auzi, încă o dată ca să intri”).
  - Acasă: 5 ButonMare (Fișele zilei, Colorează, Joacă-te, Telefonul, Albumul meu) + Setările mele + Schimbă copilul; intrările din etapele viitoare deschid `InCurand` (educatoarea: „Pregătesc asta pentru tine!”). Salut la intrare: „Bună, {nume}!”.
  - Setările mele: numele educatoarei (listă rostită + scrie, scrierea prin tastatură mare), înfățișarea (din Task 0.2), avatar, set sunete (fiecare se aude la alegere).
  - Zona părintelui: Interacțiune (mod, fereastră 3/4/5 s), Vocea (stare, instalează, alege vocea dintre cele ro, viteză, ton, „ascultă un exemplu”), Sunete (volume), Profiluri, Despre (versiune, licențe, politica de confidențialitate — link din Task 1.10).
  - Imersiv: `SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky)`; `PopScope` pe toate ecranele copilului → Înapoi duce la `/acasa` (pe Acasă nu face nimic); `AppLifecycleState.paused` → `Voce.opreste()`.
- [ ] **Step 1: Teste widget** — `navigare_test.dart`: fără profiluri → `/intro`; cu un profil → `/`; pe Acasă, Înapoi nu iese (rămâne pe `/acasa`); pe Setările mele, Înapoi → `/acasa`; `paused` → `opreste()` chemat pe vocea falsă. `ecran_profil_test.dart`: salvare cu nume gol e blocată; numele cu sedilă se salvează cu virgulă.
- [ ] **Step 2–4:** FAIL → implementează ecranele → PASS.
- [ ] **Step 5: Verifică pe emulator** `vr_tab10` (`flutter run --flavor github`): creează 2 profiluri (o fetiță de 5 ani, un băiețel de 3), schimbă numele educatoarei, ascultă laudele cu acord, parcurge Acasă → Setările mele → Acasă cu dublă atingere, testează atingeri rapide și Înapoi, intră în zona părintelui prin poartă (un răspuns greșit închide poarta), schimbă modul la „o singură atingere”. Capturi de ecran pentru fiecare ecran, comparate cu machetele.
- [ ] **Step 6:** Commit.

### Task 1.10: Release v0.1.0 (APK semnat, actualizări, politica de confidențialitate)

**Files:**
- Create: `lib/actualizari/verificare.dart`, `lib/actualizari/semver.dart` (portate din `android-ringtone-app/lib/data/update/`), `docs/confidentialitate.md` (RO + EN), `tool/release_notes.sh`, jobul `release` în `.github/workflows/android.yml`
- Test: `test/actualizari/semver_test.dart`, `test/actualizari/verificare_test.dart`

**Interfaces:**
- Produces: `Future<VersiuneNoua?> verificaActualizari(http.Client c, String versiuneCurenta)` — doar `Varianta.github`, doar chemată din zona părintelui; citește `https://api.github.com/repos/CristianCasapu/jocul-carlei/releases/latest`, compară semver, întoarce URL-ul APK-ului `jocul-carlei-X.Y.Z-github.apk`; instalarea deschide URL-ul în browser (`url_launcher`), fără permisiunea de instalare.
- [ ] **Step 1: Teste** — `semver`: `0.1.0 < 0.1.1 < 0.2.0 < 1.0.0`; `verificare` cu client fals: release mai nou → `VersiuneNoua`; același → `null`; eroare de rețea → `null` fără excepție.
- [ ] **Step 2–4:** FAIL → implementează (secțiunea „Actualizări” în zona părintelui, ascunsă în `Varianta.play`) → PASS.
- [ ] **Step 5:** Keystore: **proprietarul** rulează `keytool -genkeypair -v -keystore jocul-carlei.jks -alias jocul-carlei -keyalg RSA -keysize 4096 -validity 36500` într-un loc din afara repo-ului și păstrează o copie de siguranță; pune în GitHub secrets `KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_ALIAS`, `KEY_PASSWORD`. Fără secrete, jobul doar avertizează.
- [ ] **Step 6:** Jobul `release` (tag `vX.Y.Z` = versiunea din pubspec): construiește `--flavor github` și `--flavor play` semnate, publică în release-ul din același repo `jocul-carlei-X.Y.Z-github.apk` și `jocul-carlei-X.Y.Z-play.apk` cu note din `CHANGELOG.md`; `docs/confidentialitate.md` publicată prin GitHub Pages.
- [ ] **Step 7: Verifică** — pe emulator: instalează v0.1.0, creează profiluri, apoi instalează peste un build `0.1.1-test` local → profilurile și setările sunt acolo. Toate testele + analyze + sedilă verzi.
- [ ] **Step 8:** Merge `feature/fundatie` → `develop` → `main`, tag `v0.1.0`, push; jobul `release` verde; trimite proprietarului linkul release-ului pentru testul pe tableta Lenovo (lista de verificat: vocea, fereastra de atingere, sunetele, poarta).
