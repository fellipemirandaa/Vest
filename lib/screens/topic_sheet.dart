import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/schedule.dart';
import '../data/videos.dart';

/// Abre um link fora do app (YouTube ou navegador). Injetável para testes.
typedef LinkOpener = Future<bool> Function(Uri uri);

Future<bool> openExternal(Uri uri) async {
  try {
    return await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {
    return false;
  }
}

/// Folha com as opções de um tópico: videoaulas, busca e cronômetro.
class TopicSheet extends StatelessWidget {
  const TopicSheet({
    super.key,
    required this.topic,
    required this.onStudy,
    this.openLink = openExternal,
  });

  final Topic topic;
  final VoidCallback onStudy;
  final LinkOpener openLink;

  Future<void> _open(BuildContext context, Uri uri) async {
    final ok = await openLink(uri);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não foi possível abrir o YouTube.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = topic.subject;
    final videos = videosFor(topic);
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.85),
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          children: [
            Row(children: [
              Icon(s.icon, color: s.color),
              const SizedBox(width: 8),
              Text(s.label, style: theme.textTheme.labelLarge?.copyWith(color: s.color)),
            ]),
            const SizedBox(height: 6),
            Text(topic.title, key: const Key('sheet-title'), style: theme.textTheme.titleLarge),
            const SizedBox(height: 16),
            FilledButton.icon(
              key: const Key('sheet-study'),
              onPressed: () {
                Navigator.of(context).pop();
                onStudy();
              },
              icon: const Icon(Icons.timer),
              label: const Text('Estudar com o cronômetro'),
            ),
            const SizedBox(height: 20),
            Text('Videoaulas', style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              videos.isEmpty
                  ? 'Este tópico é de revisão ou prática. Use a busca abaixo se quiser uma aula.'
                  : 'Aulas gratuitas no YouTube, de professores de cursinho. Abrem no app do YouTube.',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 8),
            for (var i = 0; i < videos.length; i++)
              Card(
                key: Key('video-${videos[i].youtubeId}'),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => _open(context, Uri.parse(videos[i].watchUrl)),
                  child: Row(children: [
                    SizedBox(
                      width: 120,
                      height: 68,
                      child: Image.network(
                        videos[i].thumbnailUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(
                          color: s.color.withValues(alpha: 0.15),
                          child: Icon(Icons.play_circle_fill, color: s.color, size: 36),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Aula ${i + 1}', style: theme.textTheme.titleSmall),
                            Text(videos[i].channel,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodySmall),
                          ],
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(right: 12),
                      child: Icon(Icons.open_in_new, size: 18),
                    ),
                  ]),
                ),
              ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              key: const Key('sheet-search'),
              onPressed: () => _open(context, youtubeSearchUri(topic.title)),
              icon: const Icon(Icons.search),
              label: const Text('Buscar mais aulas no YouTube'),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> showTopicSheet(
  BuildContext context, {
  required Topic topic,
  required VoidCallback onStudy,
  LinkOpener openLink = openExternal,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => TopicSheet(topic: topic, onStudy: onStudy, openLink: openLink),
  );
}
