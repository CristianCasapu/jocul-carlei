# Curriculumul, Elo și vocile pregenerate construiesc Jocul Carlei

„Jocul Carlei” se poate construi ca aplicație Flutter offline aproape în întregime din pachete open-source mature și permisive. Trei piese nu există gata făcute și trebuie create de la zero: generatorul de fișe și planșe aliniat la curriculum, modelul adaptiv de dificultate și vocea feminină „doamna educatoare”. Conținutul este bine ancorat. Curriculumul pentru educația timpurie (OM 4694/2019) și Reperele fundamentale (RFIDT) revizuite în 2024 dau praguri concrete pe vârste: cantități 1–3 la grupa mică, 1–5 la mijlocie și 1–10 cu adunări și scăderi ilustrate la grupa mare. La ieșirea din grădiniță copilul recunoaște literele de tipar mari și mici și le leagă de sunete. Pentru adaptare, cel mai bine documentat model care rulează local este sistemul Elo din Math Garden. Recomandarea este un rating per abilitate, cu țintă de reușită de circa 80% și scor gradat după numărul de indicii, salvat în SQLite. Vocea este verigă critică: **nu am găsit nicio voce feminină română on-device cu licență curată**. Soluția robustă este pregenerarea la build a tuturor frazelor fixe cu o voce cloud neurală (Google are 14 voci feminine ro-RO Chirp 3: HD, cu 1 milion de caractere gratuite pe lună), stocate ca Opus, circa 15 MB pentru 2.000 de clipuri. Numele educatoarei se alege dintr-o listă fixă de nume pregenerate. Profilurile supraviețuiesc actualizărilor dacă folosiți drift cu migrații generate și testate automat, și aceeași cheie de semnare la fiecare APK. Conformitatea e simplă cât timp nicio dată nu pleacă de pe tabletă. Google Play Families cere totuși politică de confidențialitate, formular Data safety și lipsa identificatorului de publicitate. Descărcarea opțională a pachetelor de conținut aduce permisiunea INTERNET, deci trebuie pusă în spatele porții parentale. Tiparul „prima atingere spune numele, a doua în 3–5 s activează” nu a fost testat științific cu preșcolari, așa că trebuie construit după reguli defensive și tratat ca experiment configurabil.

## Curriculumul 2019 fixează conținutul: 1–3 la grupa mică, 1–10 la grupa mare

Curriculumul aprobat prin OMEN 4694/2.08.2019 acoperă vârsta 0–6 ani ([edu.ro](https://www.edu.ro/node/3426)). Are cinci domenii de dezvoltare: fizică, socio-emoțională, capacități de învățare, limbaj și premisele citirii și scrierii, dezvoltare cognitivă și cunoașterea lumii. Acestea se predau prin cinci domenii experiențiale (DLC, DȘ, DOS, DEC, DPM), organizate în proiecte tematice ([Curriculum 2019](https://isj.vs.edu.ro/download/Curriculum-ET_2019_aug.pdf)). Problema pentru un generator pe vârste este că **documentul formulează comportamentele pentru tot intervalul 3–6 ani, fără ținte pe an**. Țintele concrete vin din trei surse. Prima sunt cele două fișe oficiale de apreciere, de la intrarea și de la ieșirea din grădiniță. A doua sunt benzile RFIDT 2024, de 37–60 și 61–84 de luni ([RFIDT 2024](https://edu.ro/sites/default/files/_fi%C8%99iere/Minister/2024/div/Repere_fundamentale_educatie_timpurie_2024.pdf)). A treia este succesiunea din planificările editurilor. Fișa de ieșire cere ca un copil de 6 ani să recunoască „litere mari/mici de tipar” și să le asocieze cu sunetul, să numere „cu ușurință până la 10/20”, să grupeze după două criterii simultan, să creeze și să copieze forme și să se concentreze 20 de minute fără supraveghere ([Curriculum 2019, Anexa 4](https://isj.vs.edu.ro/download/Curriculum-ET_2019_aug.pdf)). La intrare, un copil de circa 3 ani face puzzle de 3–6 piese, numără 1–3/5 obiecte și identifică cercul.

Planificările Editurii Diana pentru 2025 arată ritmul real de la clasă. La grupa mică, primul semestru e dedicat culorilor, mărimilor și formelor, iar numerele 1, 2 și 3 vin abia între ianuarie și mai ([Diana grupa mică](https://cdn.contentspeed.ro/0754242992.websales.ro/cs-content/cs-docs/1950_Planificare%20grupa%20mica%20Editura%20Diana%202025.pdf)). La mijlocie se lucrează „mai multe, mai puține, tot atâtea” și ordonarea, apoi cifrele 1–5, cu „operații matematice în limitele 1-5” în iunie ([Diana grupa mijlocie](https://cdn.contentspeed.ro/0754242992.websales.ro/cs-content/cs-docs/1951_Planificare%20grupa%20mijlocie%20Editura%20Diana%202025.pdf)). La grupa mare se predă câte o cifră la una-două săptămâni, de la 1 în noiembrie până la compunerea numărului 10 în mai ([Diana grupa mare](https://cdn.contentspeed.ro/0754242992.websales.ro/cs-content/cs-docs/1952_Planificare%20grupa%20mare%20Editura%20Diana%202025.pdf)). Tabelul de mai jos sintetizează ce poate genera aplicația pentru fiecare vârstă, combinând indicatorii RFIDT cu aceste secvențe. Împărțirea pe ani este interpolare proprie, fiindcă sursele oficiale dau doar două benzi.

| Vârsta | Numere și logică | Forme, spațiu, șiruri | Comunicare: sunete și litere | Grafisme și scris | Lumea și harta |
|---|---|---|---|---|---|
| 3 ani | cantități 1–3 (până la 5), mult–puțin, mare–mic | cerc, apoi pătrat; grupare după culoare; sus/jos, în/pe | doar oral: cuvinte la fel/diferite | puncte, linii verticale și orizontale; colorat fără respectarea conturului | vremea (soare, ploaie, ninsoare) |
| 4 ani | 1–5, tot atâtea, ordinal până la 5, compunerea lui 4–5 | cerc, pătrat, triunghi; șir AB; față/spate | sunetul inițial cu imagini; literele din propriul nume; silabe orale | linii oblice, cercuri, valuri; începe să respecte conturul | anotimpuri, momentele zilei |
| 5 ani | cifrele 1–10, vecinii numerelor, crescător/descrescător, +/− până la 5 cu imagini | dreptunghi, forme combinate, sortare după 2 criterii, șiruri ABB/ABC | silabe 1–4, sunet inițial și final, litere mari de tipar | cârlige, zale, bucle, spirale, litere mari de tipar | câmpie/deal/munte, izvor/râu/lac/mare |
| 6 ani | +/− până la 10, numărat până la 20 | cerc–sferă, pătrat–cub, model creat și descris | litere mici de tipar ↔ sunet, citirea cuvintelor cu imagine | litere mici de tipar, cifre, propriul nume | hartă pentru copii, semne convenționale |

Surse: [RFIDT 2024](https://edu.ro/sites/default/files/_fi%C8%99iere/Minister/2024/div/Repere_fundamentale_educatie_timpurie_2024.pdf), [Diana grupa mare](https://cdn.contentspeed.ro/0754242992.websales.ro/cs-content/cs-docs/1952_Planificare%20grupa%20mare%20Editura%20Diana%202025.pdf).

### Genurile de fișe sunt deja standardizate în practica educatoarelor

Generatorul nu trebuie să inventeze tipuri de exerciții. Repertoriul din planificări și caiete este stabil și cuprinde:

| Grup | Tipuri de fișe |
|---|---|
| Colorare și marcare | colorează după cod, încercuiește |
| Asociere | unește perechi sau umbre, unește punctele |
| Logică | caută intrusul, continuă șirul, ordonează, sortează |
| Numere | numără și scrie cifra |
| Spațiu și grafism | poziții spațiale, exercițiu grafic pe linie punctată |
| Sunete | sunetul inițial, silabe prin bătăi din palme |
| Construcție | puzzle, tangram |

**Labirintul apare aproape săptămânal la toate trei grupele**, de fiecare dată „îmbrăcat” în tema zilei: „Ajută-l pe Moș Nicolae să ajungă la ghetuță”, „Drumul lui Moș Crăciun” ([Diana grupa mare](https://cdn.contentspeed.ro/0754242992.websales.ro/cs-content/cs-docs/1952_Planificare%20grupa%20mare%20Editura%20Diana%202025.pdf)). Caietele Paralela 45 încheie fiecare fișă cu o autoevaluare: „Încercuiește imaginea care te reprezintă la sfârșitul activității” ([Paralela 45](https://www.clb.ro/userdocspdf/145/Pages-from-Grupa-mijlocie_4-5-ani_LR_INTERIOR_3175-6.pdf)). Este un element de feedback ieftin pe care educatoarele îl cunosc deja. Fiecare gen are aceiași parametri de dificultate. Pentru un preșcolar de 3–4 ani, valorile sunt 2–3 variante, un singur criteriu, perechi identice și un labirint cu un singur drum. La 5–6 ani, valorile cresc la 4–6 variante, două criterii, asociere cifră–cantitate sau literă mare–mică și o grilă de 6×6 până la 8×8. Sursele nu dau numere oficiale de itemi pe fișă. Valorile acestea sunt inferențe din indicatori și trebuie calibrate.

### Litere de tipar mari întâi, niciodată de mână înainte de școală

În grădiniță copiii lucrează cu **litere de tipar, începând cu majusculele din propriul nume**. Scrisul de mână se introduce abia în clasa I, în paralel cu tiparul, după o reluare a elementelor grafice ([Litera CLR clasa I](https://edu.litera.ro/manuale/2023_CLR1/2023_545_CLR1_planificare.pdf); [ISJ Dâmbovița, clasa pregătitoare](https://old.isj-db.ro/static/files/RED/2.PRIMAR/Proiectare_orientativa_CP.pdf)). Nu există o ordine ministerială a literelor pentru preșcolari. Manualul Litera începe cu a, m, u, n, o, r, apoi i, e, c, ă, l, dar ordinea diferă de la o editură la alta. Diana leagă „litera săptămânii” de inițiala temei: N pentru Moș Nicolae, C pentru colinde, Z pentru zăpadă. Aplicația ar trebui să urmeze aceeași logică, care antrenează și sunetul inițial. Ă, Â, Î, Ș și Ț sunt litere distincte și au nevoie de date proprii de trasare.

Grafismele preced literele și sunt mereu integrate într-un desen: „Mustățile cepei” pentru linii verticale, „Ploaia dusă de vânt” pentru oblice, „Saltul iepurelui” pentru arce, „Lanțul lui Grivei” pentru zale ([Diana grupa mică](https://cdn.contentspeed.ro/0754242992.websales.ro/cs-content/cs-docs/1950_Planificare%20grupa%20mica%20Editura%20Diana%202025.pdf); [Diana grupa mijlocie](https://cdn.contentspeed.ro/0754242992.websales.ro/cs-content/cs-docs/1951_Planificare%20grupa%20mijlocie%20Editura%20Diana%202025.pdf)). De aici rezultă o progresie bună pentru trasare: puncte → verticale și orizontale → oblice → cercuri și curbe → valuri și zigzag → cârlige → bucle și zale → spirale → litere de tipar.

### Calendarul tematic leagă planșa zilei de sărbători și anotimpuri

Grădinițele lucrează pe proiecte sezoniere. Pentru grupa mare, calendarul Diana are toamna și vremea în septembrie–octombrie, timpul, dinozaurii, spațiul și „România, țară europeană” în noiembrie, iar în decembrie Moș Nicolae, colindele și Moș Crăciun. Urmează iarna și animalele, apoi Mărțișorul, mama, cartea și primăvara, Paștele, transportul, „Excursie la munte” și „Pe malurile Dunării”, iar finalul anului e „Vom fi școlari” ([Diana grupa mare](https://cdn.contentspeed.ro/0754242992.websales.ro/cs-content/cs-docs/1952_Planificare%20grupa%20mare%20Editura%20Diana%202025.pdf)). **Pentru azi, 16 decembrie 2026, conținutul aliniat pentru un copil de grupă mare ar fi cifra 5, litera C, labirintul lui Moș Crăciun și un șir de globuri pe ghirlandă.** Sărbătorile religioase apar standard în planificări. Aplicația le poate trata cultural (colinde, brad, ouă încondeiate) și poate păstra alternative laice (iarnă, zăpadă). Datele anului școlar 2026–2027 și data Paștelui ortodox din 2027 nu au fost verificate și trebuie confirmate pe edu.ro.

### Harta României înseamnă relief și ape, nu județe

La 61–84 de luni, RFIDT cere ca copilul să deosebească formele de relief (câmpie, deal, munte) și tipurile de ape (izvor, râu, lac, mare) și să „studieze o hartă pentru copii” ([RFIDT 2024](https://edu.ro/sites/default/files/_fi%C8%99iere/Minister/2024/div/Repere_fundamentale_educatie_timpurie_2024.pdf)). Fișa de ieșire adaugă semnele convenționale pentru ape și munți, plus orașul și țara în care s-a născut copilul. În planificări, harta apare ca puzzle și desen în săptămâna 1 Decembrie, alături de drapel și imn, și în modulele de primăvară despre munte și Dunăre. **Nicio sursă preșcolară nu cere județe, regiuni istorice sau vecini.** Recomand ca harta de bază să fie iconică: conturul țării, arcul Carpaților, Dunărea până la Deltă, Marea Neagră, steaua Bucureștiului și un ac pentru orașul copilului. Fișele asociate pot fi „colorează drapelul” (albastru, galben, roșu de la stânga la dreapta), „unește animalul cu locul” și un labirint cu vaporul pe Dunăre. Un puzzle cu 4–9 piese mari se potrivește la 5–6 ani. Puzzle-ul cu 42 de județe rămâne opțional, eventual într-un mod pentru părinți.

### Genul copilului schimbă tonul, nu conținutul

RFIDT 2024 cere explicit adulților să evite stereotipurile de gen („Fetele sunt drăguțe, băieții sunt puternici”) și să reacționeze la fel față de copii indiferent de gen ([RFIDT 2024](https://edu.ro/sites/default/files/_fi%C8%99iere/Minister/2024/div/Repere_fundamentale_educatie_timpurie_2024.pdf)). În practică, planificările pun constant în pereche un personaj băiat și unul fată. De aici rezultă câteva reguli concrete pentru aplicație. Fiecare planșă are o distribuție mixtă de personaje. Meseriile sunt ilustrate de ambele genuri. Nu se folosește codul roz/albastru. Lauda e neutră („Ai lucrat cu răbdare!”), ceea ce elimină și problema acordului gramatical în română. Timpul de ecran contează și el: RFIDT recomandă cel mult o oră pe zi pentru 2–5 ani, cu adultul alături și pauze de 15–20 de minute. OMS recomandă tot cel mult o oră de ecran sedentar la 2–4 ani, „și mai puțin e mai bine” ([OMS 2019](https://www.who.int/news/item/24-04-2019-to-grow-up-healthy-children-need-to-sit-less-and-play-more)). O activitate de grădiniță durează în medie 5–30 de minute și până la 35 la grupa mare ([Curriculum 2019](https://isj.vs.edu.ro/download/Curriculum-ET_2019_aug.pdf)).

## Un model Elo cu țintă de 80% ține fiecare copil în zona potrivită

Singurul algoritm adaptiv pentru copii publicat și evaluat științific este cel din Math Garden (Rekentuin). Este un model de tip Elo care actualizează după fiecare răspuns abilitatea copilului θ și dificultatea itemului d ([Klinkenberg et al. 2011](https://dare.uva.nl/id/de65bb65-d198-4dbc-ac7b-bc25ca23e627)). Probabilitatea de reușită este P = 1/(1+e^−(θ−d)). Actualizarea este θ := θ + K·(răspuns − P). La itemii cu k variante se adaugă o corecție pentru ghicit: P = 1/k + (1−1/k)·σ(θ−d) ([Pelánek 2016](https://www.fi.muni.cz/~xpelanek/publications/CAE-elo.pdf)). Math Garden alege itemi pentru o probabilitate-țintă extrasă din N(0,75; 0,1), astfel încât copilul să reușească în medie 75% din încercări ([IJSG](https://journal.seriousgamessociety.org/index.php/IJSG/article/download/219/pdf_107/989)). Jansen et al. (2013) au manipulat rata de succes prestabilită. Potrivit unui rezumat al studiului, **cu cât rata de succes era mai mare, cu atât copiii rezolvau mai multe probleme și progresau mai mult** ([UvA DARE](https://dare.uva.nl/id/789fc422-4935-49ca-bcba-803239522951)). Textul integral și valorile exacte ale condițiilor nu au fost verificate. Pentru 3–6 ani recomand o țintă puțin mai sus de cea din Math Garden: P_t ~ N(0,80; 0,07), limitată la [0,65; 0,95]. Se alege itemul cu |P − P_t| minim, cu tragere la sorți între primii trei pentru varietate.

Pentru o aplicație complet offline, modelul are trei avantaje practice. Costă O(1) pe răspuns, nu are nevoie de date de antrenare și încape într-un rând SQLite pentru fiecare pereche copil–abilitate. Câteva ajustări îl potrivesc preșcolarilor:

- **K scade cu experiența, cu prag de siguranță.** Pelánek recomandă funcția de incertitudine U(n) = 1/(1+0,05·n) ca „punct de pornire bun”. Klinkenberg reinflează incertitudinea după pauze, cu +D/30 pentru D zile de absență ([Pelánek 2016](https://www.fi.muni.cz/~xpelanek/publications/CAE-elo.pdf)). Aici, K = max(0,2; 1/(1+0,05·n)) + min(0,3; zile/30). Pragul de 0,2 menține reacția rapidă, fiindcă abilitățile preșcolarilor se schimbă repede.
- **Greșelile cântăresc mai puțin decât reușitele (asimetria PFAE).** Copilul învață chiar și din expunere, așa că o greșeală se aplică cu factorul 0,6.
- **Dificultățile itemilor sunt calibrate manual.** Cu doar câțiva copii pe tabletă, ele nu pot fi învățate din date. Se livrează din parametrii generatorului și rămân practic înghețate.
- **Rezultatul este gradat, nu binar:** 1,0 la prima încercare, 0,7 după o greșeală sau un indiciu, 0,4 după două, 0,0 când aplicația a trebuit să arate soluția. La trasare, rezultatul este acoperirea înmulțită cu precizia.

**Timpul de răspuns nu penalizează niciodată.** Pelánek avertizează că regulile care pedepsesc lentoarea sunt potrivite doar dacă interfața afișează un cronometru, iar timpii se distribuie log-normal ([Pelánek 2016](https://www.fi.muni.cz/~xpelanek/publications/CAE-elo.pdf)). Viteza dă cel mult un bonus de +0,1 când răspunsul corect vine sub mediana proprie a copilului.

Semnalele de la 3 ani sunt zgomotoase. Performanța numerică timpurie este „adesea inconsecventă” ([IES REL](https://ies.ed.gov/ncee/rel/math-young-children/pdf/TMYC_Mod2_Meaningful_Counting_Developmental_Progression.pdf)), așa că modelul trebuie să filtreze ce primește:

- **Atingeri la întâmplare.** Atingerile făcute înainte să se termine instrucțiunea audio, cele de 3 sau mai multe pe secundă și alternanța de răspunsuri greșite pe toate variantele se marchează ca zgomot și nu actualizează θ.
- **Ajutor din partea părintelui.** O serie de reușite foarte rapide la itemi cu P < 0,35 sugerează un părinte care ajută, iar actualizarea se face cu pondere pe jumătate.
- **Abandonul.** Abandonul nu e o greșeală, ci un semnal de frustrare. Sesiunea următoare începe cu itemi mai ușori.

Toate aceste praguri sunt estimări inginerești. Nu există date publicate despre frecvența atingerilor aleatorii la preșcolari.

### Graful de abilități, repetarea spațiată și setul zilnic

Coloana vertebrală a progresiei sunt traiectoriile de învățare Clements & Sarama: un scop, o progresie de niveluri și activități ([AMTE](https://amte.net/node/2301)). Pentru numerație, IES REL publică progresii de dezvoltare pentru subitizare, numărare, comparare și probleme simple ([IES REL subitizare](https://ies.ed.gov/ncee/rel/math-young-children/pdf/TMYC_Mod1_Subitizing_Developmental_Progression.pdf)). Graful propus are trei ramuri. Numere: subitizare 1–3 → numărare cu corespondență → cardinalitate → cifre 1–5 → comparare → +/− până la 5. Grafisme: linii → curbe → litere mari → litere mici. Comunicare: rimă → silabe → sunet inițial → litere → legătura literă–sunet. O abilitate devine candidată când prerequisitele ei au P ≥ 0,7. Se consideră stăpânită la P ≥ 0,85 pe nivelul maxim, cu cel puțin 6 încercări în cel puțin 2 zile diferite. Pragurile sunt propuneri de pornire, nu valori validate.

Repetarea spațiată are susținere directă la preșcolari: recuperarea repetată și spațiată a bătut recuperarea imediată în învățarea cuvintelor, iar spațierea egală și cea crescătoare au dus la rezultate finale similare ([Haebig et al. 2021](https://learninglab.psych.purdue.edu/downloads/2021/2021_Haebig_et_al_JSLHR.pdf); [Leonard et al. 2024](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC11087082/)). Eșantioanele sunt însă mici. Un sistem Leitner cu cutii la 1, 2, 4, 7 și 14 zile este suficient, fiindcă intervalele exacte contează puțin.

Pornirea la rece folosește vârsta, după modelul Khan Academy Kids: nivelul pe clasă dă doar punctul de plecare, iar apoi aplicația adaptează și părintele poate corecta manual nivelul pentru fiecare copil ([Khan Kids](https://khankids.zendesk.com/hc/en-us/articles/360041615571)). Concret, θ inițial = d₀ + 1,2·(vârstă − vârsta tipică de start), cu K mare. Primele două sesiuni conțin o mică plasare cu itemi la P ≈ 0,9, 0,75 și 0,6, întreruptă imediat după două dificultăți la rând. Din zona părinților, nivelul se poate muta cu ±1 logit pe fiecare domeniu („mai ușor / potrivit / mai greu”).

Setul zilnic se generează determinist, cu sămânța hash(idCopil, data), ca „fișa zilei” să rămână aceeași toată ziua. Are cinci componente:

- **Încălzire:** un item ușor dintr-o abilitate preferată.
- **Repetare:** circa 25% itemi la recapitulare, cu țintă 0,85.
- **Frontieră:** circa 60% itemi din zona de învățare, cu cel mult o abilitate nouă pe zi la 3–4 ani și două la 5–6 ani.
- **Încheiere:** un item ușor și creativ, de obicei colorat sau trasat.
- **Rotația domeniilor:** cel mult doi itemi la rând din același domeniu.

Parametrii fiecărui slot se recalculează live din θ curent.

| Vârsta | Itemi în setul zilnic | Minute active țintă | Plafon cu joaca liberă |
|---|---|---|---|
| 3 ani | 4–5 | 5–8 | 15 min |
| 4 ani | 5–6 | 8–10 | 20 min |
| 5 ani | 6–8 | 10–12 | 20–25 min |
| 6 ani | 8–10 | 12–15 | 25–30 min |

Tabelul rămâne cu mult sub ora recomandată de OMS și RFIDT. Plafoanele sunt configurabile de părinte. Proporția 60/25/15, intervalele Leitner și pragul K nu sunt validate empiric pentru 3–6 ani.

Două limite trebuie spuse direct. O critică din 2025 arată că rating-urile Elo nu sunt în general nedeplasate, iar varianța lor depinde de context ([PMC 2025](https://pmc.ncbi.nlm.nih.gov/articles/PMC12784335)). Nu există nici parametri Elo publicați pentru 3–5 ani, fiindcă utilizatorii Math Garden sunt mai ales școlari. Pentru Jocul Carlei se adaugă o consecință a regulii „nicio dată nu pleacă de pe tabletă”: **calibrarea nu se poate face din telemetrie**. Ea trebuie făcută prin testare în familie și printr-un ecran de diagnostic local, protejat de poarta parentală.

### Scara de sprijin garantează că fiecare fișă se termină cu succes

Hirsh-Pasek et al. (2015) definesc o aplicație ca educativă când învățarea este activă, implicată, cu sens și interactivă social, în jurul unui scop de învățare clar ([APS](https://www.psychologicalscience.org/publications/educational-apps.html)). O analiză a 100 de aplicații a găsit că cele gratuite au scoruri mai mici la implicare tocmai din cauza „îmbunătățirilor” care distrag ([PMC 8916741](https://pmc.ncbi.nlm.nih.gov/articles/PMC8916741)). De aici rezultă scara propusă pentru fiecare item:

1. La prima greșeală, un sunet neutru, varianta greșită se clatină ușor și se întoarce, iar educatoarea spune „Mai încearcă!”.
2. La a doua, se evidențiază trăsătura relevantă.
3. La a treia, jumătate din distractori dispar.
4. La a patra, răspunsul corect pulsează și copilul îl atinge. Este o completare fără eroare.

Recompensele se leagă de finalizare și efort, niciodată de corectitudine. Animațiile vin între itemi, nu în timpul lor. Pentru colorat, θ nu se actualizează, pentru că acolo se măsoară implicarea, nu o abilitate.

## Nicio bibliotecă nu face jocul, dar o duzină de pachete acoperă motorul

Nu există o aplicație Flutter preșcolară matură care să merite preluată ca punct de plecare. Căutările GitHub după „flutter tracing letters” și „flutter kids educational game” nu au întors nimic relevant, iar puținele aplicații de colorat Flutter nu au licență ([analiza GitHub/pub.dev](https://github.com/jelenalecic/coloring)). Referința conceptuală bogată este GCompris: peste 100 de activități pentru 2–10 ani ([gcompris.net](https://gcompris.net/index-en.html)), fiecare cu „dataset-uri” de niveluri alese pe obiective și cu stele pentru vârsta potrivită ([manual GCompris](https://docs.kde.org/trunk_kf6/en/gcompris/gcompris/gcompris.pdf)). Codul GCompris este însă AGPL-3.0/GPL-3.0, iar asset-urile sunt GPL, CC BY-SA sau domeniu public ([KDE/gcompris](https://github.com/KDE/gcompris)). Ideile se pot copia liber, codul și asset-urile nu, decât dacă Jocul Carlei devine GPL. Stiva recomandată, verificată pe pub.dev și GitHub la 16 decembrie 2026, arată astfel:

| Nevoie | Pachet | Licență | Stare (dec. 2026) |
|---|---|---|---|
| SQLite și migrații | [drift](https://pub.dev/packages/drift) 2.36.0 + drift_flutter | MIT | Flutter Favorite, ~2,15 mil. descărcări în 30 de zile |
| Grafică SVG | [flutter_svg](https://pub.dev/packages/flutter_svg) 2.6.0 | MIT | întreținut de flutter.dev |
| Parsare SVG pentru regiuni | [xml](https://pub.dev/packages/xml) 7.2.0 + [path_parsing](https://pub.dev/packages/path_parsing) 1.1.0 | MIT | activ / flutter.dev |
| TTS de sistem (rezervă) | [flutter_tts](https://pub.dev/packages/flutter_tts) 4.2.5 | MIT | ultima versiune ian. 2026 |
| Redare clipuri | [audioplayers](https://pub.dev/packages/audioplayers) 6.8.1 sau [just_audio](https://pub.dev/packages/just_audio) 0.10.6 | MIT | ambele active |
| Pensulă | [perfect_freehand](https://pub.dev/packages/perfect_freehand) 2.5.2 | MIT | activ |
| Salvare în galerie | [gal](https://pub.dev/packages/gal) 3.0.2 | BSD-3 | publicat 15.12.2026 |
| Procesare raster | [image](https://pub.dev/packages/image) 4.13.1 | MIT | foarte activ |
| Mascotă animată / sărbătoriri | [rive](https://pub.dev/packages/rive), [lottie](https://pub.dev/packages/lottie), [confetti](https://pub.dev/packages/confetti), [flutter_animate](https://pub.dev/packages/flutter_animate) | MIT / BSD-3 | active; confetti stabil din 2024 |
| Stare | [flutter_riverpod](https://pub.dev/packages/flutter_riverpod) 3.5.0 | MIT | foarte activ |
| Texte în română | [intl](https://pub.dev/packages/intl) + flutter_localizations | BSD-3 | dart.dev |
| Ecran mereu aprins | [wakelock_plus](https://pub.dev/packages/wakelock_plus) | BSD-3 | activ |
| Etichete în poligoane, simplificare | [polylabel](https://pub.dev/packages/polylabel), [simplify](https://pub.dev/packages/simplify) | BSD | stabile |

De evitat: [floodfill_image](https://pub.dev/packages/floodfill_image) (2021), [tracing_game](https://pub.dev/packages/tracing_game) (7 like-uri, fără diacritice), [flutter_painter_v2](https://pub.dev/packages/flutter_painter_v2) (abandonat), soundpool (retras) și [sqlite3_flutter_libs](https://pub.dev/packages/sqlite3_flutter_libs) (marcat end-of-life după trecerea la sqlite3 3.x).

### Coloratul pe regiuni SVG bate umplerea raster

Pentru 3–6 ani, umplerea raster de tip flood fill e fragilă. Culoarea „curge” prin golurile din contur, iar operația e costisitoare, motiv pentru care LFColoringBook precalculează măști pe regiuni ([LFColoringBook](https://github.com/ebarellar/LFColoringBook)). Abordarea robustă este ca fiecare zonă colorabilă să fie un `<path>` SVG închis, cu id propriu. Fișierul se parsează o singură dată în `ui.Path`, atingerea se testează cu `Path.contains` de sus în jos, iar umplerea înseamnă salvarea perechii `idRegiune → culoare`. Undo-ul devine trivial, desenul se salvează compact în SQLite, iar redarea funcționează la orice rezoluție. Nu există un pachet întreținut pentru asta, deci vor fi câteva sute de linii de cod propriu.

Planșele zilnice se compun procedural dintr-o bibliotecă de piese SVG curate, fiecare cu metadate: categorie, ancorare (stă pe sol, zboară), etichete de sezon și sărbătoare. Piesele se așază pe șabloane de scenă de tipul „cer + sol + subiect + 2–3 recuzite”. Ordinea pe straturi e fundal → sol → subiect → recuzită. Obiectul din spate se decupează după silueta celui din față, ca regiunile să rămână închise. Dificultatea pe vârstă e dată de numărul de regiuni: **5–12 regiuni mari la 3–4 ani, 20–60 la 5–6 ani**. Motivele populare (romb, cârlig, spirală pentru ie sau ouă încondeiate) se generează pe grilă, cu simetrie, deci sunt complet originale.

### Trasare, labirinturi, unește punctele și puzzle-ul hărții

Pentru trasare, singurul pachet relevant, tracing_game, are un format de date bun: JSON cu trăsături ordonate de puncte normalizate între 0 și 1 ([flutter_tracing](https://github.com/ZeyadShawki/flutter_tracing)). Nu acoperă însă Ă, Â, Î, Ș, Ț și este practic abandonat. Recomandarea este ca datele de trasare să fie scrise de mână pentru literele mari de tipar, literele mici și cifrele, cu diacriticele ca trăsătură separată. Verificarea preia tehnica hanzi-writer și are patru condiții:

- distanța medie față de traseu sub o toleranță de circa 8–10% din înălțimea literei la 3 ani, mai strictă la 6 ani;
- punctul de start aproape de cel așteptat;
- ordinea trăsăturilor respectată;
- o acoperire de cel puțin 80% din traseu.

Pentru demonstrația „uite cum se scrie”, [fountain_pen](https://pub.dev/packages/fountain_pen) (Apache-2.0) animează scrisul trăsătură cu trăsătură.

Labirinturile se generează cu **algoritmul recursive backtracker**. Acesta produce coridoare lungi și șerpuite, cu cele mai puține fundături, deci e cel mai ușor pentru copii mici. Prim și Kruskal, în schimb, produc multe fundături scurte ([Jamis Buck](https://weblog.jamisbuck.org/2011/2/7/maze-generation-algorithm-recap)). Implementarea are circa 50 de linii Dart, cu `Random(sămânța zilei)`. Dimensiunile propuse, necalibrate pedagogic, sunt 4×4–5×5 la 3 ani și 10×10–12×12 la 6 ani. Un BFS dă drumul de indiciu.

„Unește punctele” se obține din conturul unei forme: se eșantionează N puncte la distanță egală pe `PathMetric`, cu N între 5–10 la 3 ani și 20–30 la 6 ani. Colțurile se păstrează prin simplificare Douglas–Peucker.

Pentru puzzle-ul hărții, piesele sunt `Path`-uri desenate cu CustomPainter. O piesă se fixează când centrul ei ajunge la 5–8% din lățimea hărții față de poziția corectă.

Performanța pe tabletă cere straturi statice izolate și evitarea `saveLayer` și a clipping-ului în animații. Bugetul este de 16 ms pe cadru la 60 Hz și sub 8 ms la ecranele cu rată mare de reîmprospătare ([Flutter performance](https://docs.flutter.dev/perf/best-practices)). Codificarea PNG și orice operație raster rulează într-un isolate.

## Doamna educatoare vorbește din clipuri pregenerate, nu din TTS-ul tabletei

Cerința unei voci feminine, fluente, în română, disponibile offline, elimină aproape toate variantele de pe dispozitiv:

- **Piper** are o singură voce românească, „mihai”, masculină ([piper-voices ro_RO](https://huggingface.co/rhasspy/piper-voices/tree/main/ro/ro_RO); [tts.ai](https://tts.ai/voices/piper/?lang=ro)).
- **Meta MMS-TTS „ron”** este licențiat CC-BY-NC-4.0 ([Xenova/mms-tts-ron](https://huggingface.co/Xenova/mms-tts-ron/blob/main/README.md?code=true)).
- **Corpusurile feminine românești** sunt NC sau NC-ND: SWARA are 21 de ore și 17 vorbitori ([SWARA](https://speech.utcluj.ro/swarasc/index.html)), MARA are 11 ore de la o vorbitoare profesionistă ([MARA](https://speech.utcluj.ro/marasc)).
- **Modelul Coqui pe Common Voice** este descris ca feminin, iar copia Neon apare ca BSD-3 ([neongeckocom/tts-vits-cv-ro](https://huggingface.co/neongeckocom/tts-vits-cv-ro)). Licența și calitatea nu au fost confirmate.
- **Motorul Google de pe Android** suportă româna din ianuarie 2018 ([Android Police](https://www.androidpolice.com/2018/01/08/google-text-speech-adds-support-estonian-romanian-slovak-apk-download/)). ID-urile vocilor ro-RO, genul lor și disponibilitatea offline nu apar în nicio sursă publică. Trebuie verificate pe tableta țintă cu `getVoices()`.
- **Vocile românești din GCompris** (circa 1.470 de fișiere) sunt GPL-3.0+ și atribuite unui vorbitor care pare bărbat ([gcompris-data voices LICENSE](https://raw.githubusercontent.com/KDE/gcompris-data/master/voices/LICENSE)), deci nu se potrivesc pentru „doamna educatoare”.

| Opțiune | Voce feminină ro-RO | Cost / licență | Verdict |
|---|---|---|---|
| Google Cloud Chirp 3: HD | 14 voci (Kore, Aoede, Leda, Despina, Sulafat, Achernar etc.) | 1 mil. caractere gratuite/lună, apoi 30 $/mil. ([preț](https://cloud.google.com/text-to-speech/pricing)) | **prima alegere pentru pregenerare** ([listă voci](https://docs.cloud.google.com/text-to-speech/docs/voices)) |
| Azure | AlinaNeural (stabilă); Elena, Ioana, Harper MAI-Voice (preview) | 0,5 mil. caractere gratuite/lună pe F0 ([Azure](https://azure.microsoft.com/en-us/pricing/details/speech/)) | alternativă solidă ([Azure voci](https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support?tabs=tts)) |
| Amazon Polly | Carmen, doar motor standard | concatenativă, nu neurală ([Polly](https://docs.aws.amazon.com/polly/latest/dg/available-voices.html)) | slabă |
| ElevenLabs | da | planul gratuit este non-comercial, cu atribuire ([ElevenLabs](https://elevenlabs.io/docs/overview/administration/billing.md)) | doar pe plan plătit |
| TTS de sistem Google | probabil, neverificat | gratuit | doar rezervă pentru nume |
| Înregistrare umană | depinde de persoană | fără licențe | alternativă caldă, dar persoana trebuie să fie disponibilă pentru fiecare pachet nou |

### Arhitectura vocii are trei straturi

Primul strat, care acoperă 95% din cazuri, sunt **clipurile fixe pregenerate**. Toate frazele aplicației stau într-un script YAML/JSON cu ID-uri: numele butoanelor, instrucțiunile fișelor, laudele, numele literelor, numerele, culorile, formele și locurile de pe hartă. Un script de build (Python sau Dart) parcurge următorii pași:

1. apelează vocea aleasă cu `speaking_rate` ≈ 0,9;
2. normalizează volumul la −16 LUFS și taie liniștea;
3. codifică Opus mono la 24 kbps;
4. scrie un manifest ID → fișier;
5. regenerează doar clipurile al căror hash de text s-a schimbat.

Socoteala de cost și mărime arată că varianta e ieftină. 2.000 de fraze a câte 40 de caractere înseamnă circa 80.000 de caractere. Chiar și zece regenerări complete rămân în pragul gratuit Chirp 3: HD ([Google pricing](https://cloud.google.com/text-to-speech/pricing)). Pe disc, 2.000 de clipuri de 2,5 s la 24 kbps ocupă circa 15 MB, față de circa 80 MB în MP3 la 128 kbps. Cheia API rămâne strict pe mașina de build și nu ajunge niciodată în repo-ul public sau în APK. Avantajul decisiv pentru tiparul cu două atingeri este latența: un clip local pornește în 10–50 ms, deci **numele butonului se aude practic instantaneu la prima atingere**, fără inițializarea unui motor TTS. Estimarea de 10–50 ms este inginerească, nu măsurată.

Al doilea strat sunt **numele**. Cerința ca educatoarea să poarte un nume ales de copil se rezolvă elegant cu o listă fixă de 10–20 de nume pregenerate în aceeași voce („doamna Ana”, „doamna Maria”...). Copilul le ascultă și alege cu o atingere, fără să tasteze și fără TTS. Pentru numele copilului sunt două variante. Prima este o listă de 500–1.000 de prenume românești pregenerate (circa 1,5–3 MB), cu potrivire aproximativă. A doua este rezerva TTS de sistem, salvată o singură dată cu `synthesizeToFile`. În ambele cazuri, numele stă la granița de propoziție („Bravo! [Nume]!”), ca schimbarea de timbru să nu se audă. Dacă nu există nicio voce, fraza rămâne fără nume.

Al treilea strat este **TTS-ul de sistem** prin flutter_tts, ca rezervă pentru texte dinamice. Pe Android 11+ cere declarația `<queries>` pentru `TTS_SERVICE`. Fluxul de detectare are patru pași ([flutter_tts](https://pub.dev/packages/flutter_tts)):

1. `setEngine("com.google.android.tts")`;
2. `isLanguageInstalled("ro-RO")`;
3. filtrarea vocilor după locale ro-RO și `network_required` = 0;
4. dacă nu există nicio voce, un ghid pentru părinte, nu pentru copil.

Româna are capcane pe care niciun motor nu le rezolvă singur. Diacriticele trebuie să fie strict ș (U+0219) și ț (U+021B). Formele cu sedilă (U+015F, U+0163) sunt o codificare veche, pe care unele motoare o tratează ca turcă. Un test CI trebuie să respingă U+015F, U+0163, U+015E și U+0162 în orice fișier de conținut. Numerele se scriu în litere, cu acordul corect („două mere”, „doi pești”), fiindcă expansiunea automată greșește genul. Sunetele izolate ale literelor („bî”) și silabele se înregistrează sau se verifică manual, pentru că TTS-ul le pronunță ambiguu. Pentru corecturi, Polly publică un tabel de foneme românești utilizabil în SSML `<phoneme>` ([Polly phoneme table](https://docs.aws.amazon.com/en_en/polly/latest/dg/ph-table-romanian.html)).

Pachetele de conținut descărcabile aduc o consecință: **vocea aleasă devine o dependență pe termen lung**. Fiecare pachet nou trebuie generat cu exact aceeași voce, deci manifestul pachetului trebuie să noteze ID-ul vocii. Dacă furnizorul retrage vocea, întreaga bibliotecă trebuie regenerată. Termenii Google și Microsoft privind redistribuirea publică a audio-ului sintetizat nu au fost citiți și trebuie verificați înainte de a pune clipurile în repo-ul public.

## Asseturi: CC0 și OFL în depozit, share-alike izolat, Freepik exclus

Criteriul de selecție este dublu: fișierul trebuie să poată sta într-un repo GitHub public și în același timp să poată fi livrat în APK. Un repo public funcționează practic ca o „bibliotecă” descărcabilă, iar asta elimină mai multe surse populare:

- **Magnific (fostul Freepik)** interzice includerea „într-o bază de date, arhivă sau bibliotecă pentru distribuire” și folosirea ca element principal în aplicații ([Magnific Terms](https://www.magnific.com/legal/terms-of-use)).
- **unDraw** interzice distribuirea asset-urilor „în pachete” ([unDraw](https://undraw.co/license)).
- **Recraft pe planul gratuit**: imaginile aparțin Recraft și nu pot fi folosite comercial. Planurile plătite dau proprietate și drepturi comerciale, dar orice imagine Recraft are interdicție de folosire la antrenarea AI ([Recraft](https://www.recraft.ai/docs/plans-and-billing/commercial-rights-and-ownership)).
- **GADM** nu permite redistribuirea ([GADM](https://gadm.org/license.html)).

| Categorie | Sursă recomandată | Licență și obligații |
|---|---|---|
| Line-art de colorat | [Openclipart](https://openclipart.org/share) (de curățat manual, conține și NSFW) | CC0, fără atribuire |
| UI, sprite-uri, sunete | [Kenney](https://kenney.nl/support) | CC0 |
| Pictograme pentru numărat | [Fluent Emoji](https://github.com/microsoft/fluentui-emoji) (MIT), [Noto Emoji](https://github.com/googlefonts/noto-emoji) (Apache 2.0), [Twemoji](https://github.com/jdecked/twemoji) (CC BY 4.0, atribuire în „Despre”), [Lucide](https://raw.githubusercontent.com/lucide-icons/lucide/main/LICENSE) (ISC) | permisive |
| Contururi tip emoji | [OpenMoji](https://github.com/hfg-gmuend/openmoji) `black/` | CC BY-SA 4.0: derivatele rămân BY-SA, deci folder separat |
| Hartă | [Natural Earth](https://www.naturalearthdata.com/about/terms-of-use/) admin-1, râuri, coastă | domeniu public, atribuirea nu e obligatorie |
| Hartă (alternativă) | [geoBoundaries ROU ADM1](https://www.geoboundaries.org/api/current/gbOpen/ROU/ADM1/), 42 de unități | CC BY 4.0 |
| Fonturi | [Andika](https://software.sil.org/andika/), [Playwrite RO](https://raw.githubusercontent.com/google/fonts/main/ofl/playwritero/METADATA.pb) + Guides, [Fredoka](https://raw.githubusercontent.com/google/fonts/main/ofl/fredoka/METADATA.pb) | SIL OFL, se include textul licenței |
| Sunete | Kenney; Freesound doar cu filtru CC0 | CC0 |

Scurtătura [countries_world_map](https://pub.dev/packages/countries_world_map) (MIT) conține deja toate cele 42 de coduri RO-xx ca trasee SVG, dar proveniența datelor nu este creditată nicăieri. De aceea recomand Natural Earth, simplificat la build cu mapshaper, cu numele românești scrise direct în cod. Natural Earth poate omite virgula de sub ș și ț în nume. Datele geo-spatial.org sunt licențiate OGL-ROU-1.0, care cere atribuire ([gist OGL ROU](https://gist.github.com/nvkelso/f0e6ba175445bb8540b664d1173e1881)). Sunt utile doar dacă se vrea precizie mai mare, care oricum nu ajută un puzzle pentru grădiniță.

La fonturi, **Andika** a fost proiectat pentru cititorii începători, cu litere care nu se confundă între ele ([SIL Andika](https://software.sil.org/andika/)). E potrivit pentru interfață și jocurile cu litere. **Playwrite RO** („Playwrite România”, TypeTogether) are româna ca limbă primară și o variantă „Guides” cu liniatură ([Fontsource](https://fontsource.org/fonts/playwrite-ro-guides/about)). Rămâne o rezervă pentru modelul de scris de mână de la școală, nu pentru grădiniță. Înainte de lansare, fiecare TTF se verifică cu fontTools pentru codurile U+0218–U+021B. Diferența dintre sedilă și virgulă este o capcană cunoscută.

La sunete, licența Pixabay interzice distribuirea „de sine stătătoare” a fișierelor nemodificate ([Pixabay](https://pixabay.com/service/license-summary/)), ceea ce face un repo public o zonă gri. Muzica Magnific are plafon de 1.000 de copii, deci e inutilizabilă. Pentru cântece rămân doar melodii tradiționale anonime, înregistrate de voi. Pentru „Cățeluș cu părul creț” nu s-a găsit niciun autor numit ([Mama Lisa's World](https://www.mamalisa.com/?p=72&t=es)), dar versurile extinse din înregistrările comerciale nu sunt libere.

Mascota ar trebui desenată original, din câteva forme mari închise, ca să poată deveni ea însăși planșă de colorat. Așa se evită orice obligație de tip share-alike. În repo, fiecare subfolder de asset-uri primește propriul LICENSE, iar ecranul „Despre” centralizează creditele.

## Ținte de 2 cm, două atingeri lente și nicio presiune de joc

Nielsen Norman Group recomandă pentru copiii mici ținte de atingere de **cel puțin 2 × 2 cm**, de circa patru ori mai mari decât minimul pentru adulți. Un buton de închidere de 5 mm a fost greu de nimerit chiar și la 7 ani ([NN/g](https://www.nngroup.com/articles/children-ux-physical-development/)). Pe o tabletă de 10 inci, asta înseamnă circa 126 dp, deci 128–160 dp pentru butoanele principale. Studiul Vatavu et al. pe 89 de copii de 3–6 ani arată că precizia atingerii crește semnificativ între 3 și 6 ani și se corelează cu dexteritatea și grafomotricitatea ([Vatavu](https://raduvatavu.usv.ro/projects/ChildrenTouchInput)). Proiectul MTAGIC, cu 116 copii, aduce două date utile. Primul: **99% din ratări au căzut în „șanțul” de lângă marginea ecranului**, deci țintele trebuie lipite de margine sau ținute departe de ea. Al doilea: 96% din atingerile în care degetul rămâne apăsat după țintă („holdovers”) au venit de la copii, deci confirmarea vizuală a atingerii trebuie să fie imediată și evidentă ([INIT lab MTAGIC](https://init.cise.ufl.edu/2019/03/01/retrospective-on-the-mtagic-projects-5-years-of-studies-of-childrens-touchscreen-interactions-now-published-at-ijhcs/)). Google cere evitarea dublei atingeri, a ciupirii și a gesturilor cu mai multe degete la copiii mici ([Google Building for Kids](https://developers.google.com/building-for-kids/designing-engaging-apps)). Nacher et al. au găsit că dubla atingere și apăsarea lungă reușesc la 2–3 ani doar cu strategii asistate ([Nacher et al.](https://riunet.upv.es/bitstream/handle/10251/64752/IJHCS-Nacher.pdf?sequence=2)).

Concret pentru Jocul Carlei, gesturile se reduc la atingere simplă și tragere iertătoare. Ca alternativă la tragere, copilul atinge sursa și apoi destinația. Al doilea deget și contactele foarte mari, probabil palma, se ignoră. Fiecare ecran are 3–4 opțiuni, un buton Acasă fix în colțul stânga-sus, lipit de margine, și un buton „Repetă” în același loc pe toate ecranele. Nu există fundături: fiecare activitate se termină cu „Încă o dată” și „Acasă”. Pentru a ține copilul în aplicație, mijloacele sunt orientarea landscape blocată, modul `immersiveSticky` și butonul Înapoi redirecționat spre Acasă cu `PopScope`. Din zona părinților se poate porni fixarea ecranului cu `startLockTask()`. Modul kiosk adevărat cere un controller de politici de dispozitiv, iar fără el apelul devine doar fixare de ecran, pe care utilizatorul o poate anula ([Android lock task](https://developer.android.com/work/dpc/dedicated-devices/lock-task-mode)).

### Tiparul „ascultă, apoi confirmă” are nevoie de reguli defensive

Nu am găsit niciun studiu care să testeze cu preșcolari tiparul „prima atingere rostește numele, a doua în 3–5 s activează”. Cel mai apropiat precedent este explorarea prin atingere din TalkBack, iar sursele avertizează că dubla atingere rapidă e grea sub 5 ani ([Google](https://developers.google.com/building-for-kids/designing-engaging-apps); [Nacher et al.](https://riunet.upv.es/bitstream/handle/10251/64752/IJHCS-Nacher.pdf?sequence=2)). Tiparul e totuși valoros: îl învață pe copilul care nu știe să citească ce înseamnă o iconiță și filtrează atingerile accidentale. Pentru asta trebuie construit astfel:

1. Prima atingere mărește butonul, îl face să lumineze și redă clipul cu numele lui.
2. Un inel care se micșorează arată fereastra de armare. Implicit durează 4 s, iar părintele o poate seta la 3, 4, 5 s sau o poate dezactiva.
3. **Atingerile venite la mai puțin de 400–500 ms după prima, sau înainte să se fi auzit eticheta, se ignoră.** Altfel, copilul care atinge repede activează butonul fără să fi auzit numele.
4. Atingerea altui buton mută armarea pe acesta.
5. Expirarea ferestrei se face în tăcere, fără sunet de penalizare.
6. În primele sesiuni, vocea explică gestul: „Mai apasă o dată ca să intri”.
7. Când volumul e la zero, o iconiță de difuzor pulsează.
8. **Răspunsurile din interiorul jocurilor sunt exceptate și rămân la o singură atingere**, altfel ritmul fișei se rupe. Tiparul se aplică doar la meniuri și navigare.

Fiecare profil primește o setare pentru activare la o singură atingere, utilă copiilor mai mari. Toate valorile sunt propuneri de pornire, de testat cu copii reali.

### Calm înseamnă puțină mișcare, laudă pentru efort și fără streak-uri

Ghidurile oficiale cer doar „sunete și imagini esențiale” ([Google](https://developers.google.com/building-for-kids/designing-engaging-apps)). Criteriile Teacher Approved cer imagini de calitate potrivite vârstei și o navigare ușoară pentru vârsta țintă ([Teacher Approved](https://play.google.com/console/about/programs/teacherapproved/)). Nu am găsit cercetări cu praguri numerice pentru palete „calme”, așa că recomandările următoare sunt inferențe de design:

- **Culoare și contrast.** Fundal crem sau pastel desaturat. Culorile saturate sunt rezervate elementelor pe care se poate apăsa, astfel încât culoarea să arate ce se poate atinge fără text. Contrastul e de minimum 3:1 pentru pictograme și 4.5:1 pentru text.
- **Mișcare.** Tranzițiile durează 200–400 ms și se mișcă un singur element care cere atenție o dată. Animațiile de repaus se opresc cât vorbește educatoarea. Nimic nu clipește de peste 3 ori pe secundă.
- **Voce.** Ritm ușor încetinit: Haake et al. au găsit că vorbirea mult încetinită ajută înțelegerea ulterioară, dar o încurcă pe cea din timpul ascultării ([Lund University](https://lup.lub.lu.se/search/files/2053614/4279978.pdf)). Instrucțiunea se repetă după 8–10 s de inactivitate, de cel mult două ori. Muzica stă cu 15–20 dB sub voce.

Cel mai important argument pentru reguli stricte vine de la Radesky et al. (JAMA Network Open, 2022). Studiul a urmărit 160 de copii de 3–5 ani și 133 de aplicații. **Circa 4 din 5 aplicații conțineau tactici manipulative**, iar aproape 99% dintre copii au întâlnit cel puțin una. Tacticile găsite au fost presiune parasocială din partea personajelor, presiune de timp fabricată și momeli de navigare ([PMC9206186](https://pmc.ncbi.nlm.nih.gov/articles/PMC9206186/)). Pentru Jocul Carlei rezultă câteva reguli:

- Fără contor de zile consecutive (streak).
- Fără cronometre.
- Educatoarea nu spune niciodată „Nu pleca!”.
- Recompensele sunt abțibilduri într-un album, fără mecanici de pierdere.
- Sesiunea se încheie cu „Încă un joc și facem pauză”, nu se întrerupe niciodată în mijlocul unei activități și se termină cu un ecran de rămas-bun calm.

Poarta parentală recomandată e o adunare cu numere peste nivelul preșcolar, de pildă „17 + 26”, cu patru variante mari și cu altă întrebare la fiecare deschidere. Vocea spune în același timp „Cheamă un părinte”. Apple și Google descriu explicit întrebările matematice sau de cunoștințe pentru adulți ca porți acceptabile ([Apple parental gates](https://developer.apple.com/app-store/parental-gates/)). Apăsarea lungă singură e slabă, fiindcă copiii o descoperă repede. Conform deciziei deja luate, copilul alege singur numele și avatarul educatoarei, dintr-o listă ascultată cu tiparul de două atingeri. Tot restul stă în spatele porții: profiluri, plafoane, fereastra de confirmare, descărcări, ștergere, „Despre”, ieșire.

## Nicio dată nu pleacă de pe tabletă, dar Play cere totuși politică și formulare

Situația juridică e favorabilă, fiindcă dezvoltatorul nu primește nicio dată. Numele și vârsta stau doar în spațiul privat al aplicației, pe tableta familiei. Prelucrarea o face practic părintele pe propriul dispozitiv, așa că probabil se aplică excepția pentru uz casnic din GDPR art. 2(2)(c). Este o interpretare, nu o opinie juridică. Pragul de consimțământ digital din art. 8 este 16 ani în România ([Bird & Bird](https://childreninthedigitalworld.twobirds.com/home/romania); [White & Case](https://www.whitecase.com/insight-our-thinking/gdpr-guide-national-implementation-romania)). Un rezumat al unei notificări TRIS din 2025 vorbea de 13 ani, cu o propunere de 15 ([TRIS 27273](https://technical-regulation-information-system.ec.europa.eu/ro/notification/27273/print)), deci informația e contradictorie. Pentru o aplicație offline, diferența nu contează. Proiectul „Legea majoratului online”, adoptat de Senat pe 6 octombrie 2025, ar cere consimțământ parental verificabil pentru conturile online ale celor sub 16 ani ([CMS](https://cms.law/en/rou/legal-updates/romania-approves-draft-law-creating-stricter-rules-for-protecting-children-online)). Profilurile locale fără cont online par să rămână în afara lui, dar statutul legii în decembrie 2026 nu a fost confirmat. Regula COPPA amendată se aplică obligatoriu de la 22 aprilie 2026 ([Federal Register](https://www.federalregister.gov/documents/2025/04/22/2025-05904/childrens-online-privacy-protection-rule)). Fără colectare de date, obligațiile ei nu se declanșează.

Pentru Google Play, politica Families impune mai multe condiții ([Google Play Families](https://support.google.com/googleplay/android-developer/answer/9893335?hl=en)):

- politică de confidențialitate care descrie corect practicile;
- declararea publicului țintă în Play Console;
- fără transmiterea AAID, IMEI, MAC, SSID și a altor identificatori;
- fără permisiune de localizare;
- fără permisiunea AD_ID pe API 33+;
- doar SDK-uri aprobate pentru copii.

Toate aplicațiile trebuiau să atingă nivelul de API țintă cerut până la 31 august 2026 ([Play policy updates](https://support.google.com/googleplay/android-developer/answer/17134731?hl=en)). Nivelul cerut pentru lansarea pe Play trebuie reverificat atunci. Programul Teacher Approved e opțional după conformarea cu Families ([Teacher Approved](https://play.google.com/console/about/programs/teacherapproved/)).

Decizia de a permite **descărcări opționale de pachete de conținut** are un cost: permisiunea INTERNET intră în manifest, iar argumentul „tehnic imposibil să trimită ceva” dispare. Recomand ca riscul să fie gestionat prin construcție:

- descărcarea pornește doar din zona părinților, după poarta parentală;
- sursa e una singură și fixă (GitHub Releases);
- fără identificatori, cookie-uri sau parametri despre copil în URL;
- fiecare pachet are manifest cu versiune, ID-ul vocii și hash SHA-256 verificat înainte de instalare;
- politica de confidențialitate spune explicit că serverul de găzduire vede adresa IP la descărcare.

Felul în care formularul Data safety tratează această situație nu a fost verificat și trebuie citit în definițiile Play. Auto-actualizarea APK-ului din GitHub, folosită în celelalte proiecte ale voastre, trebuie să existe doar într-o variantă de build „github”. Varianta „play” nu o include, iar politica Play privind actualizările din afara magazinului trebuie verificată înainte de publicare.

Mai rămân câteva verificări de făcut acum:

- manifestul final, după îmbinare, nu conține AD_ID sau play-services-ads-identifier aduse de vreo dependență tranzitivă;
- aplicația nu include Firebase, analytics sau crash reporting;
- textul politicii există în română și engleză, în README și în zona părinților: „Aplicația nu colectează, nu transmite și nu partajează date. Numele și vârsta profilului rămân doar pe tabletă și se șterg odată cu aplicația.”

## drift cu migrații generate și testate păstrează profilurile la fiecare actualizare

O actualizare APK „peste” versiunea existentă nu șterge datele aplicației. Le șterge doar dezinstalarea. Riscul real e altul: o migrare de schemă greșită, sau un APK semnat cu altă cheie, care nu se mai poate instala peste cel vechi și forțează dezinstalarea. **Keystore-ul de lansare trebuie păstrat și salvat de rezervă din ziua 1.** Trecerea pe Play trebuie planificată astfel încât cheia de semnare să rămână compatibilă. Pentru schemă, recomandarea fermă este [drift](https://pub.dev/packages/drift) 2.36.0, Flutter Favorite cu circa 2,15 milioane de descărcări lunare. Fluxul lui de migrare e construit exact pentru această cerință ([Drift migrations](https://drift.simonbinder.eu/migrations/)):

1. Înainte de orice schimbare de schemă se rulează `dart run drift_dev make-migrations`.
2. Se incrementează `schemaVersion`.
3. Se rulează din nou comanda, care generează migrații pas cu pas (`stepByStep(from1To2: …)`) și teste de migrare, inclusiv un test de integritate a datelor.

Documentația drift avertizează că migrațiile scrise de mână sunt „predispuse la erori” și pot duce la pierderi de date. Dump-urile JSON din `drift_schemas/` se versionează în git, iar testele de migrare rulează în CI înaintea fiecărui release. Odată cu sqlite3 3.x, pachetul sqlite3_flutter_libs se scoate din dependențe ([sqlite3_flutter_libs](https://pub.dev/packages/sqlite3_flutter_libs)).

Pentru siguranță în afara actualizărilor sunt două mecanisme. Android Auto Backup salvează implicit baza de date în Google Drive-ul utilizatorului, până la 25 MB, și o restaurează la reinstalare. Pentru Android 12+ se configurează prin `dataExtractionRules` ([Android Auto Backup](https://developer.android.com/identity/data/autobackup)). Restaurarea depinde însă de setările utilizatorului, așa că în zona părinților trebuie să existe și export/import manual al fișierului .sqlite prin Storage Access Framework. Desenele copiilor se salvează ca PNG în directorul aplicației, iar în baza de date rămâne doar calea. Așa baza rămâne mică și sub plafonul de backup.

O decizie de arhitectură reduce mult riscul migrațiilor: **datele copilului se separă de conținut**. Catalogul de abilități, șabloanele de itemi și metadatele pachetelor se încarcă din asset-uri sau din pachete și pot fi reconstruite oricând. Migrațiile drift protejează doar tabelele care nu se pot reface: profiluri, progres, încercări, desene. Profilul stochează vârsta declarată și data creării, din care se calculează vârsta curentă, fără data exactă a nașterii, conform principiului minimizării datelor. Schița de mai jos adaptează schema din notele despre dificultatea adaptivă.

```sql
CREATE TABLE copil (id INTEGER PRIMARY KEY, nume TEXT NOT NULL, varsta_ani INTEGER NOT NULL,
  creat_la TEXT NOT NULL, educatoare_nume_id TEXT, educatoare_avatar_id TEXT,
  fereastra_confirmare_ms INTEGER DEFAULT 4000, activare_simpla INTEGER DEFAULT 0,
  plafon_zilnic_min INTEGER, decalaj_numere REAL DEFAULT 0, decalaj_comunicare REAL DEFAULT 0,
  decalaj_grafisme REAL DEFAULT 0, theta_global REAL DEFAULT 0);
CREATE TABLE copil_abilitate (copil_id INTEGER, abilitate_id TEXT, theta REAL, n INTEGER DEFAULT 0,
  stare TEXT, cutie_leitner INTEGER DEFAULT 1, scadenta TEXT, ultima_vedere TEXT,
  zile_distincte INTEGER DEFAULT 0, PRIMARY KEY (copil_id, abilitate_id));
CREATE TABLE incercare (id INTEGER PRIMARY KEY, copil_id INTEGER, item_id TEXT, abilitate_id TEXT,
  ts TEXT, y REAL, indicii INTEGER, atingeri_gresite INTEGER, rt_ms INTEGER, p_prezis REAL,
  pondere REAL, semnale TEXT);
CREATE TABLE set_zilnic (copil_id INTEGER, data TEXT, samanta INTEGER, plan_json TEXT,
  terminat INTEGER, minute REAL, PRIMARY KEY (copil_id, data));
CREATE TABLE lucrare (id INTEGER PRIMARY KEY, copil_id INTEGER, tip TEXT, data TEXT,
  cale_png TEXT, umpleri_json TEXT);
CREATE TABLE pachet_instalat (id TEXT PRIMARY KEY, versiune INTEGER, sha256 TEXT, voce_id TEXT,
  instalat_la TEXT);
```

## Recomandări concrete și decizii deschise

Recomandările de mai jos decurg direct din secțiunile anterioare și pot intra ca atare în planul de implementare.

| Domeniu | Recomandare |
|---|---|
| Conținut | Generator cu câte o interfață `GeneratorFisa` pentru fiecare gen (numără, compară, labirint, unește punctele, trasare, intrus, șir, sortare, sunet inițial, hartă). Sămânța este copil + dată. Parametrii vin din tabelul pe vârste. Tema zilei vine dintr-un calendar JSON (azi: colinde, cifra 5, litera C). |
| Adaptare | Elo per abilitate + θ global, țintă N(0,80; 0,07), scor gradat 1,0/0,7/0,4/0,0, fără penalizarea timpului, Leitner 1–2–4–7–14 zile, set zilnic 60/25/15 cu încălzire și încheiere ușoare, ajustare ±1 făcută de părinte pe fiecare domeniu |
| Colorat | Regiuni SVG închise + `Path.contains`, scene procedurale din piese CC0 sau proprii, 5–12 regiuni la 3–4 ani și 20–60 la 5–6 ani |
| Voce | Google Chirp 3: HD feminin ales prin test de ascultare, clipuri Opus 24 kbps pregenerate (~15 MB), 10–20 nume de educatoare pregenerate, listă de prenume pentru copii + TTS de sistem ca rezervă, test CI anti-sedilă |
| Interfață | Ținte de 128–160 dp, 3–4 opțiuni pe ecran, Acasă și Repetă fixe, două atingeri numai în navigare, cu blocare 400–500 ms și fereastră implicită de 4 s, fără streak-uri și cronometre, poartă parentală matematică |
| Date | drift + make-migrations + teste în CI, baza copilului separată de conținut, Auto Backup + export manual, keystore salvat |
| Conformitate | Fără SDK-uri terțe de urmărire, descărcări numai după poarta parentală și cu hash, politică de confidențialitate RO/EN publicată acum, variantă de build separată pentru Play |
| Licențe | Fiecare folder de asset-uri cu LICENSE propriu, OpenMoji izolat, credite în „Despre”, nimic de la Freepik/Magnific, unDraw sau Recraft pe planul gratuit |

Mai multe decizii rămân deschise. Tabelul de mai jos le formulează împreună cu varianta implicită pe care o recomand.

| Decizie deschisă | Opțiuni | Varianta implicită recomandată |
|---|---|---|
| Licența codului din repo | MIT/Apache-2.0 sau GPL-3.0 (deblochează asset-urile GCompris) | Apache-2.0 sau MIT: vocile GCompris par masculine, deci câștigul din GPL e mic |
| Vocea educatoarei | Google Chirp 3: HD (care voce), Azure Alina, înregistrare umană | test de ascultare cu 5–10 propoziții pe 4–6 voci, apoi blocarea ID-ului vocii pentru toate pachetele |
| Numele copilului în voce | listă pregenerată, TTS de sistem, fără nume | listă + rezervă TTS; trebuie verificat ce voce ro-RO are tableta țintă |
| Termenii furnizorului TTS | redistribuirea clipurilor în repo public | de citit înainte de primul commit cu audio |
| Harta | doar relief și ape sau și puzzle cu județe | relief și ape în nucleu, județe opțional în modul pentru părinți |
| Sursa artei | desen propriu + CC0 sau Recraft pe plan plătit | desen propriu + Openclipart/Kenney; Recraft doar plătit, cu notă de licență |
| Gen gramatical în laude | formulare neutră sau câmp în profil | formulare neutră, fără câmp de gen |
| Sărbători religioase | conținut standard sau comutator laic | conținut cultural + alternativă laică |
| Calibrarea modelului | doar teste în familie sau și export de diagnostic local | ecran de diagnostic local, protejat de poarta parentală |
| Auto-actualizare | păstrată în varianta „github”, eliminată din „play” | două variante de build |
| Date neverificate | anul școlar 2026–2027, Paștele 2027, statutul Legii majoratului online, nivelul de API țintă Play | de verificat înainte de lansare |

## Concluzie

Partea grea a Jocului Carlei nu e codul, ci conținutul. Pachetele Flutter acoperă randarea, baza de date și sunetul. Ce lipsește trebuie creat: datele de trasare pentru alfabetul românesc cu diacritice, o bibliotecă de piese SVG cu regiuni închise, un script de circa 2.000 de fraze verificat la pronunție și un graf de abilități calibrat pe benzile RFIDT. Bugetul de timp ar trebui împărțit pe măsură. Generatoarele, odată scrise, produc conținut zilnic nelimitat. Calitatea percepută de copil vine însă din asset-uri și din voce.

Constrângerea „nicio dată nu pleacă de pe tabletă” are un efect mai puțin evident: elimină telemetria care calibrează de obicei modelele adaptive și testele A/B ale tiparelor noi. De aceea, ținta de 80%, pragurile anti-zgomot și fereastra de 3–5 s pentru a doua atingere trebuie tratate ca ipoteze configurabile, observate cu copii reali în familie, nu ca valori finale. A doua consecință: vocea aleasă acum devine contractul pe termen lung al tuturor pachetelor viitoare. Merită o zi de ascultare atentă înainte de primul clip generat.

---

**Notă de sinteză:** Raportul are la bază șase seturi de note de cercetare, documentate la 16 decembrie 2026. Toate afirmațiile cu sursă au link în text. Valorile marcate drept propuneri sau estimări (pragurile Elo, dimensiunile labirinturilor, numărul de itemi, fereastra de confirmare) sunt inferențe de design care trebuie testate. Patru lucruri nu au fost verificate: vocile ro-RO reale de pe tableta țintă, termenii de redistribuire ai furnizorilor TTS, statutul Legii majoratului online și datele calendarului școlar 2026–2027.
