# Jocul Carlei

Joc educativ pentru tablete Android, pentru copiii de grădiniță (3–6 ani).
Fișe de lucru generate zilnic (cifre, litere, labirinturi, colorat, harta
României), o educatoare care vorbește românește și un telefon de jucărie cu
prieteni animăluțe. Funcționează fără internet; nu are reclame și nu colectează
date.

## Construire

```bash
flutter pub get
flutter run --flavor github   # cu actualizări din GitHub Releases
flutter run --flavor play     # fără internet (pentru Google Play)
```

## Verificări

```bash
flutter analyze && flutter test && bash tool/check_sedila.sh
```

## Licențe

- Cod: MIT (`LICENSE`).
- Fonturi: Andika și Baloo 2, SIL Open Font License (`assets/fonts/OFL-*.txt`).
- Ilustrații: vezi `design/*/LICENSE`.

Design: `docs/superpowers/specs/2026-12-16-jocul-carlei-design.md`.
