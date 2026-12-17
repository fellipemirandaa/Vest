import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:rumo_medicina/data/schedule.dart';
import 'package:rumo_medicina/data/subjects.dart';
import 'package:rumo_medicina/logic/progress_store.dart';

class FailingBackend implements ProgressBackend {
  @override
  Future<String?> read() async => throw Exception('disco indisponível');

  @override
  Future<void> write(String data) async => throw Exception('disco indisponível');
}

void main() {
  final day = DateTime(2027, 5, 4, 14);

  test('marcar e desmarcar tópico', () {
    final store = ProgressStore();
    final id = schedule2027.first.topics.first.id;
    store.toggleTopic(id);
    expect(store.isDone(id), isTrue);
    store.toggleTopic(id);
    expect(store.isDone(id), isFalse);
  });

  test('progresso do mês é a fração de tópicos feitos', () {
    final store = ProgressStore();
    final jan = schedule2027.first;
    final half = jan.topics.length ~/ 2;
    for (final t in jan.topics.take(half)) {
      store.toggleTopic(t.id);
    }
    expect(store.monthProgress(jan), closeTo(half / jan.topics.length, 1e-9));
    expect(store.monthProgress(schedule2027[1]), 0);
  });

  test('progresso do ano considera todos os meses', () {
    final store = ProgressStore();
    for (final t in schedule2027.expand((m) => m.topics)) {
      store.toggleTopic(t.id);
    }
    expect(store.overallProgress(schedule2027), 1.0);
  });

  test('sessões somam por matéria, por dia e no total', () {
    final store = ProgressStore();
    store.addSession(Subject.biologia, const Duration(minutes: 30), day);
    store.addSession(Subject.biologia, const Duration(minutes: 15), day);
    store.addSession(Subject.fisica, const Duration(minutes: 20), day.add(const Duration(days: 1)));
    expect(store.timeFor(Subject.biologia), const Duration(minutes: 45));
    expect(store.timeFor(Subject.fisica), const Duration(minutes: 20));
    expect(store.timeOn(day), const Duration(minutes: 45));
    expect(store.totalTime, const Duration(minutes: 65));
    expect(store.sessions, 3);
  });

  test('sessão de menos de 1 segundo é ignorada', () {
    final store = ProgressStore();
    expect(store.addSession(Subject.quimica, const Duration(milliseconds: 400), day), isFalse);
    expect(store.sessions, 0);
  });

  test('exercícios: placar de acertos', () {
    final store = ProgressStore();
    store.recordExercise('bio-1', true);
    store.recordExercise('bio-2', false);
    store.recordExercise('bio-2', true); // refez e acertou
    expect(store.answered, 2);
    expect(store.correct, 2);
    expect(store.resultOf('bio-2'), isTrue);
    expect(store.resultOf('nao-existe'), isNull);
  });

  test('salva e carrega o progresso', () async {
    final backend = MemoryBackend();
    final a = ProgressStore(backend: backend);
    a.toggleTopic('m1-biologia-0');
    a.addSession(Subject.matematica, const Duration(minutes: 50), day);
    a.recordExercise('mat-1', true);
    await Future<void>.delayed(Duration.zero);

    final b = await ProgressStore.load(backend);
    expect(b.isDone('m1-biologia-0'), isTrue);
    expect(b.timeFor(Subject.matematica), const Duration(minutes: 50));
    expect(b.timeOn(day), const Duration(minutes: 50));
    expect(b.resultOf('mat-1'), isTrue);
    expect(b.sessions, 1);
  });

  test('dados corrompidos não derrubam o app', () async {
    final b = await ProgressStore.load(MemoryBackend('{isso não é json'));
    expect(b.doneCount, 0);
    final c = await ProgressStore.load(MemoryBackend(jsonEncode({'done': 5, 'bySubject': {'xyz': 3}})));
    expect(c.doneCount, 0);
    expect(c.totalTime, Duration.zero);
  });

  test('falha no armazenamento: continua em memória', () async {
    final store = await ProgressStore.load(FailingBackend());
    store.toggleTopic('m2-fisica-0');
    await Future<void>.delayed(Duration.zero);
    expect(store.isDone('m2-fisica-0'), isTrue);
  });

  test('zerar tudo', () {
    final store = ProgressStore();
    store.toggleTopic('m1-biologia-0');
    store.addSession(Subject.humanas, const Duration(minutes: 5), day);
    store.resetAll();
    expect(store.doneCount, 0);
    expect(store.totalTime, Duration.zero);
    expect(store.sessions, 0);
  });

  test('dayKey usa ano-mês-dia com zeros', () {
    expect(dayKey(DateTime(2027, 1, 5)), '2027-01-05');
  });
}
