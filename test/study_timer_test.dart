import 'package:flutter_test/flutter_test.dart';
import 'package:rumo_medicina/logic/study_timer.dart';

/// Relógio falso: o teste avança o tempo à mão.
class FakeClock {
  DateTime now = DateTime(2027, 3, 10, 8);
  void advance(Duration d) => now = now.add(d);
  DateTime call() => now;
}

void main() {
  late FakeClock clock;
  late StudyTimer timer;

  setUp(() {
    clock = FakeClock();
    timer = StudyTimer(clock: clock.call);
  });

  test('começa parado e zerado', () {
    expect(timer.status, TimerStatus.idle);
    expect(timer.elapsed, Duration.zero);
  });

  test('conta o tempo enquanto está rodando', () {
    timer.start();
    clock.advance(const Duration(minutes: 25));
    expect(timer.isRunning, isTrue);
    expect(timer.elapsed, const Duration(minutes: 25));
  });

  test('pausar congela o tempo', () {
    timer.start();
    clock.advance(const Duration(seconds: 90));
    timer.pause();
    clock.advance(const Duration(hours: 1));
    expect(timer.isPaused, isTrue);
    expect(timer.elapsed, const Duration(seconds: 90));
  });

  test('retomar soma ao tempo anterior', () {
    timer.start();
    clock.advance(const Duration(minutes: 10));
    timer.pause();
    clock.advance(const Duration(minutes: 5));
    timer.resume();
    clock.advance(const Duration(minutes: 20));
    expect(timer.elapsed, const Duration(minutes: 30));
  });

  test('vários ciclos de pausa acumulam certo', () {
    for (var i = 0; i < 4; i++) {
      timer.start();
      clock.advance(const Duration(minutes: 15));
      timer.pause();
      clock.advance(const Duration(minutes: 3));
    }
    expect(timer.elapsed, const Duration(hours: 1));
  });

  test('reiniciar zera e volta ao estado inicial', () {
    timer.start();
    clock.advance(const Duration(minutes: 7));
    timer.reset();
    expect(timer.status, TimerStatus.idle);
    expect(timer.elapsed, Duration.zero);
    clock.advance(const Duration(minutes: 7));
    expect(timer.elapsed, Duration.zero);
  });

  test('iniciar duas vezes não reinicia a contagem', () {
    timer.start();
    clock.advance(const Duration(minutes: 2));
    timer.start();
    clock.advance(const Duration(minutes: 3));
    expect(timer.elapsed, const Duration(minutes: 5));
  });

  test('pausar parado não faz nada', () {
    timer.pause();
    expect(timer.status, TimerStatus.idle);
  });

  test('relógio voltando no tempo não gera tempo negativo', () {
    timer.start();
    clock.advance(const Duration(minutes: -5));
    expect(timer.elapsed, Duration.zero);
  });

  test('avisa os ouvintes a cada mudança de estado', () {
    var calls = 0;
    timer.addListener(() => calls++);
    timer.start();
    timer.pause();
    timer.resume();
    timer.reset();
    expect(calls, 4);
  });

  group('formatação', () {
    test('HH:MM:SS', () {
      expect(StudyTimer.format(Duration.zero), '00:00:00');
      expect(StudyTimer.format(const Duration(seconds: 59)), '00:00:59');
      expect(StudyTimer.format(const Duration(hours: 2, minutes: 5, seconds: 9)), '02:05:09');
      expect(StudyTimer.format(const Duration(hours: 101)), '101:00:00');
    });

    test('formato curto', () {
      expect(StudyTimer.formatShort(const Duration(seconds: 30)), '30 s');
      expect(StudyTimer.formatShort(const Duration(minutes: 45)), '45 min');
      expect(StudyTimer.formatShort(const Duration(hours: 2, minutes: 5)), '2 h 05 min');
    });
  });
}
