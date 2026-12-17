# Asseturi libere pentru "Jocul Carlei" (licențe, atribuire, potrivire pentru colorat)

Context: free Flutter Android tablet game, public GitHub repo, assets bundled in APK. Everything below is judged on "may I commit it to a public repo AND ship it inside an APK?". Research date: 2026-12-16. Where a license was not re-fetched in this session it is marked "(not re-verified)".

## 1. Line-art / coloring-page sources: which licenses work, and which have closed regions for tap-fill?

### Takeaway
Safe core for a public repo + APK: Openclipart (CC0, no attribution), Kenney (CC0), Fluent Emoji (MIT), Noto Emoji images (Apache 2.0), Twemoji graphics (CC BY 4.0, attribution in About screen), and icon sets under MIT/ISC. OpenMoji is usable but CC BY-SA 4.0 forces derivative artwork to stay BY-SA. Avoid Freepik (now operating as Magnific), unDraw (no "packs"/collections) and Recraft free tier (Recraft owns images, no commercial use). None of the emoji/icon sets is a coloring book: tap-fill needs closed outlines, which must be checked or produced by preprocessing.

### Cited Findings
- **Openclipart**: every upload is released under CC0 1.0 Public Domain; "There is no need to cite Openclipart"; crediting artists is optional. The page also notes NSFW content exists in the library (so curate, do not auto-pull). — [Openclipart share/FAQ](https://openclipart.org/share)
- **Kenney.nl**: assets are "public domain licensed (CC0)", usable "even in commercial projects"; credit not mandatory; do not use the Kenney logo on its own. — [Kenney support](https://kenney.nl/support)
- **OpenMoji**: graphics CC BY-SA 4.0, code LGPL-3.0; project asks for credit in README / About / footer and gives suggested attribution wording citing CC BY-SA 4.0. Ships both "Color" and "Black" versions; the repo has a `black/` folder with SVG and PNG exports (outline-style, the closest to coloring line-art among emoji sets). — [hfg-gmuend/openmoji](https://github.com/hfg-gmuend/openmoji)
- **Twemoji (maintained fork jdecked/twemoji)**: code MIT, graphics CC-BY 4.0; project accepts a mention in README or an About section/footer, and for mobile apps suggests a Settings or About section. — [jdecked/twemoji](https://github.com/jdecked/twemoji)
- **Noto Emoji**: fonts under SIL OFL 1.1; tools and most image resources (PNG/SVG) under Apache 2.0; flag images in third_party/region-flags are public domain or exempt. — [googlefonts/noto-emoji](https://github.com/googlefonts/noto-emoji)
- **Fluent Emoji (Microsoft)**: repository licensed MIT (LICENSE file at root). The fetched page did not list styles or counts. — [microsoft/fluentui-emoji](https://github.com/microsoft/fluentui-emoji)
- **Lucide icons**: ISC License for Lucide; icons derived from Feather are under MIT (copyright Cole Bemis). Both permissive, attribution = keep license text. — [Lucide LICENSE](https://raw.githubusercontent.com/lucide-icons/lucide/main/LICENSE)
- **unDraw**: free for commercial and noncommercial use, no attribution needed, modification and distribution allowed, BUT prohibits compiling assets to "replicate a similar or competing service", distributing "the assets in packs", scraping, and AI/ML training. — [unDraw license](https://undraw.co/license)
- **Freepik → Magnific**: freepik.com/legal/terms-of-use now 301-redirects to magnific.com; operator is "Magnific AI, S.L.U.". Free use requires attribution (Section 8.1); no resale, sublicensing, distribution or rent; may not be the main element of electronic items for resale incl. apps and videogames; may not be included "in a database, archive, or library for distribution"; no ML/AI use; no robots/scrapers. — [Magnific Terms of Use](https://www.magnific.com/legal/terms-of-use)
- **Recraft (AI generation)**: Free-plan images are public, owned by Recraft, personal-use only, "cannot be used commercially", and may not be sold/licensed/transferred. Paid plans give full ownership and commercial rights for images generated while subscribed, retained after cancellation. All plans: outputs may not be used to train AI models. Terms effective 2026-03-23. Legacy exception: free images generated before 2024-08-12 may be used commercially (still no ownership). — [Recraft ownership docs](https://www.recraft.ai/docs/plans-and-billing/commercial-rights-and-ownership); [Recraft terms](https://recraft.ai/terms); [Recraft FAQ](https://recraft.ai/blog/ownership-and-commercial-use-faq)

### Inferences
- **Why Freepik/Magnific and unDraw are out**: a public GitHub repo is effectively a downloadable "library/pack" of the files; Magnific forbids inclusion in a database/library for distribution and forbids apps as main element; unDraw forbids distributing assets "in packs". Even though the game is free, the repo exposes the raw files to anyone. Same logic makes Vecteezy-style "free with attribution, no redistribution" stock licenses unsafe (Vecteezy not re-verified).
- **Recraft or any AI tool**: only usable on a paid plan (ownership + commercial rights), and the ToS AI-training ban is a downstream restriction that conflicts with a fully open (CC0/MIT) re-license of the art; mark such files in the repo with their own LICENSE note ("generated with Recraft paid plan; not licensed for AI training"). Note also that purely AI-generated images may have weak/no copyright in many jurisdictions; ownership claims come from the ToS. A Recraft connector is available in this environment (has `vectorize_image`), so the pipeline "generate line art → vectorize → clean" is feasible if the user takes a paid plan.
- **OpenMoji share-alike**: using OpenMoji SVGs as parts in composed coloring pages makes those composed pages adaptations → must be shared under CC BY-SA 4.0. That is compatible with a public repo and a free APK (BY-SA allows commercial use too), but it cannot be mixed into an asset folder declared CC0/MIT. Keep OpenMoji-derived assets in a separate folder with its own LICENSE, and credit in the About screen. The app code itself is not affected (separate work, files loaded as data).
- **Tap-fill suitability (ranking)**:
  1. Openclipart "coloring page"/"line art" items — many are already black-outline drawings; best match but quality varies, must be curated by hand.
  2. OpenMoji `black/` SVGs — consistent 72x72 outline style, mostly closed shapes, good for 3–6 year olds (large regions); stroke-based, so convert strokes to outlines and check closure.
  3. Fluent Emoji "High Contrast" (monochrome) and Noto/Twemoji — filled color shapes, not outlines; you can derive outlines by rendering each path's edge as a black stroke and leaving fill white (every SVG path becomes a closed region by construction). This is actually the most robust route to guaranteed-closed regions.
  4. Lucide/Tabler/Phosphor icons — stroke icons on 24px grid, many open paths (lines, arcs). Good for worksheet pictograms (counting objects), poor for coloring.
  5. Kenney — mostly colored game sprites; useful for UI, buttons, backgrounds, not coloring.
- **Closed-region technique** (procedural, no AI needed): render the SVG into a bitmap with thick black lines (e.g., 6–10 px at tablet resolution), run a flood-fill/connected-component labelling once at build time, discard regions smaller than a threshold (e.g. < 0.3% of canvas) by merging them into the outline, and store a region-ID map (PNG with indexed colors) next to the line art. At runtime, tap → look up region ID → fill. Small gaps in outlines are closed by morphological dilation of the line layer before labelling. For raster sources (scans, AI output) the pipeline is threshold → potrace/vectorize → same labelling.

### Gaps
- Tabler (MIT) and Phosphor (MIT) licenses not re-fetched in this session (widely known as MIT).
- Wikimedia Commons "Coloring pages" categories and Internet Archive public-domain coloring books were not checked; each file on Commons has its own license (must be read per file) and pre-1929 US coloring books are public domain in the US but EU status depends on illustrator death date + 70 years — not verified.
- OpenMoji exact emoji count and Fluent Emoji style list/count not confirmed from fetched pages.
- Pixabay illustrations/vectors fall under the same Pixabay Content License as audio (see section 4) — standalone-distribution clause makes raw files in a public repo risky.

## 2. Romania geodata (41 județe + București, rivers, relief, Black Sea, neighbours)

### Takeaway
Use Natural Earth (public domain, no attribution needed) as the default for the puzzle: admin-1 for counties, admin-0 for neighbours, rivers/lakes centerlines, ocean/Black Sea. If more precise county outlines are needed, geo-spatial.org's conversion of the government UAT dataset is under OGL-ROU-1.0 (attribution required). Never use GADM (non-commercial, no redistribution).

### Cited Findings
- **Natural Earth**: "All versions of Natural Earth raster + vector map data found on this website are in the public domain." "No permission is needed"; "Crediting the authors is unnecessary"; optional credit text "Made with Natural Earth". — [Natural Earth terms](https://www.naturalearthdata.com/about/terms-of-use/)
- **GADM**: "freely available for academic use and other non-commercial use"; "Redistribution or commercial use is not allowed without prior permission." — [GADM license](https://gadm.org/license.html)
- **geo-spatial.org UAT boundaries**: data published by the Romanian Government on data.gov.ro under the Open Government License; converted to shapefile by Cristian Bălinț and Vasile Crăciunescu of geo-spatial.org, released under the same license; license text = OGL ROU 1.0; projection EPSG:3844 (Stereo 70). — [nvkelso gist with license text](https://gist.github.com/nvkelso/f0e6ba175445bb8540b664d1173e1881); [Wikimedia Commons Atlas of Romania](https://commons.wikimedia.org/wiki/Atlas_of_Romania)
- A GitHub mirror (akaleeroy/romania-uat) offers the geo-spatial.org UAT dataset as GeoJSON (Dec 2019, ~189 MB, commune-level). — [akaleeroy/romania-uat](https://github.com/akaleeroy/romania-uat)
- HDX (OCHA) has "Romania - Subnational Edge-matched Administrative Boundaries" (cod-em-rou) as another source. — [HDX cod-em-rou](https://data.humdata.org/dataset/cod-em-rou)

### Inferences
- **Recommendation**: Natural Earth 1:10m admin-1 (Romania has 42 units = 41 județe + Municipiul București) simplified to ~200–500 points per county, converted at build time to SVG paths/JSON polygons in `assets/`. Public domain = zero obligations, but add "Made with Natural Earth" in About anyway. For a kindergarten puzzle, 1:10m precision is more than enough; heavy simplification (Douglas-Peucker / mapshaper `-simplify`) is actually desirable for big, tappable pieces. Ilfov surrounding București is tiny at tablet scale: consider merging București into Ilfov for the 3–4 age level, separate piece for 5–6.
- Rivers: Natural Earth `rivers_lake_centerlines` (10m) includes the major rivers (Dunărea, Mureș, Olt, Siret, Prut expected); Black Sea from `ocean`/`coastline`; neighbours (Ucraina, Moldova, Ungaria, Serbia, Bulgaria) from admin-0. Carpathians: Natural Earth `geography_regions_polys` has named ranges; or draw a stylized mountain band by hand (simpler, more child-friendly).
- OGL-ROU-1.0 requires attribution (as OGL licenses generally do) — usable in a public repo; add "Conține date publice de la data.gov.ro / geo-spatial.org (OGL-ROU-1.0)".
- OpenStreetMap (ODbL, not re-fetched): requires "© OpenStreetMap contributors" attribution and share-alike on derived databases; a simplified county-outline JSON shipped in the repo would arguably be a derived database → must be ODbL. Workable but adds obligation; no advantage over Natural Earth here.
- County capitals list and county coats of arms: the list of capitals is factual data (not copyrightable). Romanian county coats of arms are official symbols set by government decision; official symbols are often excluded from copyright in Romanian law (Legea 8/1996 art. 9 excludes official texts and "official symbols of the state") — not verified in this session; drawing original simplified "county animal/product" icons is safer and more child-friendly.

### Gaps
- Did not fetch Natural Earth admin-1 Romania attributes to confirm 42 features and diacritic spelling of names (Natural Earth names may lack ș/ț comma; plan to hardcode Romanian names in the app).
- Exact OGL-ROU-1.0 attribution wording not fetched; geo-spatial.org dataset page itself not reachable in the search.
- Did not verify the Romanian copyright-law exclusion for county coats of arms.

## 3. Fonts with full Romanian diacritics (ă â î ș ț, comma-below) for children; tracing fonts

### Takeaway
Playwrite RO ("Playwrite România") exists on Google Fonts (OFL, TypeTogether, added 2024-05-16, primary language Romanian) plus a "Playwrite RO Guides" companion with printed guidelines: ideal for letter tracing worksheets. For reading text use Andika (SIL OFL, designed for beginning readers); Fredoka is OFL with latin-ext. All OFL fonts can be bundled in an APK and public repo with the OFL text included.

### Cited Findings
- **Playwrite RO**: Google Fonts metadata: name "Playwrite RO", display name "Playwrite România", designers TypeTogether, Veronika Burian, José Scaglione; license OFL; category handwriting; primary language ro_Latn; variable weight axis 100–400; date added 2024-05-16; web subset only "menu" (served as full font). — [google/fonts METADATA.pb](https://raw.githubusercontent.com/google/fonts/main/ofl/playwritero/METADATA.pb)
- Playwrite is a TypeTogether superfamily designed to help students learn handwriting, customized for 40+ countries; Playwrite RO is aimed at handwriting instruction in Romanian primary schools. Companion **Playwrite RO Guides**: single weight with guidelines, for primary school children, SIL OFL. Available via Fontsource npm and Homebrew cask. — [Fontsource Playwrite RO](https://fontsource.org/fonts/playwrite-ro/about); [Fontsource Playwrite RO Guides](https://fontsource.org/fonts/playwrite-ro-guides/about); [Google Fonts blog](https://fonts.googleblog.com/); [Homebrew cask](https://formulae.brew.sh/cask/font-playwrite-ro)
- **Andika**: sans-serif built for literacy and beginning readers, "clear, easy-to-perceive letterforms that will not be readily confused with one another"; SIL Open Font License; near-complete Latin and Cyrillic Unicode coverage with broad diacritics; OpenType features to adjust number/letter shapes to local preferences. — [SIL Andika](https://software.sil.org/andika/)
- **Fredoka**: OFL; subsets hebrew, latin, latin-ext, menu. — [google/fonts fredoka METADATA.pb](https://raw.githubusercontent.com/google/fonts/main/ofl/fredoka/METADATA.pb)

### Inferences
- Romanian ș/ț comma-below (U+0218–U+021B) are part of Google Fonts' latin-ext subset definition, so any Google font listing latin-ext (Fredoka; Nunito, Lexend, Baloo 2 are also known to ship latin-ext — not re-verified here) should contain them. A Playwrite font whose primary language is ro_Latn should obviously include ă â î ș ț.
- **Must still verify on the actual TTF** before release (cedilla vs comma fallback is a known trap): `python -c "from fontTools.ttLib import TTFont; f=TTFont('X.ttf'); print([hex(c) for c in (0x102,0x103,0xC2,0xE2,0xCE,0xEE,0x218,0x219,0x21A,0x21B) if c not in f.getBestCmap()])"` → empty list = OK. Also render "ȘȚșț" in a test widget.
- **Tracing/dotted font**: Playwrite RO Guides gives the guide lines; dotted letters are better generated in Flutter than taken from a dotted font: extract glyph outline of Playwrite RO (via the font file → Path) or, more robustly, hand-define stroke centerlines per letter (needed anyway for stroke-order animation and tracing validation). Dotted-font licenses (many "KG"/"Print Clearly" fonts) are free-for-personal-use only — avoid unless explicitly OFL.
- Recommended pairing: Andika (UI + reading, enable single-storey a/g features) + Playwrite RO / Playwrite RO Guides (tracing worksheets, cursive Romanian school model) + optionally Fredoka/Baloo 2 for titles.
- **"Sassoon"-like**: Sassoon Primary is commercial — not usable; Andika covers the same need.

### Gaps
- Glyph-level confirmation of ș/ț comma-below in Andika, Playwrite RO, Lexend, Nunito, Baloo 2 not performed (requires downloading TTFs; use the fontTools check above).
- Lexend, Nunito, Baloo 2 metadata not fetched in this session.

## 4. Sound effects and music (CC0) and Romanian children's songs

### Takeaway
Kenney audio packs are CC0 (cleanest). Pixabay audio is free and attribution-free but its "no standalone distribution" clause makes committing raw unmodified files to a public repo a grey area. Freesound/OpenGameArt are per-file licenses (filter to CC0). Traditional anonymous Romanian nursery rhymes are likely public domain, but specific modern recordings and expanded lyrics are not.

### Cited Findings
- **Kenney**: all game assets (including audio packs) CC0, commercial OK, no attribution required. — [Kenney support](https://kenney.nl/support)
- **Pixabay Content License**: free, no attribution required, modification allowed; prohibited: selling or distributing Content "on a standalone basis" (where "no creative effort has been applied" and it stays substantially in original form), trademark/brand uses, misleading uses; user responsible for third-party rights. Page does not address open-source repos. — [Pixabay license summary](https://pixabay.com/service/license-summary/)
- **Magnific (ex-Freepik) Tunes**: separate license allows use in apps/games, capped at 1,000 copies/downloads in aggregate (Section 8.3) — unusable for an open public APK. — [Magnific Terms](https://www.magnific.com/legal/terms-of-use)
- **"Cățeluș cu părul creț"**: no named author found; described as a children's rhyme/nursery rhyme; a Cleopatra Stratan recording has an extended set of verses with no lyricist credit; "Puișor" (also mentions "păr creț") is a different song credited to Valentin Uzun. — [Mama Lisa's World](https://www.mamalisa.com/?p=72&t=es); [ouvirmusica Cleopatra Stratan](https://www.ouvirmusica.com.br/cleopatra-stratan/1623616/); [Shazam Puișor](https://www.shazam.com/song/1731846201/puisor)

### Inferences
- For Pixabay audio: bundling inside an app (game sounds as part of a larger work) is the intended use; the risk is the public repo containing unmodified files. Mitigation: process them (trim, mix, normalize, combine into sprites) so they are no longer "substantially original form", or prefer Kenney CC0 / Freesound CC0 to avoid the question entirely.
- Freesound (not re-fetched): each sound carries CC0, CC BY or CC BY-NC; use only CC0 (filter "license: Creative Commons 0"), and avoid BY-NC entirely. OpenGameArt: per-asset license (CC0, CC-BY, CC-BY-SA, GPL…) — filter CC0.
- Children's songs: safest approach is to record/synthesize your own melody of a traditional anonymous tune (folk melodies with no identifiable author are public domain; the specific arrangement/recording is yours) and use only the traditional short text (first stanza), never the extended commercial lyrics or recordings. Composed children's songs (with known 20th-century authors) are protected until 70 years after the author's death.
- TTS voice for prompts ("Colorează pisica!"): record a family member (Carla's parents) — avoids voice licensing entirely and is more engaging for the child.

### Gaps
- Public-domain status of "Bate vântul frunzele" and other specific Romanian children's songs not verified (no authoritative source found; needs a check per song in UCMR-ADA repertoire).
- Freesound and OpenGameArt license pages not re-fetched in this session.

## 5. Characters / mascot and procedural composition of daily coloring pages

### Takeaway
No free character pack checked here is clearly better than drawing an original mascot; an original mascot (e.g. a simple animal friend of Carla) avoids attribution/share-alike issues and can be built from the same closed-shape primitives used for coloring. Daily pages should be composed procedurally from a curated library of CC0/MIT/own SVG parts, seeded by the date.

### Cited Findings
- Kenney publishes CC0 character packs usable commercially without attribution (license applies to all game assets). — [Kenney support](https://kenney.nl/support)
- OpenMoji black outline SVGs exist (`black/` folder) and are CC BY-SA 4.0. — [hfg-gmuend/openmoji](https://github.com/hfg-gmuend/openmoji)

### Inferences
- **Mascot**: original, drawn as a few big closed shapes (head, body, ears, tail) so the mascot itself can be a coloring page; licensed by the author (user) — choose CC BY 4.0 or keep "all rights reserved" for the mascot while code is open. If using AI to sketch the mascot, use a paid plan (Recraft) and then redraw/vectorize.
- **Procedural daily page strategy** (deterministic per date: `seed = yyyymmdd`):
  1. **Asset library**: each part is an SVG with only closed paths, white fill, black stroke, plus metadata JSON: category (animal, vehicle, plant, sky, ground, holiday), bounding box, anchor ("stands on ground", "flies", "floats"), size class, season tags, holiday tags.
  2. **Templates (scene grammars)**: e.g. "landscape" = sky band + ground line + 1 big subject + 2–3 small props + optional sun/clouds; "portrait" = 1 big subject centered + frame; "pattern" = mandala of simple shapes for 5–6 years. Templates define slots with allowed categories and scale ranges.
  3. **Calendar overrides**: date → theme: 1 Martie (mărțișor: snur alb-roșu, ghiocel, trifoi, potcoavă), 1 Decembrie (tricolor flag stripes = 3 regions, hora, harta), Crăciun (brad, Moș Crăciun, sanie, globuri), Paște (ouă încondeiate with folk motifs), 24 Iunie Ziua Iei (ie with simple geometric motif bands: rombs, spirals, stars as closed cells), seasons by month (ghiocei Feb–Mar, frunze Oct–Nov, fulgi Dec–Feb).
  4. **Difficulty by age**: number of regions (3–4 y: 5–12 big regions; 5–6 y: 20–60), minimum region area, line thickness.
  5. **Placement**: non-overlap via bounding boxes with small allowed overlap only for "in front of" relationships; z-order: background → ground → subject → props. When overlapping, clip the back object by the front object's silhouette so regions stay closed.
  6. **Build-time vs runtime**: compose the SVG at runtime, rasterize to an offscreen image, compute region labels with a flood-fill labelling pass (fast for ~1500x1100 px), then the child taps to fill. Store the generated page + child's fills in the gallery.
  7. **Folk-motif generator** (ie/port popular, ouă): motifs are geometric (romb, cârlig, spirală, steluță, X) — generate them procedurally on a grid with symmetry; no external assets needed and fully original.
  8. **Worksheets**: counting pictures reuse the same parts at small size; letters/numbers from Playwrite RO/Andika glyph outlines.

### Gaps
- Did not survey specific free character packs beyond Kenney/OpenMoji; no verified CC0 cartoon-animal coloring-style set was identified.
- Performance of runtime flood-fill labelling on target tablets not measured.
