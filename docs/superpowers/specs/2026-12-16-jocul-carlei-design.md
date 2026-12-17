# Jocul Carlei — design

Data: 2026-12-16 · Stare: ciornă pentru aprobare
Cercetare de bază: `reports/Joc educativ preșcolari Jocul Carlei.md` (note în `research_notes/`).

## 1. Ce este și de ce

Un joc educativ pentru tablete Android, pentru copii de grădiniță de 3–6 ani, băieței și fetițe. În fiecare zi, fiecare copil primește un set nou de fișe de lucru și desene de colorat, potrivite vârstei lui și nivelului pe care îl duce: litere, cifre, calcule, grafisme, labirinturi, unește punctele, harta României. O educatoare virtuală, „doamna educatoare”, vorbește în română cu voce de femeie, îl strigă pe copil pe nume și îl ghidează. Pe lângă fișe, copilul are un telefon de jucărie cu care își sună prietenii animăluțe.

De ce: Carla (și alți copii de pe aceeași tabletă) să exerseze acasă ce face la grădiniță, într-un joc frumos, calm, care nu o lasă să se plictisească (conținut nou zilnic) și nu o frustrează (nivel potrivit, fără eșec).

Succes înseamnă: copilul deschide singur jocul, înțelege fără să știe să citească ce are de făcut, termină setul zilei cu plăcere, iar părintele vede că nivelul crește în timp.

## 2. Obiective, non-obiective, anti-obiective

**Obiective**
- Conținut zilnic nou, generat pe tabletă, aliniat la Curriculumul pentru educație timpurie 2019 și la reperele RFIDT 2024.
- Adaptare reală pe fiecare abilitate a fiecărui copil.
- Folosire completă fără citit: icoane, voce, animații.
- Mai multe profiluri pe o tabletă; datele nu se pierd niciodată la actualizare.
- Interfață modernă, culori calme, optimizată pentru tabletă în modul peisaj.
- Funcționează complet offline; internetul e folosit doar opțional, din zona părintelui, pentru pachete de conținut noi.

**Non-obiective (acum)**
- Telefon sau tabletă în modul portret; iOS; web.
- Conturi online, sincronizare între dispozitive, clasament între copii.
- Recunoașterea vorbirii.
- Scris de mână (cursiv) — în grădiniță se lucrează doar cu litere de tipar.

**Anti-obiective (ar face jocul un eșec chiar dacă „merge”)**
- Presiune de joc: streak-uri, cronometre, personaje care imploră copilul să mai joace, recompense care atrag copilul înapoi.
- Reclame, achiziții în aplicație, urmărire, date despre copil trimise oriunde.
- Feedback negativ: „greșit”, sunete de eșec, pierderea de puncte.
- Stereotipuri de gen (roz/albastru impus, meserii „de fete/de băieți”).
- Supra-stimulare: animații continue, culori țipătoare, muzică tare.

## 3. Constrângeri

- Flutter (stable 3.50.x) + Dart, Android, tablete (țintă 10–11", peisaj). Construit și testat pe această mașină Windows, pe emulator de tabletă.
- Repo public pe GitHub; nicio cheie sau secret în cod.
- Vocea: **doar motorul TTS al tabletei** (Google Speech Services, ro-RO, voce feminină). Fără TTS în cloud.
- Date: SQLite (drift), păstrate la orice actualizare.
- Distribuție: APK la început, Google Play mai târziu — conformitatea Families Policy se pregătește de acum.
- Art: Recraft (plan Basic, plătit — drepturi comerciale) + desene proprii SVG + surse CC0. Fără Freepik/Magnific, unDraw, GADM.
- Diacritice doar cu virgulă (ș, ț), niciodată cu sedilă — verificat automat în CI.
- Flux de lucru: `feature/*` → `develop` → `main`, release prin tag `vX.Y.Z`; totul testat vizual și funcțional pe emulator înainte de commit/push/release.

## 4. Abordări luate în calcul

| Abordare | Ce înseamnă | Compromis |
|---|---|---|
| **A. Motor procedural pe tabletă (aleasă)** | Fișele se generează din cod pe nivelul exact al copilului, cu sămânța copil + dată; desenele de colorat vin dintr-o bibliotecă Recraft curățată în regiuni + scene compuse din piese; pachete noi opționale | Cel mai mult cod de scris, dar combinații practic infinite, adaptare fină și funcționare offline |
| B. Catalog pregenerat la build | Un an de fișe × 3 niveluri, aplicația alege fișa zilei | Aplicație simplă, APK mare, adaptare grosieră |
| C. Pachet zilnic în cloud | GitHub Action generează zilnic cu Recraft, tableta descarcă | Desene mereu noi, dar cere internet zilnic, consumă credite, contrazice offline-first |

Proprietarul a ales **A**.

## 5. Decizii luate de proprietar

1. Offline-first + descărcări opționale de pachete de conținut (fără date despre copil).
2. Setări: copilul alege numele (și înfățișarea) educatoarei; restul e în spatele porții pentru părinte.
3. Distribuție: APK acum, Google Play mai târziu (pregătim conformitatea Families).
4. Vocea: doar TTS-ul tabletei.
5. Nume: listă de nume + scris liber (educatoare: 15–20 nume propuse; copil: ~800 prenume românești propuse, sau orice nume scris de părinte).
6. Profilul are băiețel/fetiță — doar pentru acordul gramatical al laudelor și instrucțiunilor; conținutul e identic, culorile și avatarul se aleg liber.
7. Art: Recraft (plătit) + desene proprii.
8. Conținut: motor procedural pe tabletă.
9. Sunete haioase la apăsarea butoanelor, configurabile în Setări.
10. Telefon de jucărie: formează numere, vorbește liber cu animăluțe; microfonul doar detectează vorbire/liniște, nu înțelege și nu înregistrează.
11. Doamna educatoare: la primul tap pe un buton îi rostește numele, la al doilea tap pe același buton în 3–5 s îl activează; configurabil în Setări.
12. **Fără sunete izolate înregistrate**: tot ce se aude vine din vocea tabletei. Literele se lucrează prin numele literei + cuvinte-exemplu („M ca în mamă, măr”); silabele se rostesc cuvânt cu cuvânt, cu pauze („mă … ră”). Animalele din telefon nu cântă: spun o poezioară peste o melodie instrumentală (CC0).
13. Tableta Carlei este Lenovo (model de confirmat). Proprietarul testează fiecare versiune pe ea, pe lângă testele de pe emulator; microfonul, vocea și temporizarea atingerilor se validează acolo.
14. **Auto Backup Android rămâne pornit** (datele ajung doar în contul Google al tabletei, criptate) + export manual; se declară în politica de confidențialitate.
15. **Limita de timp**: „Încă un joc și apoi facem pauză”, apoi un ecran de pauză calm (educatoarea se odihnește); se continuă doar trecând de poarta pentru părinte. Limita e per copil și se resetează a doua zi.

## 6. Lista completă de funcționalități

Prioritate: **N** = nucleu (prima versiune completă), **E** = extindere (versiunile următoare). Etapele de livrare sunt în §14.

### 6.1 Pornire și profiluri
- N — Ecran de pornire cu numele jocului „Jocul Carlei”, mascota, alegerea profilului (avatare mari, numele rostit).
- N — Creare profil (după poarta pentru părinte): nume (listă cu căutare + scris liber), vârstă (3, 4, 5, 6 ani — sau data nașterii, vârsta se calculează), băiețel/fetiță, avatar (animal sau copil desenat, culoare preferată liberă).
- N — Până la 6 profiluri pe tabletă. Editare și ștergere profil doar după poartă; ștergerea cere confirmare dublă.
- N — Prima rulare: introducere scurtă a doamnei educatoare, verificarea vocii române (vezi §7.3), învățarea gestului cu două atingeri.
- E — „Ziua mea”: la ziua de naștere a copilului, felicitare și un desen special.

### 6.2 Doamna educatoare și vocea
- N — Personaj ilustrat (originală, generată cu Recraft, câteva expresii: zâmbește, vorbește, bucuroasă, gânditoare), prezent în colțul ecranelor de activitate.
- N — Copilul îi alege numele (listă de 15–20 nume rostite + scris liber) și înfățișarea (3–4 variante) din Setările copilului.
- N — Rostește: numele butoanelor, instrucțiunea fiecărei fișe, laude acordate gramatical, numele copilului.
- N — Buton fix „Repetă” (ureche/difuzor) pe fiecare ecran de activitate.
- N — Laude variate, centrate pe efort („Ai lucrat cu răbdare!”, „Ce frumos ai colorat, Carla!”), fără „greșit”.
- N — Ritm puțin mai lent decât normal, pauze între propoziții; viteză și ton reglabile de părinte.

### 6.3 Interacțiunea „ascultă, apoi apasă”
- N — Primul tap pe un buton de navigare: butonul se evidențiază, se rostește numele lui, pornește un inel de numărătoare vizibil.
- N — Al doilea tap pe același buton în fereastra setată (implicit 4 s; 3/4/5 s): butonul se activează.
- N — Al doilea tap sub ~450 ms sau înainte de terminarea rostirii este ignorat (anti-atingeri rapide).
- N — Tap pe alt buton mută „armarea” pe acela. Expirarea ferestrei resetează în liniște.
- N — În interiorul activităților (răspunsuri, colorat, trasat) atingerea e simplă — dubla atingere e doar pentru navigare.
- N — Părintele poate trece pe „o singură atingere” (fără rostire înainte) sau „o singură atingere + rostire”.

### 6.4 Sunete
- N — Sunete haioase la apăsarea butoanelor, 4–5 seturi la alegere în Setări (bule/pop, xilofon, animăluțe, „boing”, clopoței), plus „fără sunete”.
- N — Volum separat pentru: vocea educatoarei, sunetele butoanelor, muzica de fundal. Muzica scade automat cât vorbește educatoarea.
- N — Muzică de fundal calmă, opțională (implicit oprită sau foarte încet).
- N — Surse: Kenney (CC0), Freesound CC0, sunete proprii.

### 6.5 Acasă (meniul copilului)
- N — Ecran „Acasă” cu cel mult 4–6 ținte mari: **Fișele zilei**, **Colorează**, **Joacă-te** (jocuri libere: labirinturi, puzzle, harta), **Telefonul**, **Albumul meu**; Setările copilului ca buton mic.
- N — Butonul „Acasă” mereu vizibil, în același loc; butonul Înapoi al sistemului duce la „Acasă”, nu iese din joc.
- N — Decor care urmează anotimpul și tema zilei (zăpadă în decembrie, mărțișoare în martie).

### 6.6 Fișele zilei (motorul adaptiv)
- N — Set zilnic determinist (sămânță = profil + dată): încălzire ușoară, ~25% recapitulare, ~60% material nou la frontiera nivelului, final ușor și creativ (colorat/trasat). Cel mult două itemi la rând din același domeniu.
- N — Mărimea setului pe vârstă: 3 ani 4–5 itemi, 4 ani 5–6, 5 ani 6–8, 6 ani 8–10.
- N — Tema zilei din calendarul tematic (JSON): anotimp, sărbători (Moș Nicolae, Crăciun, 1 Decembrie, Mărțișor, 8 Martie, Paște, Ziua Copilului, Ziua Iei), proiecte (toamna, animale domestice/sălbatice, meserii, transport, familia, corpul uman, „Vom fi școlari”). Fiecare temă are o „cifră a săptămânii”, o „literă a săptămânii” (inițiala temei) și piese grafice.
- N — Traseu vizual al zilei: un drum cu 4–10 stații; fiecare stație e o fișă; la final — sticker.
- N — Copilul poate ieși oricând; reia de unde a rămas. Setul rămâne același toată ziua.
- N — Scara de sprijin la greșeli: „Mai încearcă!” → evidențiere → jumătate din variante dispar → răspunsul corect pulsează. Fiecare fișă se termină cu succes.
- N — Autoevaluare la final de set (ca în caietele de grădiniță): „Cum ți s-a părut?” — trei fețe.

### 6.7 Catalogul de fișe (generatoare)
Fiecare gen e un generator cu parametri de dificultate. „Vârste” = unde apare tipic.

| # | Fișă | Vârste | Butoane de dificultate | Prioritate |
|---|---|---|---|---|
| 1 | Numără și alege cifra/cantitatea | 3–6 | interval 1–3 → 1–5 → 1–10 → 1–20; obiecte grupate/împrăștiate; 2–4 variante | N |
| 2 | Asociază cifra cu cantitatea (trage/atinge) | 4–6 | interval, număr de perechi | N |
| 3 | Mai multe / mai puține / tot atâtea | 3–6 | diferență mare → mică, număr de obiecte | N |
| 4 | Adunări și scăderi cu imagini | 5–6 | până la 5 → 10; cu imagini → cu cifre și imagini | N |
| 5 | Vecinii numerelor, ordonare crescător/descrescător | 5–6 | interval, lungime șir | E |
| 6 | Forme geometrice: recunoaște, sortează | 3–6 | cerc → pătrat → triunghi → dreptunghi; 1 → 2 criterii | N |
| 7 | Culori: colorează după cod / alege culoarea | 3–5 | 2 → 6 culori | N |
| 8 | Mărimi: mare–mic, lung–scurt, ordonare | 3–5 | 2 → 5 obiecte | N |
| 9 | Continuă șirul (modele) | 4–6 | AB → AAB → ABB → ABC; culori → forme → obiecte | N |
| 10 | Caută intrusul | 3–6 | 3 → 5 obiecte; criteriu evident → subtil | N |
| 11 | Sortează pe categorii (fructe/legume, animale domestice/sălbatice) | 3–6 | 2 → 3 categorii; 4 → 9 obiecte | N |
| 12 | Unește perechile / unește cu umbra | 3–6 | 2 → 6 perechi; identic → umbră → literă mare–mică | N |
| 13 | Poziții spațiale: sus/jos, în/pe/sub, stânga/dreapta | 3–6 | 2 → 4 poziții | E |
| 14 | Labirint „Ajută-l pe X să ajungă la Y” | 3–6 | grilă 3×3 cu un singur drum → 8×8; teme | N |
| 15 | Unește punctele | 4–6 | 5 → 30 puncte; cu cifre 1–5 → 1–20 | N |
| 16 | Grafisme pe linie punctată | 3–6 | puncte → verticale/orizontale → oblice → cercuri → valuri/zigzag → cârlige → bucle/zale → spirale | N |
| 17 | Trasează litera mare de tipar | 4–6 | cu ghid de săgeți → fără; litere: întâi din propriul nume, apoi litera săptămânii | N |
| 18 | Trasează litera mică de tipar și cifrele | 5–6 | ca mai sus | N |
| 19 | Cu ce începe? „M ca în mamă — care imagine începe la fel?” (litera + cuvinte-exemplu, fără sunet izolat) | 4–6 | 2 → 4 imagini; inițiale distincte → apropiate | N |
| 20 | Silabe: bate din palme (atinge tobița) — cuvântul rostit întreg, apoi pe silabe cu pauze | 4–6 | 1 → 4 silabe | N |
| 21 | Literă mare ↔ literă mică | 5–6 | 2 → 6 perechi | E |
| 22 | Prima literă a cuvântului (imagine + litere) | 5–6 | 2 → 4 variante | E |
| 23 | Citește cuvântul cu imagine (cuvinte de 2–4 litere) | 6 | lungime cuvânt | E |
| 24 | Găsește diferențele | 4–6 | 2 → 6 diferențe | E |
| 25 | Puzzle din imagine | 3–6 | 2 → 4 → 9 → 16 piese | N |
| 26 | Tangram / compune forma din piese | 5–6 | 3 → 7 piese, cu/fără contur | E |
| 27 | Simetrie: completează jumătatea | 5–6 | grilă simplă → desen | E |
| 28 | Anotimpuri, momentele zilei, vremea, zilele săptămânii | 3–6 | ordonare 2 → 4/7 | E |
| 29 | Harta României — fișe (vezi §6.9) | 5–6 | — | N |

### 6.8 Colorat și desen
- N — Pagini de colorat pe **regiuni închise** (SVG): atingi o regiune → se umple cu culoarea aleasă. Paletă mare de culori cu buline mari; culoarea selectată se vede clar.
- N — Dificultatea paginii după vârstă: 5–12 regiuni la 3–4 ani, 15–30 la 5 ani, 20–60 la 6 ani.
- N — „Desenul zilei” în setul zilnic + galerie de pagini pe categorii (animale, personaje, peisaje, vehicule, forme, sărbători, harta) pentru colorat liber.
- N — Biblioteca de start: ~200–300 de pagini generate cu Recraft și curățate (contururi închise, regiuni etichetate), plus scene compuse procedural din piese (fundal + personaj + obiecte, sămânță = zi).
- N — Unelte: umplere, pensulă liberă (trăsături netede), radieră, „anulează”, „ia de la capăt”, stickere (din album), mărime pensulă (3 trepte).
- N — Moduri speciale: „colorează după cod” (cifră/culoare), sclipici/curcubeu ca culoare-surpriză.
- N — Salvare automată; lucrările terminate merg în „Albumul meu”; părintele le poate salva în galeria tabletei.
- E — Desen liber pe foaie albă și „copiază desenul”.
- E — Motive populare generate geometric (ie, ouă încondeiate) pentru Ziua Iei și Paște.

### 6.9 Harta României
- N — Hartă iconică pentru copii: conturul țării, Carpații, Dunărea cu Delta, Marea Neagră, București, câteva animale/simboluri pe regiuni, un ac pentru „orașul meu” (ales de părinte).
- N — Explorare: atingi un element → educatoarea spune ce e („Aici sunt munții Carpați”).
- N — Fișe: colorează drapelul (albastru, galben, roșu), puzzle cu 4–9 piese mari, „unește animalul cu locul”, labirint cu vaporul pe Dunăre, forme de relief (câmpie/deal/munte) și ape (izvor/râu/lac/mare).
- E — Puzzle cu județele (42 de piese), doar ca mod avansat pornit de părinte.
- Sursă date: Natural Earth (domeniu public), simplificat cu mapshaper.

### 6.10 Joacă-te (jocuri libere)
- N — Labirinturi, puzzle, unește punctele, harta — la alegere, fără să conteze la nivel (sau cu actualizare redusă).
- E — Memorie (perechi de cartonașe), „Ce lipsește?”, xilofon/pian cu animale.

### 6.11 Telefonul
- N — Telefon de jucărie pe ecran, cât un telefon real mărit: tastatură 0–9, *, #, buton verde/roșu, ecran cu cifrele formate (fiecare cifră e rostită la apăsare — exersează cifrele).
- N — **Agenda**: 8–12 prieteni animăluțe (Iepurilă, Ursulețul, Pisicuța, Cățelușul, Vulpița, Bufnița, Rățușca, Ariciul…), fiecare cu poză, nume și un număr de 3 cifre afișat mare. Atingi poza → numărul se formează singur; sau copilul îl formează cifră cu cifră.
- N — **Convorbire**: animalul răspunde („Alo! Bună, Carla!”), salută pe nume, pune întrebări, apoi **așteaptă rândul**: microfonul detectează doar când copilul vorbește și când tace (≈1,5 s de liniște) — fără recunoaștere, fără înregistrare, nimic salvat. Dacă nu vorbește nimeni ~6 s, animalul continuă singur.
- N — Fiecare animal are personalitate, voce proprie (TTS-ul tabletei cu ton și viteză diferite) și scenarii: salut, întrebare despre zi, glumă, ghicitoare, poezioară spusă peste o melodie, mini-provocare („Numără cu mine până la 5!”), la revedere. Scenariile se rotesc, ca o convorbire să nu se repete prea des; tema zilei se strecoară în dialog („Ai văzut zăpada?”).
- N — **112**: lecție blândă despre urgențe („112 se sună doar când e o urgență adevărată, cu un adult”) — nu sună nicăieri.
- N — Număr necunoscut: un personaj haios („Alo, aici e Pisoiul Greșit! Miau, cred că ai greșit numărul!”) sau „numărul format nu există” spus amuzant.
- N — Animalul o poate suna și el pe Carla (apel primit cu sonerie) o dată pe zi, ca surpriză — doar când copilul e în meniu, nu în timpul unei fișe; se poate dezactiva.
- N — Istoric de apeluri cu pozele prietenilor.
- E — Apel video: animalul animat pe ecran (Rive) în timpul convorbirii.
- E — Prieteni noi în pachete de conținut.
- Permisiuni: microfon (RECORD_AUDIO), cerut doar la primul apel, cu explicație pentru părinte; nicio permisiune de telefonie reală.

### 6.12 Recompense și album
- N — După fiecare set: un sticker nou în „Albumul meu” (pagini tematice: animale, sărbători, vehicule…).
- N — Stickerele se folosesc în colorat.
- N — Galerie cu desenele colorate.
- N — Fără monede, fără magazin, fără streak-uri, fără clasamente.
- N — Sfârșit blând de sesiune: „Încă un joc și apoi facem pauză” la atingerea timpului setat de părinte, apoi ecran de pauză calm; continuarea doar prin poarta pentru părinte; limita e per copil, se resetează a doua zi.

### 6.13 Setările copilului (fără poartă)
- N — Numele și înfățișarea doamnei educatoare.
- N — Avatarul și culoarea preferată.
- N — Setul de sunete pentru butoane.

### 6.14 Zona părintelui (după poartă)
- N — **Poartă**: o adunare cu două cifre rostită și scrisă, cu 4 variante mari, diferită de fiecare dată.
- N — Profiluri: creare, editare, ștergere.
- N — Progres per copil: harta abilităților (numere, forme, logică, sunete și litere, grafisme, lumea), ce a lucrat în ultimele 7/30 zile, timp de joc, desenele.
- N — Ajustare nivel per domeniu: „mai ușor / potrivit / mai greu”.
- N — Timp de joc: limită zilnică (implicit pe vârstă: 15/20/25/30 min), memento de pauză.
- N — Interacțiune: fereastra de dublă atingere (3/4/5 s), mod o singură atingere, viteza și tonul vocii, volume.
- N — Vocea: starea vocii române (instalată/lipsă), buton „Instalează vocea română”, alegerea vocii feminine dintre cele disponibile, „ascultă un exemplu”.
- N — Telefonul: pornit/oprit, apel-surpriză pornit/oprit, microfon.
- N — „Ține copilul în joc”: mod ecran complet + ghid ilustrat pentru fixarea aplicației (App pinning) cu PIN.
- N — Copie de siguranță: export/import al bazei de date într-un fișier ales de părinte (SAF).
- N — Despre: versiune, credite și licențe ale asseturilor, politica de confidențialitate.
- N — Pachete de conținut: verifică/descarcă pachete noi (internet doar aici, sursă fixă, verificare hash).
- N — Varianta GitHub: „Verifică actualizări” din GitHub Releases (doar aici, doar la cerere). Varianta Play: fără auto-update propriu.
- E — Diagnostic local al modelului adaptiv (pentru calibrare).

## 7. Cum funcționează părțile cheie

### 7.1 Motorul zilei
- **Graf de abilități** cu trei ramuri principale + lumea: Numere (subitizare 1–3 → numărare cu corespondență → cardinalitate → cifre 1–5 → comparare → +/− până la 5 → cifre 6–10 → +/− până la 10 → 11–20); Comunicare (rimă → silabe → sunet inițial → litere mari → literă ↔ sunet → litere mici → cuvinte); Grafisme (puncte → linii → oblice → curbe → valuri → cârlige → bucle → spirale → litere); Logică și forme (culori, mărimi, forme, sortare, șiruri, intrus); Lumea (anotimpuri, vreme, harta).
- **Elo per abilitate** (Klinkenberg 2011, Pelánek 2016): P = 1/k + (1−1/k)·σ(θ−d); θ += K·(scor − P); K = max(0,2; 1/(1+0,05·n)) + min(0,3; zile_pauză/30); greșelile cu factor 0,6; scor gradat 1,0 / 0,7 / 0,4 / 0,0 după numărul de ajutoare; timpul nu penalizează.
- **Țintă de reușită** P_t ~ N(0,80; 0,07) limitată la [0,65; 0,95]; itemul ales e cel cu |P − P_t| minim, cu tragere la sorți între primii trei.
- **Pornire la rece** din vârstă + plasare scurtă în primele 2 sesiuni.
- **Recapitulare Leitner** 1–2–4–7–14 zile.
- **Filtre de zgomot**: atingeri înainte de terminarea instrucțiunii, ≥3 atingeri/s, „toate variantele pe rând” → nu actualizează θ. Abandonul = semnal de frustrare (următoarea sesiune începe mai ușor), nu greșeală.
- **Dificultatea itemilor** se calculează din parametrii generatorului (calibrare manuală), nu se învață.
- Coloratul nu modifică θ.
- Toate pragurile sunt valori de pornire, ajustabile; calibrarea se face prin testare în familie.

### 7.2 Generatoarele
- O interfață comună `GeneratorFisa`: primește abilitatea, nivelul (parametri), tema zilei, sămânța → întoarce o fișă (descriere declarativă: elemente, poziții, răspuns corect, text rostit) + dificultatea estimată d.
- Randarea fișei e separată de generare → generatoarele se testează unitar (aceeași sămânță = aceeași fișă; răspunsul există și e unic).
- Labirinturi: recursive backtracker cu sămânță; la 3 ani un singur drum.
- Unește punctele: puncte eșantionate de-a lungul conturului SVG (PathMetric).
- Trasare: date de traseu per literă/cifră (JSON: trăsături ordonate, puncte normalizate), scrise manual pentru toate literele românești, inclusiv Ă, Â, Î, Ș, Ț; verificare: punct de start, toleranță de distanță, acoperire ≥ ~80%.
- Pictogramele obiectelor numărate/sortate: bibliotecă proprie de ilustrații (Recraft + Fluent/Noto/Twemoji ca rezervă), cu metadate: nume rostit, gen gramatical, categorie, sunet inițial, număr de silabe.

### 7.3 Vocea
- `flutter_tts` cu motorul Google (`com.google.android.tts`), limba ro-RO; se alege automat o voce feminină (după lista `getVoices`, preferând vocile locale, nu cele care cer rețea).
- La prima pornire și în zona părintelui: dacă româna lipsește, ghid + intent nativ `ACTION_INSTALL_TTS_DATA`; dacă motorul Google lipsește, link către Play.
- Textele rostite sunt șabloane cu acord gramatical (băiețel/fetiță, gen și număr pentru obiecte: „doi pești”, „două mere”); numerele scrise în litere.
- Animalele din telefon: aceeași voce cu pitch/rate diferite per personaj.
- Rezervă: dacă nu există nicio voce română, textul apare scris mare și se joacă doar cu sunete (cazul e semnalat părintelui).

### 7.4 Microfonul la telefon
- Detecție de activitate vocală pe nivelul de energie al semnalului (fără recunoaștere), praguri adaptate la zgomotul de fond măsurat la începutul apelului.
- Audio procesat doar în memorie, niciodată salvat sau trimis.
- Fără permisiune: telefonul merge în mod „animalul povestește” (așteaptă câteva secunde între replici).

## 8. Date și persistență
- **drift** (SQLite), cu `make-migrations`: dump de schemă versionat în git, migrații pas cu pas, teste de migrare în CI. Nicio migrare nu șterge date ale copilului.
- Baza copilului separată de conținut: tabele de profil, setări, abilități (θ, n, ultima dată, cutie Leitner), răspunsuri (jurnal compact), seturi zilnice, desene salvate (regiune→culoare + trăsături), stickere, apeluri. Conținutul (calendar, pagini, prieteni) vine din asseturi/pachete și se poate reconstrui oricând.
- Auto Backup Android (activ, decizia proprietarului; doar baza copilului, nu conținutul reconstruibil) + export/import manual.
- Android minim: 8.0 (API 26); țintă: cel mai nou API cerut de Play.
- Keystore-ul de semnare păstrat în siguranță (în afara repo-ului, copie de rezervă); fără el actualizările nu se pot instala peste versiunea veche.

## 9. Conținut și asseturi
- **Bugetul Recraft** (869 credite la 2026-12-16): personajele (educatoarea, mascota, prietenii din telefon, copii), obiectele pentru fișe și ~100 de pagini de colorat de calitate; restul paginilor vin din desene proprii SVG și scene compuse procedural. Curățarea în regiuni e automată (script), verificată vizual de constructor; proprietarul vede doar rezultatul.
- **Recraft** (plan Basic): pagini de colorat line-art, personaje (educatoarea, mascota, prietenii din telefon, copii băieți și fete), obiecte pentru fișe, decoruri sezoniere — într-un stil unitar (stil Recraft salvat). Pipeline: generare vectorială → curățare (închidere goluri, comasare regiuni minuscule, etichetare regiuni) → metadate → verificare vizuală.
- Desene proprii SVG pentru forme, piese de scene, motive populare.
- CC0: Openclipart, Kenney (grafică + sunete); MIT/Apache: Fluent Emoji, Noto Emoji; CC BY: Twemoji (credit). OpenMoji doar izolat, cu LICENSE propriu (dacă e folosit).
- Fonturi: Andika (interfață și litere de tipar pentru copii, OFL), Fredoka sau Baloo 2 pentru titluri (OFL) — verificate pentru ș/ț cu virgulă.
- Fiecare folder de asseturi are LICENSE propriu; toate creditele în „Despre”.
- Pachete de conținut descărcabile: zip semnat cu hash, găzduit în GitHub Releases (repo de conținut), cu manifest de versiune.

## 10. Design vizual
- Tabletă, peisaj, ecran complet (immersive).
- Paletă calmă, caldă, pasteluri saturate moderat, fundal deschis; contrast bun; fără roz/albastru pe gen.
- Ținte tactile 128–160 dp, cel mult 4–6 alegeri pe ecran, nimic interactiv în ultimii 24–32 dp de la margine.
- Animații scurte între itemi, nu în timpul lor; confetti discret la final de set.
- Faza de design (înainte de cod): design system (culori, tipografie, componente), machete pentru ecranele principale (Acasă, traseul zilei, o fișă, colorat, telefon, zona părintelui), prototip clicabil — validate de proprietar.
- **Iconița jocului**: drăguță, recognoscibilă la dimensiuni mici, în paleta jocului (2–3 variante propuse, proprietarul alege).

## 11. Arhitectură tehnică (decizia constructorului, cu propunere)
- Flutter 3.50.x, Dart; state: Riverpod; navigare: go_router.
- Pachete: drift, flutter_svg / vector_graphics, flutter_tts, audioplayers sau just_audio, perfect_freehand, gal, rive, lottie, flutter_animate, confetti, record (sau mic_stream) pentru nivelul microfonului, intl.
- De evitat: floodfill_image, tracing_game, sqlite3_flutter_libs (EOL).
- Structură: `lib/core` (voce, sunete, db, tema), `lib/motor` (graf abilități, Elo, set zilnic, calendar), `lib/fise/<gen>` (generator + ecran), `lib/colorat`, `lib/harta`, `lib/telefon`, `lib/parinte`, `lib/profil`.
- Teste: unitare pentru motor și generatoare, widget/golden pentru ecrane, migrații drift, verificare anti-sedilă; testare pe emulator de tabletă (vizual + funcțional) înainte de orice commit pe develop. Valorile greu de validat pe emulator (pragurile microfonului, fereastra de atingere, anti-atingeri rapide, vocea) sunt configurabile și se reglează după testul proprietarului pe tableta Lenovo.
- Puncte de aprobare ale proprietarului: designul și prototipul (etapa 0), alegerea iconiței, verificarea pe tableta reală la fiecare release.
- CI: GitHub Actions (analiză, teste, build APK); release pe tag.
- Două variante de build: `github` (cu „Verifică actualizări”) și `play` (fără).
- Licența codului: MIT.

## 12. Conformitate
- Fără reclame, fără analytics, fără SDK-uri de urmărire, fără AD_ID, fără locație.
- INTERNET folosit doar din zona părintelui (pachete, actualizări).
- RECORD_AUDIO doar pentru detecția de vorbire la telefon; declarat în politica de confidențialitate și în Data safety.
- Politică de confidențialitate RO/EN, publicată (GitHub Pages) și inclusă în „Despre”.
- Pregătit pentru Google Play Families: vârsta-țintă 3–5 / 6–8, API țintă la zi.

## 13. Calluri făcute de designer (de verificat de proprietar)
- Licența codului MIT.
- Până la 6 profiluri.
- Ecranul Acasă cu 5 intrări (Fișele zilei, Colorează, Joacă-te, Telefonul, Albumul meu).
- Poarta pentru părinte = adunare cu două cifre.
- Fereastra implicită de dublă atingere 4 s; anti-atingeri rapide 450 ms.
- Harta: iconică în nucleu, județele doar ca mod avansat.
- Animalul sună singur o dată pe zi (se poate opri).
- Două variante de build (github cu „Verifică actualizări”, play fără).
- Bugetul Recraft împărțit ca în §9.

## 14. Ce rămâne la latitudinea constructorului
Structura exactă a codului, alegerile între pachete echivalente, formatul intern al fișelor, numărul exact de pagini în biblioteca de start, textele exacte ale dialogurilor și laudelor (în română, revizuite), animațiile, numerele de telefon ale animalelor, ordinea internă a sarcinilor în fiecare etapă.

## 15. Etape de livrare (propunere)
0. **Design**: design system, machete, prototip clicabil, iconiță → aprobare.
1. **Fundație**: proiect, repo public, CI, tema, baza de date + migrații, profiluri, poarta pentru părinte, vocea + „ascultă, apoi apasă”, sunetele butoanelor, Acasă.
2. **Motorul zilei + primele fișe**: graf abilități, Elo, set zilnic, calendar tematic, traseul zilei, scara de sprijin; fișele 1, 3, 6, 7, 10, 12, 14.
3. **Colorat**: pipeline Recraft, biblioteca de start, colorat pe regiuni, unelte, album și stickere.
4. **Litere și grafisme**: trasare (date pentru toate literele și cifrele), grafisme, sunet inițial, silabe; fișele 2, 4, 8, 9, 11, 15–20, 25.
5. **Telefonul**: tastatură, agendă, convorbiri cu detecție de vorbire, 112, apel-surpriză.
6. **Harta României** + zona părintelui completă (progres, timp de joc, backup, pinning, pachete, actualizări).
7. **Extinderi (E)** și pregătirea pentru Google Play.
