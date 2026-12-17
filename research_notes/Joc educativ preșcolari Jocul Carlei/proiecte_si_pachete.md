# Open-source projects and Flutter/Dart packages for "Jocul Carlei" (offline Flutter Android tablet game, ages 3-6)

Method note: all stars / last-push / license / archived values were pulled live from the GitHub REST API (`gh api repos/<owner>/<repo>`) and all package versions / publish dates / likes / pub points / 30-day downloads / license tags from the pub.dev JSON API (`/api/packages/<name>` and `/score`) on **2026-12-16**. "Pushed" = last push to any branch (closest proxy for last commit). "dl30" = downloads in last 30 days. GitHub "NOASSERTION" means GitHub could not auto-detect the license (not necessarily non-free).

## 1. Similar full apps to learn from (GCompris, Tux Paint, ChildsPlay, Omnitux, Kolibri, Flutter kids apps)

### Takeaway
GCompris is the richest reference (100+ activities, ages 2-10, per-activity multiple "datasets" of levels + star-based age difficulty) and even ships ~1,470 **Romanian voice recordings**, but its code is AGPL-3.0, its Romanian voices are GPL-3.0+, and its images are CC BY-SA, so assets can only be reused if Jocul Carlei is itself licensed GPL-3.0-compatible (or kept fully separate). Tux Paint is GPL-2.0+ with per-stamp mixed licenses. Existing open-source Flutter kids apps are small and mostly useful as UI inspiration, not as code bases.

### Cited Findings
**GCompris (KDE, Qt/QML)**
- GCompris offers "more than 100 activities" for children aged 2 to 10, in categories: computer discovery, reading, arithmetic, science, geography, games, other. Website content is CC BY-SA 4.0; site updated 2026-12-02 — [gcompris.net](https://gcompris.net/index-en.html)
- License: "GCompris is free software released under the AGPL v3. All the internal code is under GPL V3+" (AGPL because of an analog-electricity library) — [KDE/gcompris README](https://github.com/KDE/gcompris)
- GitHub mirror KDE/gcompris: ★63, pushed 2026-12-16 (actively developed; canonical home is invent.kde.org); `src/activities` contains 208 entries; repo's `LICENSES/` folder contains AGPL-3.0, GPL-2.0/3.0, CC-BY-2.0/3.0/4.0, CC-BY-SA-3.0/4.0, CC0, OFL-1.1, MPL-2.0, Apache-2.0, BSD etc. (mixed-license asset base) — [KDE/gcompris](https://github.com/KDE/gcompris)
- Voices repo KDE/gcompris-data (★4, pushed 2026-09-27) has a `voices/ro/` folder with subfolders `alphabet` (52 files), `colors`, `geography`, `intro`, `misc`, `words`. The voices LICENSE file attributes all ~1,469 Romanian files to "Horia PELLE 2015–2019 / GPL V3+" — [gcompris-data voices LICENSE](https://raw.githubusercontent.com/KDE/gcompris-data/master/voices/LICENSE); [KDE/gcompris-data](https://github.com/KDE/gcompris-data)
- A GCompris developer: all assets are "either GPL, CC-BY-SA or public domain" — [gcompris-devel 2023](https://mail.kde.org/pipermail/gcompris-devel/2023-April/006246.html)
- Word images come from Art4Apps; in-tree README lists them as CC BY-SA 3.0 — [gcompris-data words README](https://lxr.kde.org/source/education/gcompris-data/words/words/README); a May 2026 list reply says CC BY-SA 4.0, reusable if the result stays CC BY-SA 4.0 — [gcompris-devel 2026-May](https://mail.kde.org/pipermail/gcompris-devel/2026-May/006374.html) (version conflict 3.0 vs 4.0: check per file)
- Difficulty structure: activity settings have a "Dataset" tab (choose levels by objectives) and an "Options" tab; config stored in `.config/gcompris/gcompris-qt.conf`; star icons mark age suitability (two icons = min and max difficulty) — [GCompris handbook PDF](https://docs.kde.org/trunk_kf6/en/gcompris/gcompris/gcompris.pdf)
- Implementation: each difficulty dataset is a separate `Data.qml` file with levels stored as an array in a `Dataset` object — [KDE Phabricator T10211/T12428](https://phabricator.kde.org/T12428); [Multiple dataset design doc](https://phabricator.kde.org/T10211); [GSoC 2019 multiple datasets](https://summerofcode.withgoogle.com/archive/2019/projects/5144090818117632)

**Tux Paint**
- Program is GPL (GPL-2.0-or-later) — [Debian copyright](https://sources.debian.org/copyright/license/tuxpaint/1:0.9.34-2); [Wikipedia](https://www.wikipedia.org/wiki/Tux_Paint)
- Stamps carry per-item licenses: GFDL, CC BY-SA, GPL, CC BY 2.0/2.5, public domain; CONTRIBUTORS.txt is the authoritative per-item reference — [Tux Paint stamps CONTRIBUTORS.txt](https://tuxpaint.org/files/stamps/CONTRIBUTORS.txt)
- Some sound effects are CC0 / CC BY 4.0 — [Tux Paint AUTHORS.txt](https://tuxpaint.org/ftp/unix/x/tuxpaint/AUTHORS.txt)
- No official GitHub repo found at `tux4kids/tuxpaint` (API 404); main hosting is tuxpaint.org / SourceForge.

**Kolibri** — learningequality/kolibri: ★1,208, pushed 2026-12-16, MIT, Python. It is an offline learning *platform* (content server), not a preschool game; relevant only as an example of offline-first design — [learningequality/kolibri](https://github.com/learningequality/kolibri)

**Flutter / other kids apps on GitHub (live API data)**
| Repo | ★ | Last push | License | Notes |
|---|---|---|---|---|
| [EkaAI-Tech/learn](https://github.com/EkaAI-Tech/learn) | 134 | 2026-12-06 | MIT | "Learning app for kids", Dart, active |
| [md-siam/kid_starter](https://github.com/md-siam/kid_starter) | 56 | 2023-12-16 | MIT | alphabet, numbers, colors (English) |
| [fireship-io/183-flutter-draggable-game](https://github.com/fireship-io/183-flutter-draggable-game) | 66 | (search updatedAt 2026-08-28) | none | drag-and-drop matching tutorial |
| [jelenalecic/coloring](https://github.com/jelenalecic/coloring) | 19 | 2021-08-29 | none | Flutter coloring demo (no license = not reusable) |
| [Aziz-T/coloring-book-game-with-flutter](https://github.com/Aziz-T/coloring-book-game-with-flutter) | 6 | 2023-06-13 | none | no license |
| [BinaryDevil/bunny-math](https://github.com/BinaryDevil/bunny-math) | 39 | 2026-12-11 | NOASSERTION | TS; maths for ~8-year-olds |
| [vgwb/Antura_arabic](https://github.com/vgwb/Antura_arabic) | 60 | 2022-03-09 | NOASSERTION | Unity, **archived**; EduApp4Syria winner |
| [Orange-OpenSource/BaahBox-Flutter-android](https://github.com/Orange-OpenSource/BaahBox-Flutter-android) | 3 | (updatedAt 2026-09-22) | GPL-3.0 | Flutter children games |
- GitHub searches "flutter tracing letters", "flutter kids educational game", "kids drawing flutter" returned zero repositories (gh search, 2026-12-16).

### Inferences
- Copy GCompris's *design* (activities list, per-activity datasets/levels, star/age ratings) freely — ideas are not copyrightable — but do not import its QML code or assets unless the user decides to license Jocul Carlei under GPL-3.0 (AGPL not required since the AGPL trigger is only the electricity library). If the repo stays MIT/Apache, GCompris Romanian voices and Art4Apps images are off-limits.
- The GCompris Romanian voice set (alphabet, colors, numbers, praise words like "awesome") is the single most valuable ready-made asset for a Romanian preschool app; worth a conscious licensing decision (GPL-3.0 for the app) early.
- No mature Flutter preschool app exists to fork; build from packages.

### Gaps
- ChildsPlay and Omnitux: not researched (no time budget); both are old Python/pygame projects (believed GPL) — unverified.
- Exact gender of the GCompris Romanian voice not verified (name suggests male).

## 2. Coloring (flood fill vs SVG regions, brush, undo, stickers, save to gallery)

### Takeaway
For ages 3-6, a **pre-segmented region approach** (SVG paths hit-tested with `Path.contains`, or precomputed region masks) is more robust than raster flood fill (no leaks through gaps, instant fill, easy undo/save as data). Raster flood-fill packages on pub.dev are small and stale; `image` (MIT, very active) can be used to implement your own scanline fill if raster pages are needed. Use `perfect_freehand` (MIT) for smooth brush strokes and `gal` (BSD-3) to save to gallery.

### Cited Findings
- `floodfill_image` 0.0.8, published 2021-03-04, 71 likes, 140 pts, dl30 141, MIT; repo garlen-javier/FloodFill_Image ★28, pushed 2022-09-05 — [pub.dev](https://pub.dev/packages/floodfill_image); [GitHub](https://github.com/garlen-javier/FloodFill_Image)
- `floodfill_image` uses queue-linear flood fill, tolerance default 8 (0–100), `avoidColor` to protect black outlines, `isFillActive` flag — [pub.dev docs](https://pub.dev/documentation/floodfill_image/latest)
- Fork `floodfill_image_ihux` 1.0.3 (2025-07-24, 2 likes, MIT); `floodfill_span` 0.0.1 (2025-01-04, 4 likes, MIT, span fill) — [floodfill_image_ihux](https://pub.dev/packages/floodfill_image_ihux); [floodfill_span](https://pub.dev/packages/floodfill_span)
- `image` 4.13.1 (2026-11-14), 1,764 likes, 160 pts, dl30 ~10.9M, MIT; brendan-duncan/image ★1,265, pushed 2026-12-16 — [pub.dev](https://pub.dev/packages/image); [GitHub](https://github.com/brendan-duncan/image)
- LFColoringBook (iOS/Swift, MIT, ★118, pushed 2021-08-05): builds a mask per line-art region (on first touch or in advance), stores masks in a spatial hash; author notes flood fill is computationally expensive — [ebarellar/LFColoringBook](https://github.com/ebarellar/LFColoringBook)
- SVG/path tooling: `flutter_svg` 2.6.0 (2026-12-11), 5,944 likes, Flutter Favorite, now maintained by flutter.dev in flutter/packages, MIT — [pub.dev](https://pub.dev/packages/flutter_svg); `path_parsing` 1.1.0 (flutter.dev, MIT, 2024-11-01) — [pub.dev](https://pub.dev/packages/path_parsing); `svg_path_parser` 1.1.2 (2023-12-02, 61 likes, MIT) — [pub.dev](https://pub.dev/packages/svg_path_parser); `path_drawing` 1.0.1 (2022-08-04, 223 likes, MIT) — [pub.dev](https://pub.dev/packages/path_drawing); `xml` 7.2.0 (2026-12-04, MIT) — [pub.dev](https://pub.dev/packages/xml)
- `touchable` 1.0.2 (gestures on CustomPainter shapes): last publish 2022-04-18, MPL-2.0, repo ★235, pushed 2023-10-19 (stale) — [pub.dev](https://pub.dev/packages/touchable); [GitHub](https://github.com/nateshmbhat/touchable)
- Brush: `perfect_freehand` 2.5.2+1 (2026-01-26), 194 likes, 160 pts, dl30 3,912, MIT; repo steveruizok/perfect-freehand-dart ★280, pushed 2026-07-04 — [pub.dev](https://pub.dev/packages/perfect_freehand); [GitHub](https://github.com/steveruizok/perfect-freehand-dart)
- `getStroke(points, options: StrokeOptions(size, thinning, smoothing, streamline, simulatePressure…))` returns outline points; example `StrokePainter` renders via CustomPainter — [perfect-freehand-dart](https://github.com/steveruizok/perfect-freehand-dart)
- Drawing widgets: `flutter_drawing_board` 1.0.1+2 (2026-01-20, 270 likes, MIT, fluttercandies) — [pub.dev](https://pub.dev/packages/flutter_drawing_board); `scribble` 0.10.0+1 (2024-04-06, 227 likes, MIT; repo pushed 2026-05-25) — [pub.dev](https://pub.dev/packages/scribble); omarhurani/flutter_painter (★153, MIT, pushed 2026-11-15; draws scribbles/text/images = stickers) — [GitHub](https://github.com/omarhurani/flutter_painter); `flutter_painter_v2` is marked **discontinued** on pub.dev — [pub.dev](https://pub.dev/packages/flutter_painter_v2)
- Save to gallery: `gal` 3.0.2 (2026-12-15), 609 likes, 160 pts, BSD-3-Clause, repo ★216 pushed 2026-12-15 — [pub.dev](https://pub.dev/packages/gal); alternatives `saver_gallery` 5.1.0 (MIT, 2026-05-29) — [pub.dev](https://pub.dev/packages/saver_gallery), `image_gallery_saver_plus` 5.1.1 (MIT, 2026-07-14) — [pub.dev](https://pub.dev/packages/image_gallery_saver_plus)

### Inferences
- Recommendation: author coloring pages as SVG where every fillable region is a closed `<path>` with an id; parse with `xml` + `path_parsing`/`svg_path_parser` into `ui.Path` objects; hit-test with `Path.contains` (topmost first); fill = store `regionId -> color` map (trivial undo stack, trivial persistence in SQLite, re-render at any resolution). Draw outlines on top in a separate layer.
- If raster pages are unavoidable (e.g. AI-generated line art), precompute region label maps offline (connected components) as in LFColoringBook rather than flood-filling at tap time; or implement a scanline fill on `image` in an isolate with a black-outline guard.
- Brush mode: `perfect_freehand` for strokes + own command-list undo; stickers = positioned widgets/images serialized as data. Avoid discontinued `flutter_painter_v2`.

### Gaps
- No well-maintained Flutter "SVG region coloring" package found; would be custom code (~a few hundred lines).
- Source of good CC0 coloring-page SVGs not researched here.

## 3. Letter / number tracing

### Takeaway
`tracing_game` (MIT) is the only relevant pub.dev package; it is small (7 likes) and stale (last publish 2025-01-16) but its data format is a good blueprint: per-glyph JSON with ordered strokes of normalized (0–1) points. Romanian diacritics (ă, â, î, ș, ț) are not covered, so plan to author your own stroke JSON and implement checking (distance-to-path + stroke order + coverage).

### Cited Findings
- `tracing_game` 0.0.4+1, published 2025-01-16, 7 likes, 120 pts, dl30 57, MIT; repo ZeyadShawki/flutter_tracing ★9, pushed 2025-01-16 — [pub.dev](https://pub.dev/packages/tracing_game); [GitHub](https://github.com/ZeyadShawki/flutter_tracing)
- Supports English upper/lower letters, Arabic letters, English numbers 1–10, words, and shapes (circle, rectangle, 4 triangle types); options for outer/inner/dotted colors, `showAnchor` finger guide; callbacks `onTracingUpdated`, `onCurrentTracingScreenFinished`, `onGameFinished` — [flutter_tracing README](https://github.com/ZeyadShawki/flutter_tracing)
- Data format (inspected `lib/assets/phontics_assets_points/english_phontics/A_PointsInfo.json`): `{"char":"A","strokes":[{"points":["0.6375,0.18","0.5025,0.115",…]},{"points":[…]}]}` — ordered strokes of normalized x,y points — [flutter_tracing repo](https://github.com/ZeyadShawki/flutter_tracing)
- `flutter_onedollar_handtrace` 0.1.2 ($1 Unistroke recognizer), 2024-08-01, 0 likes, MIT — [pub.dev](https://pub.dev/packages/flutter_onedollar_handtrace)
- `fountain_pen` 0.2.1 (2026-10-29, Apache-2.0): animates text written stroke by stroke (Latin supported) — useful for "watch how to write" demo — [pub.dev](https://pub.dev/packages/fountain_pen)
- `writing_guidelines` 0.0.2 (MIT): four-line handwriting grid background (display only) — [pub.dev](https://pub.dev/packages/writing_guidelines)
- `text_to_path_maker` 0.6.0 (2023-05-20, Apache-2.0): converts font glyphs to Paths — [pub.dev](https://pub.dev/packages/text_to_path_maker)
- Stroke-data references: KanjiVG (★1,437, pushed 2026-11-28; GitHub NOASSERTION, project uses CC BY-SA) — [KanjiVG/kanjivg](https://github.com/KanjiVG/kanjivg); hanzi-writer (★5,097, MIT, pushed 2025-12-31; stroke-order animation + quiz/accuracy for Chinese) — [chanind/hanzi-writer](https://github.com/chanind/hanzi-writer); Hershey fonts (single-stroke vector fonts, ★99, pushed 2018) — [kamalmostafa/hershey-fonts](https://github.com/kamalmostafa/hershey-fonts)
- Printable tracing sheets: domsson/tracedletters — "Free alphabet letter tracing worksheets", CC0-1.0, ★12 — [GitHub](https://github.com/domsson/tracedletters); andrewringler/letter-trace (Processing.js) — [GitHub](https://github.com/andrewringler/letter-trace)

### Inferences
- Recommendation: do not depend on `tracing_game`; copy its *format idea* and hand-author JSON for the Romanian school alphabet (capital "de tipar" first for ages 3–6, plus digits 0–9), including diacritics as an extra stroke (breve, comma, circumflex). Store as assets.
- Accuracy checking technique (hanzi-writer-style): (1) sample expected stroke into points; (2) child's stroke accepted if mean/max distance to expected polyline < tolerance (generous for age 3, e.g. ~8–10% of glyph height, tighter for 6), (3) start point near expected start (direction/order), (4) coverage ≥ ~80% of expected points visited. Show dotted guide + animated start arrow; advance stroke-by-stroke.
- Hershey single-stroke fonts are a possible starting source for centerlines (license: Hershey fonts are generally treated as free/permissive — verify), refined by hand.

### Gaps
- No existing Latin stroke-order dataset for Romanian school handwriting found; would need authoring.
- `tracing_game` source internals (how it measures accuracy) not read.

## 4. Maze generation for kids

### Takeaway
Use the **recursive backtracker** (long winding corridors, fewest dead ends — easiest for small children) implemented directly in Dart (~50 lines) with a seeded `Random(dateSeed)` for daily mazes; grow grid size with age. Existing Dart maze packages are stale but MIT and usable as references.

### Cited Findings
- Recursive backtracker: "long, winding passages; fewest dead-ends"; author's go-to for aesthetic mazes; Prim's/Kruskal's produce many short cul-de-sacs; Binary tree/Sidewinder have strong visible bias; Wilson/Aldous-Broder give uniform spanning trees but are inefficient; Growing tree can interpolate between backtracker and Prim — [Jamis Buck, Maze Generation: Algorithm Recap](https://weblog.jamisbuck.org/2011/2/7/maze-generation-algorithm-recap)
- `maze` 3.0.0 (Flutter maze game widget), published 2021-03-08, 24 likes, MIT; repo pblinux/maze ★20, pushed 2024-03-13 — [pub.dev](https://pub.dev/packages/maze); [GitHub](https://github.com/pblinux/maze)
- `maze_builder` 1.0.1 (2022-10-09, 7 likes, MIT), repo ★1 — [pub.dev](https://pub.dev/packages/maze_builder)
- csells/flutter_mazegen: ★29, BSD-3-Clause, pushed 2022-05-16 — [GitHub](https://github.com/csells/flutter_mazegen)
- munificent/rooms-and-mazes (Dart, by Bob Nystrom): ★147, pushed 2025-10-13 — [GitHub](https://github.com/munificent/rooms-and-mazes)
- ferenc-nemeth/maze-generation-algorithms (C++, MIT, ★93) — collection of algorithms — [GitHub](https://github.com/ferenc-nemeth/maze-generation-algorithms)
- Dev-Owl/Mazeball (Flutter + Flame + Box2D maze game, Apache-2.0, ★47) — [GitHub](https://github.com/Dev-Owl/Mazeball)

### Inferences
- Suggested sizes (design judgement, not sourced): age 3 → 4×4–5×5 cells with very wide corridors; age 4 → 6×6; age 5 → 8×8; age 6 → 10×10–12×12. Start character (e.g. a mouse) top-left, goal (cheese) bottom-right; optionally choose goal as the farthest cell from start (BFS) to maximize path.
- Verify solvability is automatic (perfect maze = spanning tree); use BFS for hint/solution path and for "finger stays inside corridor" checking.
- Seed with `yyyymmdd + profileId + activityId` for reproducible "daily" worksheets.

### Gaps
- No pediatric/educational source found for maze-size-by-age recommendations.

## 5. Dot-to-dot and procedural worksheet generators

### Takeaway
No permissive, maintained dot-to-dot or preschool worksheet generator suitable for embedding was found; the most popular math worksheet generator is GPL-2.0 (Python). Build in Dart: sample points along SVG outline paths (`PathMetric`) for dot-to-dot, and simple seeded generators for counting/addition.

### Cited Findings
- januschung/math-worksheet-generator: ★542, GPL-2.0, Python, pushed 2025-11-03 (addition/subtraction/multiplication/division PDFs) — [GitHub](https://github.com/januschung/math-worksheet-generator)
- elebetsamer/math-worksheet-generator (Angular, MIT, ★24); Pietracoops/Math_Worksheet_Generator (MIT, ★7) — [GitHub](https://github.com/elebetsamer/math-worksheet-generator); [GitHub](https://github.com/Pietracoops/Math_Worksheet_Generator)
- Markopolo141/dot-to-dot-generator: generates dot-to-dot from an image, GPL-2.0, ★4, pushed 2020-08-18 (PostScript) — [GitHub](https://github.com/Markopolo141/dot-to-dot-generator)
- pub.dev search "dot to dot" returns only UI indicator packages (no dot-to-dot generator) — [pub.dev search API](https://pub.dev/api/search?q=dot+to+dot)
- `polylabel` 1.0.1 (pole of inaccessibility; good for placing labels/numbers inside polygons), BSD-3-Clause, dl30 ~389k — [pub.dev](https://pub.dev/packages/polylabel)
- `simplify` 1.1.0 (polyline simplification, BSD-2-Clause, 2024-03-28) — [pub.dev](https://pub.dev/packages/simplify)

### Inferences
- Dot-to-dot technique: take a single closed SVG outline path → `path.computeMetrics()` → sample N points at equal arc length (N by age: ~5–10 for age 3, 10–20 for 4–5, 20–30 for 6) → optionally simplify (Douglas-Peucker via `simplify`) and keep corners → number dots in order, place numbers offset along outward normal → reveal full picture on completion.
- Worksheet engine: one `WorksheetGenerator` interface per type (counting, which-is-more, simple +/− within 5/10, missing number, letter-find, matching pairs, maze, dot-to-dot, tracing), all seeded by date+profile, with difficulty from profile age/level (GCompris-style datasets).

### Gaps
- No open-source preschool-specific worksheet generator (letters, matching, pre-math) with permissive license found.

## 6. Romania map puzzle (41 județe + București)

### Takeaway
Best permissive source: **geoBoundaries ROU ADM1** — 42 units (41 counties + București), **CC BY 4.0**, from World Bank data, with pre-simplified GeoJSON and TopoJSON downloads. Fastest path in Flutter: the MIT package `countries_world_map` already contains SVG paths for all 42 `RO-xx` ISO codes. Simplify with mapshaper, convert to Flutter `Path`s, render with CustomPainter, hit-test with `Path.contains`, and snap pieces with a distance threshold.

### Cited Findings
- geoBoundaries API for ROU/ADM1: boundaryCanonical "Counties", admUnitCount **42**, source World Bank, license **Creative Commons Attribution 4.0 (CC BY 4.0)**, source updated 2024-09-27, build 2026-11-06; provides full GeoJSON, `_simplified.geojson` and TopoJSON — [geoBoundaries API ROU ADM1](https://www.geoboundaries.org/api/current/gbOpen/ROU/ADM1/); repo wmgeolab/geoBoundaries ★439, pushed 2026-11-23 — [GitHub](https://github.com/wmgeolab/geoBoundaries)
- `countries_world_map` 1.3.0 (2024-04-12), 86 likes, 140 pts, MIT; repo simplewidgets/countries_world_map ★35, pushed 2026-05-20; file `lib/data/maps/countries/romania.dart` (~300 KB) defines 42 regions with ids RO-AB … RO-VS incl. RO-B (București) — [pub.dev](https://pub.dev/packages/countries_world_map); [GitHub](https://github.com/simplewidgets/countries_world_map)
- ANCPI county geometry is published under the Open Government License; geo-spatial.org (Cristian Balint, Vasile Crăciunescu) converted it to shapefiles under the same license (as stated on Wikimedia Commons file pages) — [Wikimedia Commons: Arad jud Arad.svg](https://en.wikipedia.com/wiki/File:Arad_jud_Arad.svg)
- akaleeroy/romania-uat (★4, no license file, pushed 2020-07-17) uses geo-spatial.org UAT polygons (GeoJSON 20.12.2019) and shows mapshaper commands, e.g. `mapshaper ro_uat_poligon.geojson name="" -simplify 0.009 -split countyMn -o format=geojson`, and SVG export with `-proj EPSG:3844 … -o id-field="natcode" format=svg` — [GitHub](https://github.com/akaleeroy/romania-uat)
- cimi/romania-choropleth (D3, archived, ★28): converted shapefile → GeoJSON (GDAL) → TopoJSON, greatly reducing size — [GitHub](https://github.com/cimi/romania-choropleth)
- civicnet/geojson-romania (★3, no license, pushed 2019-12-29, WIP) — [GitHub](https://github.com/civicnet/geojson-romania)
- Natural Earth Admin-1 is public domain (some attribute columns e.g. woe_*, gns_*, code_hasc have unchecked licensing) — [Natural Earth Admin 1](https://www.naturalearthdata.com/?p=1518); [datahub geo-ne-admin1](https://datahub.io/core/geo-ne-admin1)
- HDX "Romania – Subnational Edge-matched Administrative Boundaries" (ANCPI + ITOS, admin 0–2) — [HDX cod-em-rou](https://data.humdata.org/dataset/cod-em-rou) (page returned 403; license not verified)
- mapshaper: mbloch/mapshaper ★4,223, pushed 2026-12-15 (GitHub license NOASSERTION) — [GitHub](https://github.com/mbloch/mapshaper)
- `geojson_vi` 2.2.5 (GeoJSON parser, MIT, 2024-06-27) — [pub.dev](https://pub.dev/packages/geojson_vi); `polylabel` for label placement — [pub.dev](https://pub.dev/packages/polylabel)

### Inferences
- Recommendation: download geoBoundaries simplified GeoJSON (CC BY 4.0 → add attribution in "Despre" screen), run `mapshaper -simplify` (e.g. 1–3% with `keep-shapes`), project (EPSG:3844 Stereo70 or a simple equirectangular with cos(46°) scaling), export to a compact JSON of rings per county keyed by ISO code; at build time or startup convert to `ui.Path`. Avoid needing GeoJSON parsing at runtime.
- `countries_world_map` is a quick MIT shortcut, but the original data provenance of its Romania paths is unverified — check before relying on it legally.
- Puzzle mechanics for ages 3–6: show faint outline map; draggable county pieces (each piece = its own Path rendered in a `CustomPaint` sized to its bounds); snap when centroid within ~5–8% of map width of target; for age 3 start with 4–6 big regions (historical regions: Transilvania, Moldova, Muntenia…) and individual counties for older kids. Speak the county name via TTS on placement.

### Gaps
- Provenance/license of `countries_world_map` Romania paths not confirmed (README grep found no source credit).
- Whether Natural Earth admin-1 Romania layer has exactly 42 counties not verified.

## 7. SQLite with safe migrations (drift vs sqflite), DB location, backup

### Takeaway
Use **drift** (MIT, Flutter Favorite, 2,500 likes, very active) for profiles/progress: typed schema, `schemaVersion`, generated step-by-step migrations and generated migration tests (`dart run drift_dev make-migrations`) that verify data survives upgrades. With sqlite3 3.x, `sqlite3_flutter_libs` is now EOL. The DB lives in the app's databases/documents dir, which Android Auto Backup includes by default (25 MB limit).

### Cited Findings
- `drift` 2.36.0 (2026-12-09), 2,500 likes, 160 pts, dl30 ~2.15M, Flutter Favorite, MIT; simolus3/drift ★3,313, pushed 2026-12-16 — [pub.dev](https://pub.dev/packages/drift); [GitHub](https://github.com/simolus3/drift)
- `drift_flutter` 0.3.1 (2026-07-11, MIT), `drift_dev` 2.36.0 — [drift_flutter](https://pub.dev/packages/drift_flutter); [drift_dev](https://pub.dev/packages/drift_dev)
- `sqflite` 2.4.7 (2026-12-11), 5,584 likes, Flutter Favorite, BSD-2-Clause; tekartik/sqflite ★3,019, pushed 2026-12-14 — [pub.dev](https://pub.dev/packages/sqflite); [GitHub](https://github.com/tekartik/sqflite)
- `sqlite3` 3.9.3 (2026-12-06, MIT); `sqlite3_flutter_libs` 0.6.0+eol: "only relates to version 2.x of package:sqlite3 … remove this package from your dependencies after adopting version 3.x" — [sqlite3](https://pub.dev/packages/sqlite3); [sqlite3_flutter_libs](https://pub.dev/packages/sqlite3_flutter_libs)
- Drift migration workflow: configure databases in `build.yaml` (`drift_dev` options; default `schema_dir: drift_schemas/`, `test_dir: test/drift/`); run `dart run drift_dev make-migrations` before changing schema; bump `schemaVersion`; rerun → generates `database.steps.dart` with `stepByStep(from1To2: …)` for `onUpgrade` and migration tests incl. a data-integrity test; docs call manual migrations "error-prone" and "can lead to data loss"; `beforeOpen` runs on every open (gate with `details.wasCreated`/`hadUpgrade`); on Android uninstalling may not remove a backed-up database — [Drift migrations docs](https://drift.simonbinder.eu/migrations/)
- Android Auto Backup (API 23+): backs up shared prefs, `getFilesDir()`, `getDatabasePath()` and `getExternalFilesDir()` by default; excludes cache/no_backup; up to 25 MB per app to user's Google Drive; restored on reinstall before first launch; control via `android:fullBackupContent` (≤ Android 11) and `android:dataExtractionRules` (Android 12+ / target 31+), domains `database`, `file`, `sharedpref` … — [Android Auto Backup](https://developer.android.com/identity/data/autobackup)

### Inferences
- Recommendation: drift + `drift_flutter` (`driftDatabase(name: 'jocul_carlei')`), commit `drift_schemas/` JSON dumps to git and run generated migration tests in CI before every release — directly addresses the "data survives updates" requirement (in-place APK updates never delete app data; only uninstall does).
- Keep `allowBackup=true` and include `database` domain so profiles survive device change/reinstall; also offer a manual "Export/Import backup" (copy .sqlite file to Downloads via SAF) because Drive backup depends on user settings.
- Keep drawings as PNG files in app documents dir referenced by path from SQLite (keeps DB small, under 25 MB backup cap — or exclude drawings from backup).

### Gaps
- Exact on-disk path used by `drift_flutter` on Android (databases dir vs app documents dir) not verified in this pass.

## 8. TTS (Romanian) and audio playback

### Takeaway
`flutter_tts` (MIT, 1,608 likes; last release 2026-01-05) is the standard: use `getVoices` and filter `locale == 'ro-RO'`, prefer `network_required == '0'` voices, then `setVoice({'name':…, 'locale':'ro-RO'})`; add the Android 11 `<queries>` TTS_SERVICE intent. Romanian voice availability depends on the device's engine (usually Google Speech Services) — not verified. For a fully offline guaranteed voice, Piper via `sherpa_onnx` (Apache-2.0) has only one Romanian voice ("mihai", dataset CC0), which is likely male. Pre-recorded clips (GCompris GPL voices or own recordings) via `just_audio`/`audioplayers` remain the most predictable for key phrases.

### Cited Findings
- `flutter_tts` 4.2.5 (2026-01-05), 1,608 likes, 150 pts, dl30 ~905k, MIT; dlutton/flutter_tts ★765, pushed 2026-01-05 — [pub.dev](https://pub.dev/packages/flutter_tts); [GitHub](https://github.com/dlutton/flutter_tts)
- API: `getVoices` (Android voice maps include `name`, `locale`, `quality`, `latency`, `network_required`, `features`), `setVoice({"name": "Karen", "locale": "en-AU"})`, `getEngines`/`setEngine` (Android), `setLanguage`, `isLanguageAvailable`, `setSpeechRate`, `setPitch`, `awaitSpeakCompletion(true)`, `synthesizeToFile(...)` (Android/iOS); Android 11+ requires `<queries><intent><action android:name="android.intent.action.TTS_SERVICE"/></intent></queries>` — [flutter_tts README](https://pub.dev/packages/flutter_tts)
- `sherpa_onnx` 2.0.4 (2026-12-09), 131 likes, dl30 ~160k, Apache-2.0; k2-fsa/sherpa-onnx ★16,666, pushed 2026-12-16 (offline TTS/ASR incl. Piper models) — [pub.dev](https://pub.dev/packages/sherpa_onnx); [GitHub](https://github.com/k2-fsa/sherpa-onnx)
- Piper voices repo has only `ro/ro_RO/mihai`; model card: 1 speaker, medium quality, 22,050 Hz, dataset license CC0, "Requires Piper 1.5 or higher" — [piper-voices ro_RO](https://huggingface.co/rhasspy/piper-voices/tree/main/ro/ro_RO); [mihai MODEL_CARD](https://huggingface.co/rhasspy/piper-voices/raw/main/ro/ro_RO/mihai/medium/MODEL_CARD)
- rhasspy/piper is **archived** (★11,348); successor OHF-Voice/piper1-gpl is **GPL-3.0** (★6,649, pushed 2026-12-15) — [rhasspy/piper](https://github.com/rhasspy/piper); [OHF-Voice/piper1-gpl](https://github.com/OHF-Voice/piper1-gpl)
- `just_audio` 0.10.6 (2026-06-29), 4,154 likes, Flutter Favorite, MIT/Apache; ryanheise/just_audio ★1,226 — [pub.dev](https://pub.dev/packages/just_audio); [GitHub](https://github.com/ryanheise/just_audio)
- `audioplayers` 6.8.1 (2026-06-27), 3,454 likes, MIT; bluefireteam/audioplayers ★2,147, pushed 2026-12-10 — [pub.dev](https://pub.dev/packages/audioplayers); [GitHub](https://github.com/bluefireteam/audioplayers)
- `soundpool` is discontinued/unlisted — [pub.dev](https://pub.dev/packages/soundpool)
- GCompris Romanian voices (alphabet, colors, words, praise) — GPL V3+ — [gcompris-data voices LICENSE](https://raw.githubusercontent.com/KDE/gcompris-data/master/voices/LICENSE)

### Inferences
- Recommendation: `flutter_tts` with a voice picker in parental settings (list ro-RO voices, auto-pick first offline female-sounding one; names like `ro-ro-x-...-local` on Google engine); fallback dialog guiding parent to install Romanian voice data in Android TTS settings. Pre-generate fixed phrases (instructions, praise, letter names, county names) to audio files at first run via `synthesizeToFile` to avoid latency, or ship recorded clips.
- `audioplayers` (MIT, Blue Fire team, also used by Flame) for short SFX/voice clips; `just_audio` if gapless playlists or richer control needed.
- Piper/sherpa_onnx: only one (male) Romanian voice and Piper ≥1.5 requirement — sherpa-onnx compatibility unverified; adds ~60 MB+ model; keep as an optional future path.

### Gaps
- Could not verify whether Google "Speech Recognition & Synthesis" currently offers a Romanian **offline female** voice; must be tested on the target tablet (`getVoices` dump).
- Whether sherpa-onnx ships a converted `vits-piper-ro_RO-mihai` model not verified.

## 9. Animations, confetti, SVG, state management, localization

### Takeaway
All mainstream choices are permissive and healthy as of Dec 2026: `flutter_svg`/`vector_graphics` (flutter.dev), `lottie` and `rive` (MIT) for character animation, `flame` (MIT) only for game-like screens, `confetti` (MIT, stable but last published 2024-09), `flutter_animate` (BSD-3) for UI micro-animations; state: `flutter_riverpod` or `flutter_bloc` (both MIT, very active); localization via `flutter_localizations` + `intl` (BSD-3).

### Cited Findings
| Package | Version / published | Likes | dl30 | License | Repo ★ / last push |
|---|---|---|---|---|---|
| [flutter_svg](https://pub.dev/packages/flutter_svg) | 2.6.0 / 2026-12-11 (flutter.dev) | 5,944 | ~7.15M | MIT | dnfield/flutter_svg ★1,684 (old repo pushed 2024-11-01; moved to flutter/packages) |
| [vector_graphics](https://pub.dev/packages/vector_graphics) | 1.3.2 / 2026-12-01 | 125 | ~7.08M | BSD-3 | flutter/packages |
| [vector_graphics_compiler](https://pub.dev/packages/vector_graphics_compiler) | 1.3.9 / 2026-12-15 | 124 | ~7.27M | BSD-3 | flutter/packages |
| [lottie](https://pub.dev/packages/lottie) | 3.8.2 / 2026-11-02 | 4,589 | ~2.30M | MIT | [xvrh/lottie-flutter](https://github.com/xvrh/lottie-flutter) ★1,302 / 2026-11-17 |
| [rive](https://pub.dev/packages/rive) | 0.14.11 / 2026-08-03 | 1,953 | ~511k | MIT | [rive-app/rive-flutter](https://github.com/rive-app/rive-flutter) ★1,545 / 2026-12-15 |
| [flame](https://pub.dev/packages/flame) | 1.38.2 / 2026-08-27, Flutter Favorite | 2,342 | ~182k | MIT | [flame-engine/flame](https://github.com/flame-engine/flame) ★10,846 / 2026-12-15 |
| [confetti](https://pub.dev/packages/confetti) | 0.8.0 / 2024-09-28 | 1,646 | ~472k | MIT | [funwithflutter/flutter_confetti](https://github.com/funwithflutter/flutter_confetti) ★458 / 2024-09-28 |
| [flutter_animate](https://pub.dev/packages/flutter_animate) | 4.5.2 / 2024-11-25, Flutter Favorite | 4,263 | ~1.44M | BSD-3 | gskinner/flutter_animate |
| [flutter_riverpod](https://pub.dev/packages/flutter_riverpod) | 3.5.0 / 2026-11-06 | 2,925 | ~4.71M | MIT | [rrousselGit/riverpod](https://github.com/rrousselGit/riverpod) ★7,444 / 2026-12-16 |
| [flutter_bloc](https://pub.dev/packages/flutter_bloc) | 9.1.4 / 2026-12-16, Flutter Favorite | 8,090 | ~2.47M | MIT | [felangel/bloc](https://github.com/felangel/bloc) ★12,495 / 2026-12-16 |
| [provider](https://pub.dev/packages/provider) | 6.1.6 / 2026-12-10 | 11,015 | ~1.04M | MIT | rrousselGit/provider |
| [intl](https://pub.dev/packages/intl) | 0.20.3 / 2026-06-25 (dart.dev) | 6,117 | ~15.1M | BSD-3 | dart-lang/i18n |
| [wakelock_plus](https://pub.dev/packages/wakelock_plus) | 1.8.2 / 2026-10-22 | 652 | ~3.0M | BSD-3 | fluttercommunity |

### Inferences
- `vector_graphics_compiler` can precompile SVG assets at build time (faster load than parsing SVG at runtime) for decorative art; coloring pages still need raw path data (own parser) for hit-testing.
- Rive state machines are well suited for an interactive mascot (idle/happy/encourage states); Lottie for one-shot celebrations; `confetti` is fine despite 2024 publish (simple, stable, MIT).
- Flame only where a game loop is needed (e.g. maze with moving character); most activities can be plain widgets + CustomPainter.
- State: Riverpod 3 (or Bloc) — either is fine; Riverpod pairs well with drift streams.
- Localization: Romanian-only UI can use `flutter_localizations` + ARB/`intl` from day one to keep strings out of code; set `locale: Locale('ro')`.

### Gaps
- `flutter_localizations` is part of the Flutter SDK (not on pub.dev API) — no separate stats.

## 10. Performance tips for tablets (landscape, large canvases, CustomPainter, RepaintBoundary)

### Takeaway
Keep heavy painting isolated and cached: split static layers (outline, background) from dynamic ones (current stroke), avoid `saveLayer`/Opacity/clipping in animations, localize `setState`, use lazy builders, and budget <16 ms/frame (8 ms on 120 Hz tablets), measuring in profile mode.

### Cited Findings
- `saveLayer()` "allocates an offscreen buffer … might trigger a render target switch"; "Excessive calls to saveLayer() can cause jank"; detect with `checkerboardOffscreenLayers` — [Flutter performance best practices](https://docs.flutter.dev/perf/best-practices)
- Prefer semitransparent colors over `Opacity`; clipping is costly — "Avoid clipping in an animation. If possible, pre-clip the image before animating it." — [Flutter performance best practices](https://docs.flutter.dev/perf/best-practices)
- "Localize the setState() call to the part of the subtree whose UI actually needs to change"; pass static subtrees as `child` to `AnimatedBuilder` — [Flutter performance best practices](https://docs.flutter.dev/perf/best-practices)
- Use lazy builder constructors for large lists/grids (e.g. gallery of drawings, profile list) — [Flutter performance best practices](https://docs.flutter.dev/perf/best-practices)
- Frame budget: 16 ms on 60 Hz (build ≤8 ms + render ≤8 ms); under 8 ms total on high-refresh devices; measure in profile mode — [Flutter performance best practices](https://docs.flutter.dev/perf/best-practices)
- LFColoringBook precomputes region masks because flood fill is expensive — [LFColoringBook](https://github.com/ebarellar/LFColoringBook)

### Inferences
- Coloring/drawing canvas: wrap the static outline layer and the committed-strokes layer each in a `RepaintBoundary`; paint the in-progress stroke in a separate small `CustomPainter` that repaints via a `Listenable` (`CustomPainter(repaint: notifier)`) rather than `setState` on the whole screen. Periodically "flatten" committed strokes to a `ui.Image` (`PictureRecorder` → `toImage`) to keep paint cost constant as strokes accumulate; keep undo as command list + snapshots.
- Run raster work (flood fill with `image`, PNG encoding for saving) in an isolate (`compute`/`Isolate.run`).
- Lock orientation to landscape (`SystemChrome.setPreferredOrientations`), use `wakelock_plus` during activities, design for large touch targets.
- Cache parsed SVG `Path`s for map/coloring pages (parse once, reuse), and scale via canvas transform instead of rebuilding paths.

### Gaps
- RepaintBoundary and Impeller-specific guidance not covered on the fetched page (see docs.flutter.dev/perf/impeller and rendering-performance pages) — tips above are standard practice but not cited from an official source in this pass.
