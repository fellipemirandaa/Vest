import 'package:flutter_test/flutter_test.dart';
import 'package:rumo_medicina/data/exercises.dart';
import 'package:rumo_medicina/data/material.dart';
import 'package:rumo_medicina/data/schedule.dart';
import 'package:rumo_medicina/data/subjects.dart';
import 'package:rumo_medicina/screens/exercises_screen.dart';

void main() {
  group('cronograma', () {
    test('tem os 12 meses em ordem', () {
      expect(schedule2027.map((m) => m.month), List.generate(12, (i) => i + 1));
    });

    test('cada mês tem tópicos e as fases seguem em ordem', () {
      var lastPhase = 0;
      for (final m in schedule2027) {
        expect(m.topics, isNotEmpty, reason: m.name);
        expect(m.phase.index, greaterThanOrEqualTo(lastPhase), reason: m.name);
        lastPhase = m.phase.index;
      }
      expect(schedule2027.first.phase, Phase.base);
      expect(schedule2027.last.phase, Phase.segundaFase);
    });

    test('ids dos tópicos são únicos', () {
      final ids = schedule2027.expand((m) => m.topics).map((t) => t.id).toList();
      expect(ids.toSet().length, ids.length);
    });

    test('Biologia, Química e Física aparecem em todos os meses', () {
      for (final m in schedule2027) {
        for (final s in [Subject.biologia, Subject.quimica, Subject.fisica]) {
          expect(m.topicsOf(s), isNotEmpty, reason: '${m.name} sem ${s.label}');
        }
      }
    });
  });

  group('exercícios', () {
    test('ids únicos e textos preenchidos', () {
      final ids = exercises.map((e) => e.id).toList();
      expect(ids.toSet().length, ids.length);
      for (final e in exercises) {
        expect(e.question.trim(), isNotEmpty, reason: e.id);
        expect(e.answer.trim(), isNotEmpty, reason: e.id);
      }
    });

    test('toda matéria tem os três níveis', () {
      for (final s in Subject.values) {
        for (final l in Level.values) {
          expect(filterExercises(exercises, subject: s, level: l), isNotEmpty,
              reason: '${s.label} ${l.label}');
        }
      }
    });

    test('filtro sem critérios devolve tudo', () {
      expect(filterExercises(exercises).length, exercises.length);
    });
  });

  group('material', () {
    test('tem os 9 livros obrigatórios', () {
      final livros = materialSections.firstWhere((s) => s.title.startsWith('Livros'));
      expect(livros.items.length, 9);
    });

    test('conteúdo de todos os níveis para todas as matérias', () {
      for (final s in Subject.values) {
        for (final l in Level.values) {
          expect(contentByLevel[s]?[l], isNotNull, reason: '${s.label} ${l.label}');
        }
      }
    });
  });
}
