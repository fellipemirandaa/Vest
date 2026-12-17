import 'package:flutter/foundation.dart';

/// Função que devolve o instante atual. Injetável para testes.
typedef Clock = DateTime Function();

enum TimerStatus { idle, running, paused }

/// Cronômetro de estudo: iniciar, pausar, retomar e reiniciar.
///
/// Não usa `Timer` internamente: o tempo é calculado a partir do relógio,
/// então ele continua certo mesmo se a tela demorar a atualizar.
class StudyTimer extends ChangeNotifier {
  StudyTimer({Clock? clock}) : _now = clock ?? DateTime.now;

  final Clock _now;
  Duration _accumulated = Duration.zero;
  DateTime? _startedAt;
  TimerStatus _status = TimerStatus.idle;

  TimerStatus get status => _status;
  bool get isRunning => _status == TimerStatus.running;
  bool get isPaused => _status == TimerStatus.paused;
  bool get isIdle => _status == TimerStatus.idle;

  /// Tempo total estudado nesta sessão.
  Duration get elapsed {
    final started = _startedAt;
    if (_status == TimerStatus.running && started != null) {
      final running = _now().difference(started);
      return _accumulated + (running.isNegative ? Duration.zero : running);
    }
    return _accumulated;
  }

  /// Inicia (ou retoma, se estiver pausado).
  void start() {
    if (_status == TimerStatus.running) return;
    _startedAt = _now();
    _status = TimerStatus.running;
    notifyListeners();
  }

  /// Igual a [start]; existe para deixar o código das telas mais claro.
  void resume() => start();

  /// Pausa e guarda o tempo corrido até agora.
  void pause() {
    if (_status != TimerStatus.running) return;
    _accumulated = elapsed;
    _startedAt = null;
    _status = TimerStatus.paused;
    notifyListeners();
  }

  /// Zera o cronômetro.
  void reset() {
    _accumulated = Duration.zero;
    _startedAt = null;
    _status = TimerStatus.idle;
    notifyListeners();
  }

  /// Formata como HH:MM:SS.
  static String format(Duration d) {
    final total = d.isNegative ? 0 : d.inSeconds;
    final h = total ~/ 3600;
    final m = (total % 3600) ~/ 60;
    final s = total % 60;
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(h)}:${two(m)}:${two(s)}';
  }

  /// Formato curto para estatísticas: "2 h 05 min", "45 min", "30 s".
  static String formatShort(Duration d) {
    final total = d.isNegative ? 0 : d.inSeconds;
    final h = total ~/ 3600;
    final m = (total % 3600) ~/ 60;
    if (h > 0) return '$h h ${m.toString().padLeft(2, '0')} min';
    if (m > 0) return '$m min';
    return '${total % 60} s';
  }
}
