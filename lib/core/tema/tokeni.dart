import 'package:material_ui/material_ui.dart';

/// Tokenii direcției „A · Grădina însorită”, copiați din
/// `design/design-system/styles.css` (`:root`).
abstract final class Tokeni {
  // Interacțiune
  static const primary = Color(0xFFF7B28C);
  static const onPrimary = Color(0xFF4F210E);
  static const primaryContainer = Color(0xFFFFE1CF);
  static const onPrimaryContainer = Color(0xFF542613);
  static const primaryInk = Color(0xFF9A4825);
  static const secondary = Color(0xFFA3E1C5);
  static const onSecondary = Color(0xFF0A392C);
  static const secondaryContainer = Color(0xFFD7F3E5);
  static const onSecondaryContainer = Color(0xFF0D3C2E);
  static const tertiary = Color(0xFFF6E59B);
  static const onTertiary = Color(0xFF48340E);
  static const tertiaryContainer = Color(0xFFFBF3CD);
  static const onTertiaryContainer = Color(0xFF4B3711);

  // Feedback
  static const error = Color(0xFFBC4A41);
  static const onError = Color(0xFFFEFBF8);
  static const errorContainer = Color(0xFFFEE0DC);
  static const onErrorContainer = Color(0xFF68231E);
  static const success = Color(0xFF287C42);
  static const onSuccess = Color(0xFFFEFBF8);
  static const successSoft = Color(0xFFCFF3D5);
  static const onSuccessSoft = Color(0xFF163F21);
  static const hint = Color(0xFFF7DD7D);
  static const onHint = Color(0xFF45310B);
  static const ring = Color(0xFF137E63);

  // Suprafețe
  static const surface = Color(0xFFFDF6E8);
  static const onSurface = Color(0xFF3E2C1F);
  static const surface2 = Color(0xFFF9ECD8);
  static const onSurfaceVariant = Color(0xFF655142);
  static const surfaceContainerLowest = Color(0xFFFFFCF6);
  static const surfaceContainerLow = Color(0xFFFCF3E4);
  static const surfaceContainer = Color(0xFFFAEFDD);
  static const surfaceContainerHigh = Color(0xFFF7E9D5);
  static const surfaceContainerHighest = Color(0xFFF4E4CE);
  static const outline = Color(0xFF8A7666);
  static const outlineVariant = Color(0xFFDECEBC);
  static const inverseSurface = Color(0xFF3D3026);
  static const inverseOnSurface = Color(0xFFF4EEE4);
  static const inversePrimary = Color(0xFFFBBA96);
  static const shadow = Color(0xFF3E2C1F);

  // Domenii: fill, text pe fill, contur puternic, fundal moale
  static const accent = [
    Color(0xFFF6CEA0),
    Color(0xFFB7DAFF),
    Color(0xFFDDCCFE),
    Color(0xFF9BE6E1),
    Color(0xFFB8E4B8),
    Color(0xFFFEC6C3),
  ];
  static const onAccent = [
    Color(0xFF452900),
    Color(0xFF0C3254),
    Color(0xFF362650),
    Color(0xFF013936),
    Color(0xFF133A16),
    Color(0xFF501E1F),
  ];
  static const accentStrong = [
    Color(0xFF9D6304),
    Color(0xFF2A75BA),
    Color(0xFF7E5DB1),
    Color(0xFF05837E),
    Color(0xFF38853E),
    Color(0xFFB14E4E),
  ];
  static const accentSoft = [
    Color(0xFFFCE9D5),
    Color(0xFFE0EFFE),
    Color(0xFFF0E9FE),
    Color(0xFFD4F5F2),
    Color(0xFFE0F3DF),
    Color(0xFFFEE7E5),
  ];

  // Formă
  static const radiusXs = 8.0, radiusS = 14.0, radiusM = 22.0;
  static const radiusL = 32.0, radiusXl = 44.0, radiusFull = 999.0;

  // Spațiere (grilă de 4)
  static const space1 = 4.0, space2 = 8.0, space3 = 12.0, space4 = 16.0;
  static const space5 = 24.0, space6 = 32.0, space7 = 48.0, space8 = 64.0;

  // Ținte și margini
  static const targetMin = 128.0, targetL = 160.0, targetParent = 48.0;
  static const edgeSafe = 28.0;

  // „Ascultă, apoi apasă”
  static const armDuration = Duration(seconds: 4);
  static const ringW = 8.0, ringGap = 6.0;

  // Mișcare
  static const durShort = Duration(milliseconds: 120);
  static const durMedium = Duration(milliseconds: 240);
  static const durLong = Duration(milliseconds: 400);
  static const easeStandard = Cubic(.2, 0, 0, 1);
  static const easeEmphasized = Cubic(.05, .7, .1, 1);
  static const easeSpring = Cubic(.34, 1.36, .5, 1);
  static const pressScale = .95;

  // Iconițe
  static const iconChild = 56.0, iconChildL = 72.0;

  // Fonturi
  static const fontText = 'Andika';
  static const fontTitlu = 'Baloo2';
}
