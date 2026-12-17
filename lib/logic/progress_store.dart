import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/schedule.dart';
import '../data/subjects.dart';

/// Onde o progresso é guardado. Separado para poder testar sem disco.
abstract class ProgressBackend {
  Future<String?> read();
  Future<void> write(String data);
}

/// Guarda só na memória (testes, ou quando o armazenamento falha).
class MemoryBackend implements ProgressBackend {
  MemoryBackend([this.data]);
  String? data;

  @override
  Future<String?> read() async => data;

  @override
  Future<void> write(String data) async => this.data = data;
}

/// Guarda no aparelho com shared_preferences.
class SharedPrefsBackend implements ProgressBackend {
  static const key = 'progresso_v1';

  @override
  Future<String?> read() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  @override
  Future<void> write(String data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, data);
  }
}

String dayKey(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Progresso do aluno: tópicos feitos, tempo estudado e exercícios.
class ProgressStore extends ChangeNotifier {
  ProgressStore({ProgressBackend? backend}) : _backend = backend ?? MemoryBackend();

  ProgressBackend _backend;
  final Set<String> _doneTopics = {};
  final Map<Subject, int> _secondsBySubject = {};
  final Map<String, int> _secondsByDay = {};
  final Map<String, bool> _exerciseResults = {};
  int _sessions = 0;

  /// Carrega do armazenamento. Se falhar, segue em memória.
  static Future<ProgressStore> load(ProgressBackend backend) async {
    final store = ProgressStore(backend: backend);
    try {
      final raw = await backend.read();
      if (raw != null && raw.isNotEmpty) store._fromJson(jsonDecode(raw));
    } catch (_) {
      store._backend = MemoryBackend();
    }
    return store;
  }

  // ---------- Tópicos ----------

  bool isDone(String topicId) => _doneTopics.contains(topicId);
  int get doneCount => _doneTopics.length;

  void toggleTopic(String topicId) {
    if (!_doneTopics.remove(topicId)) _doneTopics.add(topicId);
    _changed();
  }

  /// Fração (0 a 1) dos tópicos do mês marcados como feitos.
  double monthProgress(MonthPlan month) {
    if (month.topics.isEmpty) return 0;
    final done = month.topics.where((t) => isDone(t.id)).length;
    return done / month.topics.length;
  }

  double overallProgress(List<MonthPlan> months) {
    final all = months.expand((m) => m.topics).toList();
    if (all.isEmpty) return 0;
    return all.where((t) => isDone(t.id)).length / all.length;
  }

  // ---------- Tempo ----------

  int get sessions => _sessions;

  /// Soma uma sessão de estudo. Sessões de menos de 1 s são ignoradas.
  bool addSession(Subject subject, Duration duration, DateTime at) {
    final secs = duration.inSeconds;
    if (secs < 1) return false;
    _secondsBySubject[subject] = (_secondsBySubject[subject] ?? 0) + secs;
    final k = dayKey(at);
    _secondsByDay[k] = (_secondsByDay[k] ?? 0) + secs;
    _sessions++;
    _changed();
    return true;
  }

  Duration timeFor(Subject s) => Duration(seconds: _secondsBySubject[s] ?? 0);
  Duration timeOn(DateTime day) => Duration(seconds: _secondsByDay[dayKey(day)] ?? 0);
  Duration get totalTime =>
      Duration(seconds: _secondsBySubject.values.fold(0, (a, b) => a + b));

  // ---------- Exercícios ----------

  bool? resultOf(String exerciseId) => _exerciseResults[exerciseId];

  void recordExercise(String exerciseId, bool correct) {
    _exerciseResults[exerciseId] = correct;
    _changed();
  }

  int get answered => _exerciseResults.length;
  int get correct => _exerciseResults.values.where((v) => v).length;

  // ---------- Geral ----------

  void resetAll() {
    _doneTopics.clear();
    _secondsBySubject.clear();
    _secondsByDay.clear();
    _exerciseResults.clear();
    _sessions = 0;
    _changed();
  }

  Map<String, dynamic> toJson() => {
        'done': _doneTopics.toList()..sort(),
        'bySubject': {for (final e in _secondsBySubject.entries) e.key.name: e.value},
        'byDay': _secondsByDay,
        'exercises': _exerciseResults,
        'sessions': _sessions,
      };

  void _fromJson(dynamic json) {
    if (json is! Map) return;
    final done = json['done'];
    if (done is List) _doneTopics.addAll(done.whereType<String>());
    final bySubject = json['bySubject'];
    if (bySubject is Map) {
      bySubject.forEach((k, v) {
        final s = Subject.byName('$k');
        if (s != null && v is int) _secondsBySubject[s] = v;
      });
    }
    final byDay = json['byDay'];
    if (byDay is Map) {
      byDay.forEach((k, v) {
        if (v is int) _secondsByDay['$k'] = v;
      });
    }
    final ex = json['exercises'];
    if (ex is Map) {
      ex.forEach((k, v) {
        if (v is bool) _exerciseResults['$k'] = v;
      });
    }
    final s = json['sessions'];
    if (s is int) _sessions = s;
  }

  void _changed() {
    notifyListeners();
    _save();
  }

  Future<void> _save() async {
    try {
      await _backend.write(jsonEncode(toJson()));
    } catch (_) {
      _backend = MemoryBackend();
    }
  }
}
