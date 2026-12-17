import 'subjects.dart';

/// Um tópico de estudo de um mês.
class Topic {
  const Topic({required this.id, required this.subject, required this.title});

  final String id;
  final Subject subject;
  final String title;
}

/// O plano de um mês do ano.
class MonthPlan {
  MonthPlan({
    required this.month,
    required this.name,
    required this.phase,
    required this.note,
    required Map<Subject, List<String>> bySubject,
  }) : topics = _buildTopics(month, bySubject);

  final int month;
  final String name;
  final Phase phase;
  final String note;
  final List<Topic> topics;

  List<Topic> topicsOf(Subject s) =>
      topics.where((t) => t.subject == s).toList(growable: false);

  static List<Topic> _buildTopics(int month, Map<Subject, List<String>> m) {
    final out = <Topic>[];
    for (final s in Subject.values) {
      final items = m[s] ?? const [];
      for (var i = 0; i < items.length; i++) {
        out.add(Topic(id: 'm$month-${s.name}-$i', subject: s, title: items[i]));
      }
    }
    return out;
  }
}

const _lingRotina = [
  'Português e literatura (3 h na semana)',
  'Redação da semana',
  'Inglês e Filosofia/Sociologia (1 h cada)',
];

final List<MonthPlan> schedule2027 = [
  MonthPlan(
    month: 1,
    name: 'Janeiro',
    phase: Phase.base,
    note: 'Comece o caderno de erros e leia o 1º livro obrigatório.',
    bySubject: {
      Subject.biologia: [
        'Bioquímica: água, sais, carboidratos e lipídios',
        'Proteínas e enzimas',
        'Membrana celular e transportes',
      ],
      Subject.quimica: [
        'Matéria e separação de misturas',
        'Modelos atômicos',
        'Tabela periódica',
      ],
      Subject.fisica: ['Cinemática: MU e MUV', 'Gráficos do movimento'],
      Subject.matematica: [
        'Porcentagem, razão e proporção',
        'Função do 1º grau',
        'Função do 2º grau',
      ],
      Subject.humanas: [
        'História: Antiguidade e Idade Média',
        'Geografia: cartografia e fusos',
      ],
      Subject.linguagens: ['Gramática: classes de palavras', ..._lingRotina],
    },
  ),
  MonthPlan(
    month: 2,
    name: 'Fevereiro',
    phase: Phase.base,
    note: 'Faça a 1ª prova antiga da FUVEST, cronometrada.',
    bySubject: {
      Subject.biologia: ['Citologia: organelas e núcleo', 'Mitose e meiose'],
      Subject.quimica: [
        'Ligações químicas',
        'Geometria molecular e polaridade',
        'Forças intermoleculares',
      ],
      Subject.fisica: ['Leis de Newton', 'Atrito e plano inclinado'],
      Subject.matematica: ['Função exponencial', 'Logaritmo'],
      Subject.humanas: ['História: Brasil Colônia', 'Geografia: geologia e relevo'],
      Subject.linguagens: ['Concordância verbal e nominal', ..._lingRotina],
    },
  ),
  MonthPlan(
    month: 3,
    name: 'Março',
    phase: Phase.base,
    note: 'Revise janeiro (revisão de 30 dias).',
    bySubject: {
      Subject.biologia: ['Respiração celular e fermentação', 'Fotossíntese'],
      Subject.quimica: ['Funções inorgânicas', 'Reações químicas'],
      Subject.fisica: [
        'Trabalho, energia e potência',
        'Impulso e quantidade de movimento',
      ],
      Subject.matematica: ['PA e PG', 'Trigonometria'],
      Subject.humanas: [
        'História: Renascimento, Reformas e Absolutismo',
        'Geografia: clima e vegetação',
      ],
      Subject.linguagens: ['Interpretação de texto', ..._lingRotina],
    },
  ),
  MonthPlan(
    month: 4,
    name: 'Abril',
    phase: Phase.base,
    note: 'Fim da fase Base: refaça os exercícios básicos que errou.',
    bySubject: {
      Subject.biologia: [
        '1ª e 2ª leis de Mendel',
        'Heredogramas',
        'Grupos sanguíneos (ABO e Rh)',
      ],
      Subject.quimica: ['Mol e massa molar', 'Cálculo estequiométrico'],
      Subject.fisica: ['Gravitação', 'Estática', 'Hidrostática'],
      Subject.matematica: ['Matrizes e determinantes', 'Sistemas lineares'],
      Subject.humanas: [
        'História: Iluminismo e revoluções',
        'Geografia: hidrografia e solos',
      ],
      Subject.linguagens: ['Sintaxe: orações coordenadas', ..._lingRotina],
    },
  ),
  MonthPlan(
    month: 5,
    name: 'Maio',
    phase: Phase.aprofundamento,
    note: 'Comece listas só com questões da FUVEST.',
    bySubject: {
      Subject.biologia: [
        'Herança ligada ao sexo',
        'DNA, RNA e síntese de proteínas',
        'Biotecnologia',
      ],
      Subject.quimica: ['Soluções e diluição', 'Propriedades coligativas'],
      Subject.fisica: ['Calorimetria', 'Estudo dos gases', 'Termodinâmica'],
      Subject.matematica: ['Análise combinatória', 'Probabilidade'],
      Subject.humanas: [
        'História: Brasil Império',
        'Geografia: população e urbanização',
      ],
      Subject.linguagens: ['Sintaxe: orações subordinadas', ..._lingRotina],
    },
  ),
  MonthPlan(
    month: 6,
    name: 'Junho',
    phase: Phase.aprofundamento,
    note: 'Faça uma prova antiga completa no fim do mês.',
    bySubject: {
      Subject.biologia: [
        'Sistema digestório',
        'Sistema respiratório',
        'Sistema circulatório',
      ],
      Subject.quimica: ['Termoquímica', 'Cinética química'],
      Subject.fisica: ['Espelhos', 'Lentes e instrumentos ópticos'],
      Subject.matematica: ['Geometria plana: áreas', 'Semelhança e triângulos'],
      Subject.humanas: [
        'História: século XIX, imperialismo e 1ª Guerra',
        'Geografia: indústria e energia',
      ],
      Subject.linguagens: ['Figuras de linguagem', ..._lingRotina],
    },
  ),
  MonthPlan(
    month: 7,
    name: 'Julho',
    phase: Phase.aprofundamento,
    note: 'Revisão geral de jan–jun e 1º simulado completo.',
    bySubject: {
      Subject.biologia: ['Revisão de jan–jun', 'Simulado completo'],
      Subject.quimica: ['Equilíbrio químico', 'pH, pOH e hidrólise'],
      Subject.fisica: ['Ondulatória', 'Acústica'],
      Subject.matematica: ['Geometria espacial: prismas e pirâmides', 'Cilindro, cone e esfera'],
      Subject.humanas: [
        'História: República Velha e Revolução Russa',
        'Geografia: agropecuária',
      ],
      Subject.linguagens: ['Escolas literárias', ..._lingRotina],
    },
  ),
  MonthPlan(
    month: 8,
    name: 'Agosto',
    phase: Phase.aprofundamento,
    note: 'Simulado a cada 2 semanas. Fique de olho no edital.',
    bySubject: {
      Subject.biologia: [
        'Sistemas excretor e nervoso',
        'Sistema endócrino',
        'Sistema imunológico e reprodução',
      ],
      Subject.quimica: ['Pilhas e eletrólise', 'Radioatividade'],
      Subject.fisica: ['Eletrostática', 'Circuitos elétricos'],
      Subject.matematica: ['Geometria analítica: reta', 'Circunferência'],
      Subject.humanas: [
        'História: Era Vargas e 2ª Guerra',
        'Geografia: globalização e geopolítica',
      ],
      Subject.linguagens: ['Análise dos livros obrigatórios', ..._lingRotina],
    },
  ),
  MonthPlan(
    month: 9,
    name: 'Setembro',
    phase: Phase.aprofundamento,
    note: 'Termine a leitura dos 9 livros obrigatórios.',
    bySubject: {
      Subject.biologia: [
        'Evolução',
        'Ecologia',
        'Seres vivos: vírus, bactérias, fungos, plantas e animais',
        'Embriologia e histologia',
      ],
      Subject.quimica: [
        'Orgânica: funções e nomenclatura',
        'Isomeria',
        'Reações orgânicas e polímeros',
      ],
      Subject.fisica: ['Magnetismo', 'Indução eletromagnética'],
      Subject.matematica: ['Estatística', 'Polinômios e números complexos'],
      Subject.humanas: [
        'História: Guerra Fria, Ditadura e redemocratização',
        'Geografia: meio ambiente e atualidades',
      ],
      Subject.linguagens: ['Comparação entre obras', ..._lingRotina],
    },
  ),
  MonthPlan(
    month: 10,
    name: 'Outubro',
    phase: Phase.treino,
    note: 'Um simulado por semana, no mesmo horário da prova.',
    bySubject: {
      Subject.biologia: ['Revisão pelo caderno de erros'],
      Subject.quimica: ['Revisão pelo caderno de erros'],
      Subject.fisica: ['Revisão pelo caderno de erros'],
      Subject.matematica: ['Revisão pelo caderno de erros'],
      Subject.humanas: ['Revisão de História e Geografia'],
      Subject.linguagens: ['Revisão dos livros', 'Simulados semanais', 'Redação da semana'],
    },
  ),
  MonthPlan(
    month: 11,
    name: 'Novembro',
    phase: Phase.treino,
    note: '1ª fase em meados de novembro (data a confirmar).',
    bySubject: {
      Subject.biologia: ['Discursivas de Biologia'],
      Subject.quimica: ['Discursivas de Química'],
      Subject.fisica: ['Discursivas de Física'],
      Subject.linguagens: ['Simulado semanal até a 1ª fase', 'Redação da semana'],
    },
  ),
  MonthPlan(
    month: 12,
    name: 'Dezembro',
    phase: Phase.segundaFase,
    note: '2ª fase: 2 discursivas por dia até a prova.',
    bySubject: {
      Subject.biologia: ['2ª fase antiga: Biologia'],
      Subject.quimica: ['2ª fase antiga: Química'],
      Subject.fisica: ['2ª fase antiga: Física'],
      Subject.linguagens: [
        '2ª fase antiga: Português',
        '2 redações por semana',
      ],
    },
  ),
];
