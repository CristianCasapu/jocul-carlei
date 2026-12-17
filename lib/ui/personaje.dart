import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../core/tema/tokeni.dart';

/// Un personaj desenat și unde îi e capul, pentru portrete decupate.
/// [cx], [cy] = centrul capului (fracții din imagine); [k] = zoom.
class Personaj {
  const Personaj(this.cheie, this.nume, this.cx, this.cy, this.k);
  final String cheie;
  final String nume;
  final double cx, cy, k;
  String get fisier => 'assets/personaje/$cheie.svg';
}

const avatare = <String, Personaj>{
  'fetita': Personaj('fetita', 'Fetița', .52, .21, 2.5),
  'baietel': Personaj('baietel', 'Băiețelul', .51, .23, 2.5),
  'vulpita': Personaj('vulpita', 'Vulpița', .46, .31, 2.0),
  'iepuras': Personaj('iepuras', 'Iepurașul', .49, .27, 2.0),
  'ursulet': Personaj('ursulet', 'Ursulețul', .48, .31, 2.0),
  'pisicuta': Personaj('pisicuta', 'Pisicuța', .48, .28, 2.0),
};

const infatisari = <String, Personaj>{
  '1': Personaj('educatoare-1', 'Înfățișarea 1', .52, .33, 1.55),
  '2': Personaj('educatoare-2', 'Înfățișarea 2', .50, .34, 1.55),
  '3': Personaj('educatoare-3', 'Înfățișarea 3', .53, .30, 1.55),
  '4': Personaj('educatoare-4', 'Înfățișarea 4', .49, .36, 1.55),
};

Personaj avatarDin(String cheie) => avatare[cheie] ?? avatare['fetita']!;
Personaj educatoareDin(String cheie) => infatisari[cheie] ?? infatisari['1']!;

/// Culorile preferate (indexul se salvează în profil).
const culoriProfil = <(Color, String)>[
  (Tokeni.primary, 'piersică'),
  (Tokeni.tertiary, 'galben'),
  (Tokeni.secondary, 'verde mentă'),
  (Color(0xFFB8E4B8), 'verde'),
  (Color(0xFF9BE6E1), 'turcoaz'),
  (Color(0xFFB7DAFF), 'albastru'),
  (Color(0xFFDDCCFE), 'mov'),
  (Color(0xFFFEC6C3), 'roz'),
];

Color culoareProfil(int i) => culoriProfil[i.clamp(0, culoriProfil.length - 1)].$1;

/// Portretul decupat pe cap, rotund sau pătrat rotunjit.
class Portret extends StatelessWidget {
  const Portret(this.personaj, {super.key, this.patrat = false, this.contur});
  final Personaj personaj;
  final bool patrat;
  final Color? contur;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final s = box.maxWidth.isFinite ? box.maxWidth : box.maxHeight;
      final w = personaj.k * s;
      final forma = BorderRadius.circular(patrat ? Tokeni.radiusL : s / 2);
      return Container(
        width: s,
        height: s,
        decoration: BoxDecoration(
          color: Tokeni.surfaceContainerLowest,
          borderRadius: forma,
          border: contur == null ? null : Border.all(color: contur!, width: s * .055),
        ),
        child: ClipRRect(
          borderRadius: forma,
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Positioned(
                left: s / 2 - personaj.cx * w,
                top: s / 2 - personaj.cy * w,
                width: w,
                height: w,
                child: SvgPicture.asset(personaj.fisier),
              ),
            ],
          ),
        ),
      );
    },
  );
}

/// Personajul întreg (educatoarea pe ecranele mari).
class PersonajIntreg extends StatelessWidget {
  const PersonajIntreg(this.personaj, {super.key, required this.latime});
  final Personaj personaj;
  final double latime;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SvgPicture.asset(personaj.fisier, width: latime, height: latime),
  );
}
