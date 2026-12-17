import 'package:material_ui/material_ui.dart';

import 'data/schedule.dart';
import 'data/subjects.dart';
import 'logic/progress_store.dart';
import 'logic/study_timer.dart';
import 'screens/exercises_screen.dart';
import 'screens/material_screen.dart';
import 'screens/schedule_screen.dart';
import 'screens/timer_screen.dart';

class RumoMedicinaApp extends StatelessWidget {
  const RumoMedicinaApp({super.key, required this.store, this.timer});

  final ProgressStore store;
  final StudyTimer? timer;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rumo à Medicina USP',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF0B5394),
        useMaterial3: true,
        fontFamily: 'DejaVuSans',
        splashFactory: InkRipple.splashFactory,
      ),
      scrollBehavior: const _NoStretchScrollBehavior(),
      home: HomeShell(store: store, timer: timer ?? StudyTimer()),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.store, required this.timer});

  final ProgressStore store;
  final StudyTimer timer;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _tab = 0;
  Subject _subject = Subject.biologia;
  String? _topic;

  void _studyTopic(Topic t) {
    final timer = widget.timer;
    setState(() {
      _tab = 1;
      // Não troca a matéria no meio de uma sessão em andamento.
      if (timer.isIdle) {
        _subject = t.subject;
        _topic = t.title;
      }
    });
    if (!timer.isIdle && _topic != t.title) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Salve ou reinicie a sessão atual antes de trocar de tópico.'),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      ScheduleScreen(months: schedule2027, store: widget.store, onStudy: _studyTopic),
      TimerScreen(
        timer: widget.timer,
        store: widget.store,
        subject: _subject,
        topic: _topic,
        onSubjectChanged: (s) => setState(() {
          _subject = s;
          _topic = null;
        }),
      ),
      const MaterialScreen(),
      ExercisesScreen(store: widget.store),
    ];
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: IndexedStack(index: _tab, children: pages),
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.calendar_month), label: 'Cronograma'),
          NavigationDestination(icon: Icon(Icons.timer), label: 'Cronômetro'),
          NavigationDestination(icon: Icon(Icons.library_books), label: 'Material'),
          NavigationDestination(icon: Icon(Icons.quiz), label: 'Exercícios'),
        ],
      ),
    );
  }
}

/// Rolagem sem o efeito "esticar" (que depende de shader na web).
class _NoStretchScrollBehavior extends MaterialScrollBehavior {
  const _NoStretchScrollBehavior();

  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails details) {
    return GlowingOverscrollIndicator(
      axisDirection: details.direction,
      color: Theme.of(context).colorScheme.primary,
      child: child,
    );
  }
}
