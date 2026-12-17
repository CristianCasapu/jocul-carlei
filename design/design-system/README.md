# Jocul Carlei — design system

Ghid viu (living style guide) pentru „Jocul Carlei”: joc educativ pentru tablete Android în landscape
(cadru de lucru 1280×800 dp), pentru copii de 3–6 ani care încă nu citesc. Referința de structură
este **Material 3** (cum se împart tokenii și componentele); aspectul vine din direcția aleasă.
Framework-ul țintă: **Flutter** (primul în selectorul „Copiază ca prompt”).

Se deschide direct, fără build și fără server: dublu-clic pe `index.html` (`file://`).
Opțional: `python -m http.server 8766 --directory design` din rădăcina proiectului, apoi
`http://localhost:8766/design-system/index.html`.

## Fișiere

| Fișier | Rol |
|---|---|
| `styles.css` | **Sursa unică**: tokenii (variabile CSS) pentru cele 3 direcții + clasele tuturor componentelor. |
| `index.html` | Ghidul: fundamente, toate componentele (setul obligatoriu M3 + „Extensii Jocul Carlei”), Dev Mode, „Copiază ca prompt”, comutatorul de direcție. |
| `concept.html` | Două ecrane de tabletă (Acasă + fișa „Numără clopoțeii”) compuse doar din componente. |
| `icons.html` | Sprite-ul SVG de iconițe (sursa) + vitrina lui. |
| `README.md` | Acest fișier. |

## Cele trei direcții

Aceleași componente, alte valori de tokeni. Comutatorul din `index.html` / `concept.html` /
`icons.html` pune `data-dir` pe `<html>` și ține alegerea în `localStorage` (+ `?dir=` în linkuri).

| Bloc CSS | Direcție | Pe scurt |
|---|---|---|
| `:root` | **A „Grădina însorită”** | piersică · mentă · unt pe crem; foarte rotunjit; umbră moale caldă; iconițe cu linie 2.25 |
| `:root[data-dir="b"]` | **B „Cer de seară”** | lavandă · turcoaz · coral pe cer foarte pal; adâncime tonală (aproape fără umbre); iconițe duotone |
| `:root[data-dir="c"]` | **C „Creioane colorate”** | primare îmblânzite pe hârtie albă; contur de creion de 3 dp; colțuri mai strânse; plat cu decalaj dur |

Culorile sunt derivate în **OKLCH** (rampă tonală din semințe: aceeași luminozitate/cromă pe rol în toate
nuanțele) și verificate **matematic** după formula WCAG: text ≥ 4.5:1, contururi/UI ≥ 3:1. Secțiunea
„Culori” din `index.html` recalculează rapoartele live, pentru direcția activă.

### Adaugă o direcție nouă
1. Copiază blocul `:root[data-dir="c"]{…}` din `styles.css`, schimbă-i selectorul (ex. `data-dir="d"`).
2. Derivă culorile dintr-o sămânță în OKLCH; păstrează **toate** numele de tokeni; fiecare umplere cu `--on-*`.
3. Verifică rapoartele (pagina le arată live; o pastilă roșie = sub prag).
4. Adaugă `<option value="d">` în `#dirSel` din cele trei pagini și numele în `JC_DIR.names` (scriptul din `<head>`, identic în toate).
5. Nicio componentă nu se modifică.

## Tokeni stabili (trebuie să existe în fiecare direcție)

`--surface`, `--surface-2`, `--on-surface`, `--primary`, `--on-primary`, `--secondary`, `--on-secondary`,
`--accent-1` … `--accent-6` (numere, litere, logică, grafisme, lumea, colorat — fiecare cu `--on-accent-N`,
plus `--accent-N-strong` pentru contururi/iconițe ≥ 3:1 și `--accent-N-soft` pentru fundaluri),
`--success-soft`, `--hint`, `--ring`, `--radius-s/m/l/xl`, `--space-1` … `--space-8`, `--target-min`,
`--edge-safe`, `--font-title`, `--font-text` — plus setul complet de roluri M3 (`--primary-container`,
`--tertiary*`, `--error*`, `--surface-container-lowest…highest`, `--outline*`, `--inverse-*`, `--scrim`,
`--shadow`), scara tipografică `--type-*` (15 stiluri), `--elev-0…5`, `--state-*`, mișcare, iconițe.

Notă: `--primary` este umplerea pastel a butoanelor mari (cu text închis `--on-primary`).
Pentru text pe suprafață și controale mici (checkbox, switch, slider, file) se folosește
`--primary-ink`, tonul puternic (rolul „primary” clasic din M3).

### Adaugă un token
1. Pune variabila în grupul potrivit din `:root` (direcția A) și, dacă diferă, în blocurile `b` și `c`.
2. Nume **semantic** (rol), nu literal: `--hint`, nu `--galben-300`.
3. Dacă e o umplere, adaugă în același timp perechea `--on-*` și verifică raportul.
4. Adaugă numele în `varGroups` din `index.html`, ca să intre în promptul „Instalează design system-ul”.
5. În componente folosește doar `var(--token)` — niciodată valori brute.

## Adaugă o componentă
1. **CSS** în `styles.css`: un bloc de clasă nou, doar cu tokeni. Dacă e navigare pentru copil, adaugă
   clasa `armabil` (+ `--arm-radius`) ca să primească starea ARMAT. Dacă are strat de stare, adaug-o în
   lista de selectori `::before` din secțiunea „Strat de stare generic”.
2. **Secțiune** în `index.html`: `<section id="cheie">` cu toate variantele × stările, elementele cu
   `data-insp="cheie"`, plus link în bara laterală, în categoria potrivită.
3. **SPECS** în `index.html`: `SPECS['cheie']={name,file,desc,props[],tokens[[token,rol]],metrics[[cheie,valoare]]}`.
   Butonul „Copiază ca prompt” apare automat; valorile tokenilor se citesc live din direcția activă.
4. Componentele M3 lipsă merg în categoria lor M3; cele proprii jocului în „Extensii Jocul Carlei”.

## Reguli (nenegociabile)

- **Ținte pentru copil: 128–160 dp.** `--target-min` (128) pentru orice control atins de copil,
  `--target-l` (160) pentru intrările principale. Zona părinte (după poartă) folosește 48 dp (`--target-parent`).
- **Margine sigură: `--edge-safe` = 28 dp.** Nimic interactiv mai aproape de marginea ecranului
  (degetele care țin tableta). Gutter-ul de layout (`--layout-gutter`, 32 dp) e deja peste prag.
- **Maxim 4–6 alegeri pe ecran.**
- **„Ascultă, apoi apasă”:** navigarea copilului cere două atingeri. Prima armează (evidențiere,
  rostește numele, inel `--ring` care se golește în `--arm-duration`, 4 s); a doua pe același buton
  în fereastră activează. Butonul Repetă (difuzor) acționează imediat.
- **Iconiță + etichetă rostită** pe fiecare control; textul e scurt și secundar. Niciodată emoji ca iconițe.
- **Diacritice cu virgulă:** ș (U+0219), ț (U+021B), Ș (U+0218), Ț (U+021A). Niciodată sedilă
  (U+015F, U+0163, U+015E, U+0162). Verificare rapidă:
  `grep -nP "[\x{015E}\x{015F}\x{0162}\x{0163}]" design-system/*` → trebuie să nu găsească nimic.
- **Fără cod de culoare pe gen:** nu roz pentru fete / albastru pentru băieți — nici în profiluri, nici în
  avatare, nici în recompense. Culorile profilurilor rotesc rolurile primary / secondary / tertiary.
- **Culorile de domeniu sunt date**, nu familia de interacțiune: se folosesc pe carduri de fișă, stații,
  chips — nu pe butoanele de navigare.
- **Calm:** fundaluri plate, mișcare scurtă și cu rost, fără animații decorative în buclă pe ecranele
  copilului; `prefers-reduced-motion` face inelul să scadă în 4 pași.
- **Ilustrațiile** (educatoarea, animalele, stickerele) vin din alt pipeline: în design system sunt
  doar locuri etichetate (`.ilustratie`, `.avatar-slot`).

## Fonturi
- **Andika** (SIL OFL) — fața de citire: a și g cu o singură buclă, gândită pentru cititori începători.
- **Baloo 2** (OFL) — titluri (display / headline). Înlocuiește Fredoka, care nu are ă, ș, ț.
Se încarcă din Google Fonts; fără rețea, cad pe `Segoe UI` / `system-ui`. În aplicația Flutter
se includ local ca asset-uri (ambele acoperă diacriticele românești).

## Direcția aleasă

Proprietarul a ales pe 2026-12-17 direcția **A · Grădina însorită** (`:root`). Direcțiile B și C rămân în fișier doar ca referință; aplicația Flutter folosește tokenii din `:root`.
