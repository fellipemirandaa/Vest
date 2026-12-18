import 'package:material_ui/material_ui.dart';

import '../data/schedule.dart';
import '../data/subjects.dart';
import '../data/videos.dart';
import '../logic/progress_store.dart';
import 'topic_sheet.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({
    super.key,
    required this.months,
    required this.store,
    required this.onStudy,
  });

  final List<MonthPlan> months;
  final ProgressStore store;
  final void Function(Topic) onStudy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final overall = store.overallProgress(months);
        final children = <Widget>[
          Text('Cronograma 2027', style: theme.textTheme.headlineSmall),
          const SizedBox(height: 4),
          Text('Toque num mês para ver os tópicos. Marque o que já estudou.',
              style: theme.textTheme.bodyMedium),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Progresso do ano: ${(overall * 100).round()}%',
                      key: const Key('overall-progress'),
                      style: theme.textTheme.titleMedium),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(value: overall, minHeight: 8),
                ],
              ),
            ),
          ),
        ];
        for (final phase in Phase.values) {
          final ms = months.where((m) => m.phase == phase).toList();
          if (ms.isEmpty) continue;
          children.add(Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 4),
            child: Text(phase.label, style: theme.textTheme.titleLarge),
          ));
          children.add(Text(phase.description, style: theme.textTheme.bodySmall));
          for (final m in ms) {
            final p = store.monthProgress(m);
            children.add(Card(
              child: ListTile(
                key: Key('month-${m.month}'),
                title: Text(m.name),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6),
                    LinearProgressIndicator(value: p),
                    const SizedBox(height: 4),
                    Text('${(p * 100).round()}% · ${m.topics.length} tópicos'),
                  ],
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => MonthScreen(month: m, store: store, onStudy: onStudy),
                )),
              ),
            ));
          }
        }
        return ListView(padding: const EdgeInsets.all(16), children: children);
      },
    );
  }
}

class MonthScreen extends StatelessWidget {
  const MonthScreen({
    super.key,
    required this.month,
    required this.store,
    required this.onStudy,
  });

  final MonthPlan month;
  final ProgressStore store;
  final void Function(Topic) onStudy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text('${month.name} · ${month.phase.label}')),
      body: ListenableBuilder(
        listenable: store,
        builder: (context, _) {
          final children = <Widget>[
            Card(
              color: theme.colorScheme.secondaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(children: [
                  const Icon(Icons.lightbulb_outline),
                  const SizedBox(width: 12),
                  Expanded(child: Text(month.note)),
                ]),
              ),
            ),
            const SizedBox(height: 4),
            Text('Toque num tópico para ver as videoaulas ou estudar com o cronômetro.',
                style: theme.textTheme.bodySmall),
          ];
          for (final s in Subject.values) {
            final topics = month.topicsOf(s);
            if (topics.isEmpty) continue;
            children.add(Padding(
              padding: const EdgeInsets.only(top: 16, bottom: 4),
              child: Row(children: [
                Icon(s.icon, color: s.color),
                const SizedBox(width: 8),
                Text(s.label, style: theme.textTheme.titleMedium?.copyWith(color: s.color)),
              ]),
            ));
            for (final t in topics) {
              final done = store.isDone(t.id);
              children.add(Card(
                child: ListTile(
                  key: Key('topic-${t.id}'),
                  leading: Checkbox(
                    key: Key('check-${t.id}'),
                    value: done,
                    onChanged: (_) => store.toggleTopic(t.id),
                  ),
                  title: Text(
                    t.title,
                    style: done
                        ? const TextStyle(decoration: TextDecoration.lineThrough)
                        : null,
                  ),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    if (videosFor(t).isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(right: 4),
                        child: Icon(Icons.ondemand_video, size: 20, color: s.color),
                      ),
                    const Icon(Icons.chevron_right),
                  ]),
                  onTap: () => showTopicSheet(
                    context,
                    topic: t,
                    onStudy: () {
                      Navigator.of(context).pop();
                      onStudy(t);
                    },
                  ),
                ),
              ));
            }
          }
          return ListView(padding: const EdgeInsets.all(16), children: children);
        },
      ),
    );
  }
}
