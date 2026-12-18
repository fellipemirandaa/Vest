import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rumo_medicina/data/schedule.dart';
import 'package:rumo_medicina/data/videos.dart';
import 'package:rumo_medicina/screens/topic_sheet.dart';

/// Tópicos de revisão, simulado ou prática que não precisam de aula.
bool isPractice(Topic t) {
  final x = t.title.toLowerCase();
  return x.contains('revisão') || x.contains('simulado') || x.contains('2ª fase antiga');
}

void main() {
  final allTopics = schedule2027.expand((m) => m.topics).toList();
  final topicIds = allTopics.map((t) => t.id).toSet();
  final topicTitles = allTopics.map((t) => t.title).toSet();

  group('dados dos vídeos', () {
    test('todo tópico de conteúdo tem pelo menos uma videoaula', () {
      final missing = allTopics
          .where((t) => !isPractice(t) && videosFor(t).isEmpty)
          .map((t) => '${t.id} ${t.title}')
          .toList();
      expect(missing, isEmpty);
    });

    test('ids do YouTube têm 11 caracteres válidos', () {
      final valid = RegExp(r'^[A-Za-z0-9_-]{11}$');
      for (final list in [...videosByTopicId.values, ...videosByTopicTitle.values]) {
        for (final v in list) {
          expect(valid.hasMatch(v.youtubeId), isTrue, reason: v.youtubeId);
          expect(v.channel.trim(), isNotEmpty, reason: v.youtubeId);
        }
      }
    });

    test('as chaves apontam para tópicos que existem', () {
      for (final k in videosByTopicId.keys) {
        expect(topicIds, contains(k));
      }
      for (final k in videosByTopicTitle.keys) {
        expect(topicTitles, contains(k));
      }
    });

    test('nenhum vídeo repetido dentro do mesmo tópico', () {
      for (final list in videosByTopicId.values) {
        final ids = list.map((v) => v.youtubeId).toList();
        expect(ids.toSet().length, ids.length);
      }
    });

    test('links de vídeo, miniatura e busca', () {
      const v = VideoLesson('abcdefghijk', 'Canal');
      expect(v.watchUrl, 'https://www.youtube.com/watch?v=abcdefghijk');
      expect(v.thumbnailUrl, 'https://i.ytimg.com/vi/abcdefghijk/mqdefault.jpg');
      final uri = youtubeSearchUri('Leis de Newton');
      expect(uri.host, 'www.youtube.com');
      expect(uri.path, '/results');
      expect(uri.queryParameters['search_query'], 'aula Leis de Newton vestibular');
    });

    test('tópico repetido usa os vídeos pelo título', () {
      final redacao = allTopics.firstWhere((t) => t.title == 'Redação da semana');
      expect(videosFor(redacao), isNotEmpty);
    });
  });

  group('folha do tópico', () {
    final topic = schedule2027[1].topics.firstWhere((t) => t.title == 'Leis de Newton');

    Future<List<Uri>> pumpSheet(WidgetTester tester, {bool ok = true}) async {
      final opened = <Uri>[];
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.6;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: TopicSheet(
            topic: topic,
            onStudy: () {},
            openLink: (u) async {
              opened.add(u);
              return ok;
            },
          ),
        ),
      ));
      await tester.pump();
      return opened;
    }

    testWidgets('mostra as videoaulas do tópico e abre o vídeo', (tester) async {
      final opened = await pumpSheet(tester);
      final videos = videosFor(topic);
      expect(videos, isNotEmpty);
      for (final v in videos) {
        expect(find.byKey(Key('video-${v.youtubeId}')), findsOneWidget);
      }
      await tester.tap(find.byKey(Key('video-${videos.first.youtubeId}')));
      await tester.pump();
      expect(opened.single.toString(), videos.first.watchUrl);
    });

    testWidgets('busca no YouTube com o nome do tópico', (tester) async {
      final opened = await pumpSheet(tester);
      await tester.ensureVisible(find.byKey(const Key('sheet-search')));
      await tester.tap(find.byKey(const Key('sheet-search')));
      await tester.pump();
      expect(opened.single.queryParameters['search_query'], contains('Leis de Newton'));
    });

    testWidgets('avisa quando não consegue abrir o link', (tester) async {
      await pumpSheet(tester, ok: false);
      await tester.ensureVisible(find.byKey(const Key('sheet-search')));
      await tester.tap(find.byKey(const Key('sheet-search')));
      await tester.pump();
      expect(find.text('Não foi possível abrir o YouTube.'), findsOneWidget);
      await tester.pump(const Duration(seconds: 5));
    });
  });
}
