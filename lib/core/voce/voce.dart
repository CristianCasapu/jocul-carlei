import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../text/diacritice.dart';
import 'alegere_voce.dart';

export 'alegere_voce.dart';

enum StareVoce { gata, lipsesteLimba, lipsesteMotorul, initializare }

const motorGoogle = 'com.google.android.tts';
const limbaRomana = 'ro-RO';

/// Adaptor peste motorul de sinteză, înlocuibil în teste.
abstract class MotorTts {
  Future<List<String>> motoare();
  Future<void> folosesteMotor(String motor);
  Future<bool> limbaDisponibila(String limba);
  Future<void> seteazaLimba(String limba);
  Future<List<Map<String, String>>> voci();
  Future<void> seteazaVoce(Map<String, String> voce);
  Future<void> seteazaViteza(double v);
  Future<void> seteazaTon(double t);
  Future<void> seteazaVolum(double v);

  /// Se încheie când rostirea s-a terminat sau a fost oprită.
  Future<void> rosteste(String text);
  Future<void> opreste();
}

class MotorFlutterTts implements MotorTts {
  MotorFlutterTts([FlutterTts? tts]) : _tts = tts ?? FlutterTts();
  final FlutterTts _tts;
  bool _pregatit = false;

  Completer<void>? _rostire;

  /// Rostirea curentă a început: un „gata”/„anulat” întârziat de la una
  /// oprită înainte nu o încheie pe cea nouă.
  bool _pornita = false;

  void _sfarsit() {
    if (_pornita) _incheie();
  }

  void _incheie() {
    final c = _rostire;
    _rostire = null;
    if (c != null && !c.isCompleted) c.complete();
  }

  Future<void> _pregateste() async {
    if (_pregatit) return;
    _pregatit = true;
    // sfârșitul vine din handler-e: la eroare, pluginul nu încheie `speak`
    await _tts.awaitSpeakCompletion(false);
    _tts
      ..setStartHandler(() => _pornita = true)
      ..setCompletionHandler(_sfarsit)
      ..setCancelHandler(_sfarsit)
      ..setErrorHandler((_) => _incheie());
  }

  @override
  Future<List<String>> motoare() async => ((await _tts.getEngines) as List?)?.map((e) => '$e').toList() ?? const [];
  @override
  Future<void> folosesteMotor(String motor) async {
    await _tts.setEngine(motor);
    await _pregateste();
  }

  @override
  Future<bool> limbaDisponibila(String limba) async => (await _tts.isLanguageAvailable(limba)) == true;
  @override
  Future<void> seteazaLimba(String limba) async => _tts.setLanguage(limba);
  @override
  Future<List<Map<String, String>>> voci() async {
    final lista = (await _tts.getVoices) as List? ?? const [];
    return [
      for (final v in lista)
        if (v is Map) {for (final e in v.entries) '${e.key}': '${e.value}'},
    ];
  }

  @override
  Future<void> seteazaVoce(Map<String, String> voce) async =>
      _tts.setVoice({'name': voce['name'] ?? '', 'locale': voce['locale'] ?? limbaRomana});
  @override
  Future<void> seteazaViteza(double v) async => _tts.setSpeechRate(v);
  @override
  Future<void> seteazaTon(double t) async => _tts.setPitch(t);
  @override
  Future<void> seteazaVolum(double v) async => _tts.setVolume(v);
  @override
  Future<void> rosteste(String text) async {
    await _pregateste();
    _incheie();
    final c = _rostire = Completer<void>();
    _pornita = false;
    final r = await _tts.speak(text);
    if (r != 1) _incheie();
    await c.future;
  }

  @override
  Future<void> opreste() async {
    await _tts.stop();
    _incheie();
  }
}

typedef CanalVoce = Future<bool> Function(String metoda);

const _canal = MethodChannel('ro.cristiancasapu.joculcarlei/tts');

Future<bool> _canalNativ(String metoda) async {
  try {
    return await _canal.invokeMethod<bool>(metoda) ?? false;
  } on PlatformException {
    return false;
  } on MissingPluginException {
    return false;
  }
}

/// Cât poate dura cel mult rostirea lui [text] la [viteza] (0,5 = normal).
Duration limitaRostire(String text, double viteza) {
  final f = 0.5 / viteza.clamp(0.1, 2.0);
  return Duration(milliseconds: 1500 + (text.length * 150 * f).round());
}

class Voce {
  Voce(this._motor, {this.viteza = 0.45, this.ton = 1.05, this.volum = 1.0, this.idVoce, CanalVoce? canal})
    : _canalFn = canal ?? _canalNativ;

  final MotorTts _motor;
  final CanalVoce _canalFn;
  double viteza, ton, volum;

  /// Vocea aleasă de părinte (numele ei), dacă există.
  String? idVoce;

  StareVoce _stare = StareVoce.initializare;
  StareVoce get stare => _stare;
  Map<String, String>? _voce;
  Map<String, String>? get voceCurenta => _voce;
  List<Map<String, String>> _vociRo = const [];
  List<Map<String, String>> get vociRomanesti => _vociRo;

  final _vorbeste = StreamController<bool>.broadcast();
  Stream<bool> get vorbeste => _vorbeste.stream;
  bool _acum = false;
  bool get vorbesteAcum => _acum;
  int _generatie = 0;
  Timer? _limita;

  void _seteaza(bool v) {
    if (_acum == v) return;
    _acum = v;
    _vorbeste.add(v);
  }

  Future<StareVoce> init() async {
    try {
      final motoare = await _motor.motoare();
      if (!motoare.contains(motorGoogle)) {
        return _stare = StareVoce.lipsesteMotorul;
      }
      await _motor.folosesteMotor(motorGoogle);
      if (!await _motor.limbaDisponibila(limbaRomana)) {
        return _stare = StareVoce.lipsesteLimba;
      }
      await _motor.seteazaLimba(limbaRomana);
      final toate = await _motor.voci();
      _vociRo = toate.where((v) => (v['locale'] ?? '').toLowerCase().replaceAll('_', '-') == 'ro-ro').toList();
      final aleasa =
          (idVoce == null ? null : _vociRo.where((v) => v['name'] == idVoce).firstOrNull) ?? alegeVoceFeminina(toate);
      if (aleasa != null) {
        _voce = aleasa;
        await _motor.seteazaVoce(aleasa);
      }
      await aplicaReglaje();
      return _stare = StareVoce.gata;
    } on Object {
      return _stare = StareVoce.lipsesteMotorul;
    }
  }

  Future<void> aplicaReglaje() async {
    await _motor.seteazaViteza(viteza);
    await _motor.seteazaTon(ton);
    await _motor.seteazaVolum(volum);
  }

  Future<void> alegeVoce(Map<String, String> voce) async {
    _voce = voce;
    idVoce = voce['name'];
    await _motor.seteazaVoce(voce);
  }

  /// Rostește [text]; dacă vorbea deja, oprește rostirea anterioară.
  /// Fără voce gata, nu face nimic (textul rămâne pe ecran).
  Future<void> spune(String text, {double? ton, double? viteza}) async {
    if (_stare != StareVoce.gata) return;
    final gen = ++_generatie;
    if (_acum) await _motor.opreste();
    // o rostire mai nouă a venit cât așteptam: ea vorbește, asta nu
    if (gen != _generatie) return;
    if (ton != null) await _motor.seteazaTon(ton);
    if (viteza != null) await _motor.seteazaViteza(viteza);
    if (gen != _generatie) return;
    _seteaza(true);
    final t = normalizeazaDiacritice(text);
    try {
      // dacă motorul nu anunță sfârșitul (eroare de sinteză), nu rămânem
      // „în vorbire” pentru totdeauna: altfel nicio a doua atingere nu trece
      final gata = Completer<void>();
      _limita?.cancel();
      _limita = Timer(limitaRostire(t, viteza ?? this.viteza), () {
        if (!gata.isCompleted) gata.complete();
      });
      unawaited(
        _motor
            .rosteste(t)
            .then(
              (_) => gata.isCompleted ? null : gata.complete(),
              onError: (Object _) => gata.isCompleted ? null : gata.complete(),
            ),
      );
      await gata.future;
    } on Object {
      // o rostire eșuată nu oprește jocul
    } finally {
      if (gen == _generatie) {
        _limita?.cancel();
        _seteaza(false);
        if (ton != null || viteza != null) await aplicaReglaje();
      }
    }
  }

  Future<void> opreste() async {
    _generatie++;
    _limita?.cancel();
    await _motor.opreste();
    _seteaza(false);
  }

  /// Deschide instalarea datelor vocale (româna), altfel pagina motorului
  /// Google în magazin.
  Future<void> instaleazaRomana() async {
    if (await _canalFn('instaleazaDate')) return;
    await _canalFn('deschideMagazinTts');
  }

  Future<void> dispose() async {
    _limita?.cancel();
    await _vorbeste.close();
  }
}
