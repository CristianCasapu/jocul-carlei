import 'package:material_ui/material_ui.dart';

import 'tokeni.dart';

/// Domeniile de activitate; fiecare are culoarea lui (date, nu interacțiune).
enum Domeniu { numere, litere, logica, grafisme, lumea, colorat }

@immutable
class JocTema extends ThemeExtension<JocTema> {
  const JocTema({
    this.inel = Tokeni.ring,
    this.tintaMin = Tokeni.targetMin,
    this.tintaMare = Tokeni.targetL,
    this.margineSigura = Tokeni.edgeSafe,
    this.succesMoale = Tokeni.successSoft,
    this.indiciu = Tokeni.hint,
    this.primaryInk = Tokeni.primaryInk,
  });

  final Color inel;
  final double tintaMin;
  final double tintaMare;
  final double margineSigura;
  final Color succesMoale;
  final Color indiciu;
  final Color primaryInk;

  Color accent(Domeniu d) => Tokeni.accent[d.index];
  Color peAccent(Domeniu d) => Tokeni.onAccent[d.index];
  Color accentPuternic(Domeniu d) => Tokeni.accentStrong[d.index];
  Color accentMoale(Domeniu d) => Tokeni.accentSoft[d.index];

  @override
  JocTema copyWith({Color? inel, double? tintaMin, double? margineSigura}) =>
      JocTema(
        inel: inel ?? this.inel,
        tintaMin: tintaMin ?? this.tintaMin,
        tintaMare: tintaMare,
        margineSigura: margineSigura ?? this.margineSigura,
        succesMoale: succesMoale,
        indiciu: indiciu,
        primaryInk: primaryInk,
      );

  @override
  JocTema lerp(JocTema? other, double t) => t < .5 || other == null ? this : other;
}

TextStyle _t(String font, FontWeight w, double size, double h,
        [double spacing = 0]) =>
    TextStyle(
        fontFamily: font,
        fontWeight: w,
        fontSize: size,
        height: h,
        letterSpacing: spacing,
        color: Tokeni.onSurface);

/// Scara tipografică din design system (M3, mărită pentru tabletă).
TextTheme _text() {
  const ti = Tokeni.fontTitlu, tx = Tokeni.fontText;
  const w6 = FontWeight.w600, w7 = FontWeight.w700, w4 = FontWeight.w400;
  return TextTheme(
    displayLarge: _t(ti, w6, 64, 1.08, -.64),
    displayMedium: _t(ti, w6, 52, 1.1, -.52),
    displaySmall: _t(ti, w6, 44, 1.12, -.44),
    headlineLarge: _t(ti, w6, 38, 1.18),
    headlineMedium: _t(ti, w6, 32, 1.2),
    headlineSmall: _t(ti, w6, 28, 1.25),
    titleLarge: _t(tx, w7, 26, 1.3),
    titleMedium: _t(tx, w7, 22, 1.3),
    titleSmall: _t(tx, w7, 19, 1.35),
    bodyLarge: _t(tx, w4, 22, 1.5),
    bodyMedium: _t(tx, w4, 19, 1.5),
    bodySmall: _t(tx, w4, 16, 1.5),
    labelLarge: _t(tx, w7, 19, 1.25, .19),
    labelMedium: _t(tx, w7, 16, 1.25, .16),
    labelSmall: _t(tx, w7, 14, 1.25, .14),
  );
}

ThemeData temaJoc() {
  const scheme = ColorScheme(
    brightness: Brightness.light,
    primary: Tokeni.primary,
    onPrimary: Tokeni.onPrimary,
    primaryContainer: Tokeni.primaryContainer,
    onPrimaryContainer: Tokeni.onPrimaryContainer,
    secondary: Tokeni.secondary,
    onSecondary: Tokeni.onSecondary,
    secondaryContainer: Tokeni.secondaryContainer,
    onSecondaryContainer: Tokeni.onSecondaryContainer,
    tertiary: Tokeni.tertiary,
    onTertiary: Tokeni.onTertiary,
    tertiaryContainer: Tokeni.tertiaryContainer,
    onTertiaryContainer: Tokeni.onTertiaryContainer,
    error: Tokeni.error,
    onError: Tokeni.onError,
    errorContainer: Tokeni.errorContainer,
    onErrorContainer: Tokeni.onErrorContainer,
    surface: Tokeni.surface,
    onSurface: Tokeni.onSurface,
    onSurfaceVariant: Tokeni.onSurfaceVariant,
    surfaceContainerLowest: Tokeni.surfaceContainerLowest,
    surfaceContainerLow: Tokeni.surfaceContainerLow,
    surfaceContainer: Tokeni.surfaceContainer,
    surfaceContainerHigh: Tokeni.surfaceContainerHigh,
    surfaceContainerHighest: Tokeni.surfaceContainerHighest,
    outline: Tokeni.outline,
    outlineVariant: Tokeni.outlineVariant,
    inverseSurface: Tokeni.inverseSurface,
    onInverseSurface: Tokeni.inverseOnSurface,
    inversePrimary: Tokeni.inversePrimary,
    shadow: Tokeni.shadow,
    scrim: Tokeni.shadow,
  );
  final text = _text();
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: Tokeni.surface,
    fontFamily: Tokeni.fontText,
    textTheme: text,
    splashFactory: NoSplash.splashFactory,
    materialTapTargetSize: MaterialTapTargetSize.padded,
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: Tokeni.primary,
        foregroundColor: Tokeni.onPrimary,
        minimumSize: const Size(Tokeni.targetParent, Tokeni.targetParent),
        textStyle: text.labelLarge,
        shape: const StadiumBorder(),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: Tokeni.primaryInk,
        minimumSize: const Size(Tokeni.targetParent, Tokeni.targetParent),
        textStyle: text.labelLarge,
      ),
    ),
    cardTheme: const CardThemeData(
      color: Tokeni.surfaceContainerLowest,
      elevation: 1,
      shadowColor: Tokeni.shadow,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(Tokeni.radiusL))),
    ),
    dialogTheme: const DialogThemeData(
      backgroundColor: Tokeni.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(Tokeni.radiusXl))),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected) ? Tokeni.onSecondary : Tokeni.outline),
      trackColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected) ? Tokeni.secondary : Tokeni.surface2),
    ),
    extensions: const [JocTema()],
  );
}
