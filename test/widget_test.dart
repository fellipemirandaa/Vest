import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rumo_medicina/app.dart';
import 'package:rumo_medicina/data/subjects.dart';
import 'package:rumo_medicina/logic/progress_store.dart';
import 'package:rumo_medicina/logic/study_timer.dart';

class FakeClock {
  DateTime now = DateTime(2027, 3, 10, 8);
  void advance(Duration d) => now = now.add(d);
  DateTime call() => now;
}

String textOf(WidgetTester tester, String key) =>
    (tester.widget(find.byKey(Key(key))) as Text).data!;

void main() {
  late FakeClock clock;
  late ProgressStore store;
  late StudyTimer timer;

  setUp(() {
    clock = FakeClock();
    store = ProgressStore();
    timer = StudyTimer(clock: clock.call);
  });

  Future<void> pumpApp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.6;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(RumoMedicinaApp(store: store, timer: timer));
    await tester.pumpAndSettle();
  }

  Future<void> openTab(WidgetTester tester, String label) async {
    await tester.tap(find.descendant(of: find.byType(NavigationBar), matching: find.text(label)));
    await tester.pumpAndSettle();
  }

  testWidgets('abre no cronograma com os meses', (tester) async {
    await pumpApp(tester);
    expect(find.text('Cronograma 2027'), findsOneWidget);
    expect(find.byKey(const Key('month-1')), findsOneWidget);
    expect(textOf(tester, 'overall-progress'), 'Progresso do ano: 0%');
  });

  testWidgets('marcar tópico no mês atualiza o progresso', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byKey(const Key('month-1')));
    await tester.pumpAndSettle();
    expect(find.text('Janeiro · Base'), findsOneWidget);

    await tester.tap(find.byKey(const Key('check-m1-biologia-0')));
    await tester.pump();
    expect(store.isDone('m1-biologia-0'), isTrue);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(textOf(tester, 'overall-progress'), isNot('Progresso do ano: 0%'));
  });

  testWidgets('tocar num tópico abre o cronômetro com ele', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byKey(const Key('month-2')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Leis de Newton'));
    await tester.pumpAndSettle();
    expect(textOf(tester, 'sheet-title'), 'Leis de Newton');
    await tester.tap(find.byKey(const Key('sheet-study')));
    await tester.pumpAndSettle();
    expect(textOf(tester, 'timer-topic'), 'Leis de Newton');
    final chip = tester.widget<ChoiceChip>(find.byKey(const Key('chip-fisica')));
    expect(chip.selected, isTrue);
  });

  testWidgets('cronômetro: iniciar, pausar, retomar, reiniciar', (tester) async {
    await pumpApp(tester);
    await openTab(tester, 'Cronômetro');
    expect(textOf(tester, 'timer-display'), '00:00:00');

    await tester.tap(find.byKey(const Key('btn-start')));
    clock.advance(const Duration(minutes: 1, seconds: 5));
    await tester.pump(const Duration(seconds: 1));
    expect(textOf(tester, 'timer-display'), '00:01:05');
    expect(textOf(tester, 'timer-status'), 'Estudando…');

    await tester.tap(find.byKey(const Key('btn-pause')));
    await tester.pump();
    clock.advance(const Duration(minutes: 10));
    await tester.pump(const Duration(seconds: 1));
    expect(textOf(tester, 'timer-display'), '00:01:05');
    expect(textOf(tester, 'timer-status'), 'Pausado');

    await tester.tap(find.byKey(const Key('btn-resume')));
    clock.advance(const Duration(seconds: 55));
    await tester.pump(const Duration(seconds: 1));
    expect(textOf(tester, 'timer-display'), '00:02:00');

    await tester.tap(find.byKey(const Key('btn-reset')));
    await tester.pump();
    expect(textOf(tester, 'timer-display'), '00:00:00');
    expect(find.byKey(const Key('btn-start')), findsOneWidget);
  });

  testWidgets('salvar sessão soma nas estatísticas da matéria', (tester) async {
    await pumpApp(tester);
    await openTab(tester, 'Cronômetro');
    await tester.tap(find.byKey(const Key('chip-quimica')));
    await tester.pump();

    await tester.tap(find.byKey(const Key('btn-start')));
    clock.advance(const Duration(minutes: 40));
    await tester.pump(const Duration(seconds: 1));
    await tester.ensureVisible(find.byKey(const Key('btn-save')));
    await tester.tap(find.byKey(const Key('btn-save')));
    await tester.pump();

    expect(store.timeFor(Subject.quimica), const Duration(minutes: 40));
    expect(store.sessions, 1);
    expect(textOf(tester, 'timer-display'), '00:00:00');
    expect(textOf(tester, 'stat-sessions'), '1');
    expect(textOf(tester, 'stat-total'), '40 min');
    await tester.pump(const Duration(seconds: 5)); // fecha o aviso
  });

  testWidgets('não deixa trocar de matéria com o cronômetro rodando', (tester) async {
    await pumpApp(tester);
    await openTab(tester, 'Cronômetro');
    await tester.tap(find.byKey(const Key('btn-start')));
    await tester.pump();
    final chip = tester.widget<ChoiceChip>(find.byKey(const Key('chip-fisica')));
    expect(chip.onSelected, isNull);
    await tester.tap(find.byKey(const Key('btn-pause')));
    await tester.pump();
  });

  testWidgets('material mostra os livros obrigatórios', (tester) async {
    await pumpApp(tester);
    await openTab(tester, 'Material');
    await tester.tap(find.text('Livros obrigatórios (FUVEST 2028)'));
    await tester.pumpAndSettle();
    expect(find.text('A paixão segundo G. H. (1964), Clarice Lispector'), findsOneWidget);
  });

  testWidgets('exercício: ver resposta e marcar acerto', (tester) async {
    await pumpApp(tester);
    await openTab(tester, 'Exercícios');
    await tester.ensureVisible(find.byKey(const Key('filter-matematica')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('filter-matematica')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('ex-bio-1')), findsNothing);
    expect(find.byKey(const Key('answer-mat-2')), findsNothing);

    await tester.tap(find.byKey(const Key('reveal-mat-2')));
    await tester.pumpAndSettle();
    expect(find.text('x = 2 ou x = 3.'), findsOneWidget);

    await tester.tap(find.byKey(const Key('right-mat-2')));
    await tester.pumpAndSettle();
    expect(store.resultOf('mat-2'), isTrue);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    await tester.drag(find.byKey(const Key('ex-mat-2')), const Offset(0, 2000));
    await tester.pumpAndSettle();
    expect(textOf(tester, 'exercise-score'), startsWith('Acertos: 1 de 1'));
  });
}
