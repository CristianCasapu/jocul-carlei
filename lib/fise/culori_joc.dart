import 'dart:ui';

/// Culorile din fișe, cu forma de masculin („triunghiul galben”) și de feminin („bulina galbenă”).
enum CuloareJoc {
  rosu('roșu', 'roșie', Color(0xFFE2584D)),
  galben('galben', 'galbenă', Color(0xFFF5C842)),
  albastru('albastru', 'albastră', Color(0xFF4F8FD8)),
  verde('verde', 'verde', Color(0xFF5DB36B)),
  portocaliu('portocaliu', 'portocalie', Color(0xFFF28C38)),
  mov('mov', 'mov', Color(0xFF9466C9));

  const CuloareJoc(this.masculin, this.feminin, this.c);

  final String masculin;
  final String feminin;
  final Color c;
}

/// Culoarea cu care se încurcă cel mai ușor.
CuloareJoc apropiata(CuloareJoc c) => switch (c) {
  CuloareJoc.rosu => CuloareJoc.portocaliu,
  CuloareJoc.portocaliu => CuloareJoc.rosu,
  CuloareJoc.galben => CuloareJoc.portocaliu,
  CuloareJoc.albastru => CuloareJoc.mov,
  CuloareJoc.mov => CuloareJoc.albastru,
  CuloareJoc.verde => CuloareJoc.albastru,
};
