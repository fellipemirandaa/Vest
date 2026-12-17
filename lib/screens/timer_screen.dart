import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../data/subjects.dart';
import '../logic/progress_store.dart';
import '../logic/study_timer.dart';

class TimerScreen extends StatefulWidget {
  const TimerScreen({
    super.key,
    required this.timer,
    required this.store,
    required this.subject,
    required this.topic,
    required this.onSubjectChanged,
    this.now,
  });

  final StudyTimer timer;
  final ProgressStore store;
  final Subject subject;
  final String? topic;
  final ValueChanged<Subject> onSubjectChanged;
  final Clock? now;

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    widget.timer.addListener(_onTimerChanged);
    _syncTicker();
  }

  @override
  void didUpdateWidget(TimerScreen old) {
    super.didUpdateWidget(old);
    if (old.timer != widget.timer) {
      old.timer.removeListener(_onTimerChanged);
      widget.timer.addListener(_onTimerChanged);
      _syncTicker();
    }
  }

  @override
  void dispose() {
    _ticker?.cancel();
    widget.timer.removeListener(_onTimerChanged);
    super.dispose();
  }

  void _onTimerChanged() {
    _syncTicker();
    if (mounted) setState(() {});
  }

  /// Só deixa o relógio da tela rodando enquanto o cronômetro corre.
  void _syncTicker() {
    if (widget.timer.isRunning) {
      _ticker ??= Timer.periodic(const Duration(seconds: 1), (_) {
        if (mounted) setState(() {});
      });
    } else {
      _ticker?.cancel();
      _ticker = null;
    }
  }

  void _save() {
    final t = widget.timer;
    t.pause();
    final elapsed = t.elapsed;
    final now = (widget.now ?? DateTime.now)();
    final saved = widget.store.addSession(widget.subject, elapsed, now);
    t.reset();
    if (saved) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Sessão salva: ${StudyTimer.formatShort(elapsed)} de ${widget.subject.label}'),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = widget.timer;
    final s = widget.subject;

    final Widget mainButton;
    if (t.isRunning) {
      mainButton = FilledButton.icon(
        key: const Key('btn-pause'),
        onPressed: t.pause,
        icon: const Icon(Icons.pause),
        label: const Text('Pausar'),
      );
    } else if (t.isPaused) {
      mainButton = FilledButton.icon(
        key: const Key('btn-resume'),
        onPressed: t.resume,
        icon: const Icon(Icons.play_arrow),
        label: const Text('Retomar'),
      );
    } else {
      mainButton = FilledButton.icon(
        key: const Key('btn-start'),
        onPressed: t.start,
        icon: const Icon(Icons.play_arrow),
        label: const Text('Iniciar'),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Cronômetro de estudo', style: theme.textTheme.headlineSmall),
        const SizedBox(height: 12),
        Text('Matéria', style: theme.textTheme.labelLarge),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final subj in Subject.values)
              ChoiceChip(
                key: Key('chip-${subj.name}'),
                avatar: Icon(subj.icon, size: 18, color: subj.color),
                label: Text(subj.label),
                selected: subj == s,
                showCheckmark: false,
                onSelected: t.isIdle ? (_) => widget.onSubjectChanged(subj) : null,
              ),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          color: Color.alphaBlend(s.color.withValues(alpha: 0.10), theme.colorScheme.surface),
          surfaceTintColor: Colors.transparent,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
            child: Column(
              children: [
                Text(widget.topic ?? s.label,
                    key: const Key('timer-topic'),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium),
                const SizedBox(height: 12),
                Text(
                  StudyTimer.format(t.elapsed),
                  key: const Key('timer-display'),
                  style: theme.textTheme.displayMedium?.copyWith(
                    fontFeatures: const [FontFeature.tabularFigures()],
                    color: s.color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  t.isRunning
                      ? 'Estudando…'
                      : t.isPaused
                          ? 'Pausado'
                          : 'Pronto para começar',
                  key: const Key('timer-status'),
                ),
                const SizedBox(height: 20),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    mainButton,
                    OutlinedButton.icon(
                      key: const Key('btn-reset'),
                      onPressed: t.isIdle ? null : t.reset,
                      icon: const Icon(Icons.restart_alt),
                      label: const Text('Reiniciar'),
                    ),
                    FilledButton.tonalIcon(
                      key: const Key('btn-save'),
                      onPressed: t.elapsed.inSeconds >= 1 ? _save : null,
                      icon: const Icon(Icons.save),
                      label: const Text('Salvar sessão'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        ListenableBuilder(
          listenable: widget.store,
          builder: (context, _) => _Stats(store: widget.store, now: widget.now),
        ),
      ],
    );
  }
}

class _Stats extends StatelessWidget {
  const _Stats({required this.store, this.now});

  final ProgressStore store;
  final Clock? now;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final today = store.timeOn((now ?? DateTime.now)());
    final total = store.totalTime;
    final maxSecs = Subject.values
        .map((s) => store.timeFor(s).inSeconds)
        .fold<int>(0, (a, b) => a > b ? a : b);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Estatísticas', style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: _Tile(label: 'Hoje', value: StudyTimer.formatShort(today), keyName: 'stat-today')),
              Expanded(child: _Tile(label: 'Total', value: StudyTimer.formatShort(total), keyName: 'stat-total')),
              Expanded(child: _Tile(label: 'Sessões', value: '${store.sessions}', keyName: 'stat-sessions')),
            ]),
            const SizedBox(height: 16),
            for (final s in Subject.values)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(children: [
                  SizedBox(width: 100, child: Text(s.label)),
                  Expanded(
                    child: LinearProgressIndicator(
                      value: maxSecs == 0 ? 0 : store.timeFor(s).inSeconds / maxSecs,
                      color: s.color,
                      minHeight: 8,
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 84,
                    child: Text(StudyTimer.formatShort(store.timeFor(s)), textAlign: TextAlign.end),
                  ),
                ]),
              ),
          ],
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.label, required this.value, required this.keyName});

  final String label;
  final String value;
  final String keyName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(children: [
      Text(value, key: Key(keyName), style: theme.textTheme.titleLarge),
      Text(label, style: theme.textTheme.bodySmall),
    ]);
  }
}
