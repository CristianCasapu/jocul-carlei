import 'package:flutter/services.dart' show appFlavor;

/// Varianta de distribuție: `github` (actualizări din GitHub Releases, cu
/// internet) sau `play` (fără internet).
enum Varianta { github, play }

Varianta variantaDin(String? flavor) =>
    flavor == 'play' ? Varianta.play : Varianta.github;

final Varianta varianta = variantaDin(appFlavor);
