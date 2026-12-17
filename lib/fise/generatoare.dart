import 'compara/generator.dart';
import 'culori/generator.dart';
import 'fisa.dart';
import 'forme/generator.dart';
import 'intrus/generator.dart';
import 'labirint/generator.dart';
import 'numara/generator.dart';
import 'perechi/generator.dart';

/// Toate generatoarele, după id.
final generatoare = <String, GeneratorFisa>{
  for (final g in <GeneratorFisa>[
    GeneratorNumara(),
    GeneratorCompara(),
    GeneratorForme(),
    GeneratorCulori(),
    GeneratorIntrus(),
    GeneratorPerechi(),
    GeneratorLabirint(),
  ])
    g.id: g,
};
