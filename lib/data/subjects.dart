import 'package:material_ui/material_ui.dart';

/// Matérias do plano de estudos.
enum Subject {
  biologia('Biologia', Color(0xFF2E7D32), Icons.biotech),
  quimica('Química', Color(0xFF6A1B9A), Icons.science),
  fisica('Física', Color(0xFF1565C0), Icons.bolt),
  matematica('Matemática', Color(0xFFE65100), Icons.calculate),
  humanas('Humanas', Color(0xFF795548), Icons.public),
  linguagens('Linguagens', Color(0xFFC62828), Icons.menu_book);

  const Subject(this.label, this.color, this.icon);

  final String label;
  final Color color;
  final IconData icon;

  static Subject? byName(String name) {
    for (final s in Subject.values) {
      if (s.name == name) return s;
    }
    return null;
  }
}

/// Nível de dificuldade.
enum Level {
  basico('Básico'),
  intermediario('Intermediário'),
  avancado('Avançado');

  const Level(this.label);
  final String label;
}

/// Fases do ano de estudo.
enum Phase {
  base('Base', 'Jan–Abr: fundamentos de todas as matérias'),
  aprofundamento('Aprofundamento', 'Mai–Set: conteúdo avançado e questões FUVEST'),
  treino('Treino de prova', 'Out–Nov: revisão e simulados semanais'),
  segundaFase('2ª fase', 'Nov–Dez: discursivas e redação');

  const Phase(this.label, this.description);
  final String label;
  final String description;
}
