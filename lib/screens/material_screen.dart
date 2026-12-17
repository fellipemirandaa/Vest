import 'package:material_ui/material_ui.dart';

import '../data/material.dart';
import '../data/subjects.dart';

class MaterialScreen extends StatelessWidget {
  const MaterialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Material de estudo', style: theme.textTheme.headlineSmall),
        const SizedBox(height: 12),
        for (final sec in materialSections)
          Card(
            child: ExpansionTile(
              key: Key('section-${sec.title}'),
              title: Text(sec.title),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(sec.intro, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 8),
                for (final item in sec.items)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Text('•  '),
                      Expanded(child: Text(item)),
                    ]),
                  ),
              ],
            ),
          ),
        const SizedBox(height: 8),
        Text('Conteúdos por matéria', style: theme.textTheme.titleLarge),
        const SizedBox(height: 4),
        Text('Passe ao próximo nível quando acertar 70% dos exercícios.',
            style: theme.textTheme.bodySmall),
        const SizedBox(height: 8),
        for (final s in Subject.values)
          Card(
            child: ExpansionTile(
              key: Key('content-${s.name}'),
              leading: Icon(s.icon, color: s.color),
              title: Text(s.label),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final level in Level.values) ...[
                  const SizedBox(height: 6),
                  Text(level.label,
                      style: theme.textTheme.labelLarge?.copyWith(color: s.color)),
                  Text(contentByLevel[s]?[level] ?? ''),
                ],
              ],
            ),
          ),
      ],
    );
  }
}
