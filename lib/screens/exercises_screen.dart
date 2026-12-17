import 'package:material_ui/material_ui.dart';

import '../data/exercises.dart';
import '../data/subjects.dart';
import '../logic/progress_store.dart';

/// Filtra exercícios por matéria e nível (null = todos).
List<Exercise> filterExercises(List<Exercise> all, {Subject? subject, Level? level}) =>
    all
        .where((e) => (subject == null || e.subject == subject) &&
            (level == null || e.level == level))
        .toList(growable: false);

class ExercisesScreen extends StatefulWidget {
  const ExercisesScreen({super.key, required this.store, this.items = exercises});

  final ProgressStore store;
  final List<Exercise> items;

  @override
  State<ExercisesScreen> createState() => _ExercisesScreenState();
}

class _ExercisesScreenState extends State<ExercisesScreen> {
  Subject? _subject;
  Level? _level;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final list = filterExercises(widget.items, subject: _subject, level: _level);
    return ListenableBuilder(
      listenable: widget.store,
      builder: (context, _) {
        final st = widget.store;
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Exercícios', style: theme.textTheme.headlineSmall),
            const SizedBox(height: 4),
            Text(
              'Acertos: ${st.correct} de ${st.answered} respondidos · ${widget.items.length} no total',
              key: const Key('exercise-score'),
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    key: const Key('filter-all'),
                    label: const Text('Todas'),
                    selected: _subject == null,
                    onSelected: (_) => setState(() => _subject = null),
                  ),
                ),
                for (final s in Subject.values)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      key: Key('filter-${s.name}'),
                      label: Text(s.label),
                      selected: _subject == s,
                      onSelected: (_) => setState(() => _subject = s),
                    ),
                  ),
              ]),
            ),
            const SizedBox(height: 8),
            Wrap(spacing: 8, children: [
              ChoiceChip(
                key: const Key('level-all'),
                label: const Text('Todos os níveis'),
                selected: _level == null,
                onSelected: (_) => setState(() => _level = null),
              ),
              for (final l in Level.values)
                ChoiceChip(
                  key: Key('level-${l.name}'),
                  label: Text(l.label),
                  selected: _level == l,
                  onSelected: (_) => setState(() => _level = l),
                ),
            ]),
            const SizedBox(height: 12),
            if (list.isEmpty)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Text('Nenhum exercício com esses filtros.', textAlign: TextAlign.center),
              ),
            for (final e in list) ExerciseCard(key: Key('ex-${e.id}'), exercise: e, store: st),
          ],
        );
      },
    );
  }
}

class ExerciseCard extends StatefulWidget {
  const ExerciseCard({super.key, required this.exercise, required this.store});

  final Exercise exercise;
  final ProgressStore store;

  @override
  State<ExerciseCard> createState() => _ExerciseCardState();
}

class _ExerciseCardState extends State<ExerciseCard> {
  bool _revealed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final e = widget.exercise;
    final result = widget.store.resultOf(e.id);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(spacing: 8, runSpacing: 4, crossAxisAlignment: WrapCrossAlignment.center, children: [
              Chip(
                avatar: Icon(e.subject.icon, size: 16, color: e.subject.color),
                label: Text(e.subject.label),
                visualDensity: VisualDensity.compact,
              ),
              Chip(label: Text(e.level.label), visualDensity: VisualDensity.compact),
              if (e.discursive)
                const Chip(label: Text('Discursiva'), visualDensity: VisualDensity.compact),
              if (result != null)
                Icon(result ? Icons.check_circle : Icons.cancel,
                    color: result ? Colors.green : Colors.red),
            ]),
            const SizedBox(height: 8),
            Text(e.question, style: theme.textTheme.bodyLarge),
            const SizedBox(height: 12),
            if (!_revealed)
              OutlinedButton.icon(
                key: Key('reveal-${e.id}'),
                onPressed: () => setState(() => _revealed = true),
                icon: const Icon(Icons.visibility),
                label: const Text('Ver resposta'),
              )
            else ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(e.answer, key: Key('answer-${e.id}')),
              ),
              const SizedBox(height: 8),
              Wrap(spacing: 8, children: [
                FilledButton.icon(
                  key: Key('right-${e.id}'),
                  onPressed: () => widget.store.recordExercise(e.id, true),
                  icon: const Icon(Icons.check),
                  label: const Text('Acertei'),
                ),
                OutlinedButton.icon(
                  key: Key('wrong-${e.id}'),
                  onPressed: () => widget.store.recordExercise(e.id, false),
                  icon: const Icon(Icons.close),
                  label: const Text('Errei'),
                ),
              ]),
            ],
          ],
        ),
      ),
    );
  }
}
