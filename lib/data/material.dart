import 'subjects.dart';

/// Uma seção de material de estudo (texto com itens).
class MaterialSection {
  const MaterialSection({required this.title, required this.intro, required this.items});

  final String title;
  final String intro;
  final List<String> items;
}

const List<MaterialSection> materialSections = [
  MaterialSection(
    title: 'Como é a prova (FUVEST 2028)',
    intro: 'Para entrar em Medicina na USP em 2028, você faz a FUVEST 2028, aplicada no fim de 2027.',
    items: [
      '1ª fase (meados de novembro, data a confirmar): 80 questões de múltipla escolha de todas as matérias.',
      'Meta na 1ª fase: 72 acertos ou mais. Medicina tem a maior nota de corte (80 de 90 no formato antigo).',
      '2ª fase, dia 1: 8 questões discursivas de Linguagens + redação.',
      '2ª fase, dia 2: Prova Tipo 2, com 10 questões discursivas de Biologia, Química e Física.',
      'Outras portas: ENEM (SiSU) e Provão Paulista (escola pública de SP).',
      'Confira o edital oficial em fuvest.br quando sair (por volta de agosto de 2027).',
    ],
  ),
  MaterialSection(
    title: 'Método de estudo',
    intro: 'Use o mesmo ciclo para cada assunto novo.',
    items: [
      'Teoria curta (aula ou livro): no máximo 40% do tempo.',
      'Exercícios do básico ao avançado: pelo menos 60% do tempo.',
      'Caderno de erros: anote cada questão errada, o motivo e a forma certa.',
      'Revisão espaçada: revise 1 dia, 7 dias e 30 dias depois.',
      'Só passe de nível quando acertar 70% ou mais.',
      'Durma de 7 a 8 horas: a memória se consolida no sono.',
    ],
  ),
  MaterialSection(
    title: 'Semana modelo (cerca de 6 h por dia)',
    intro: 'Três blocos de 2 horas por dia. Biologia, Química e Física recebem mais horas porque caem nas duas fases.',
    items: [
      'Segunda: Biologia · Matemática · Português + livro',
      'Terça: Química · Física · História',
      'Quarta: Biologia · Matemática · Geografia',
      'Quinta: Física · Química · Inglês + Filosofia/Sociologia',
      'Sexta: Biologia · Química ou Física (a mais fraca) · Revisão da semana',
      'Sábado: Redação · Lista de questões FUVEST · Livre',
      'Domingo: descanso (leitura opcional)',
    ],
  ),
  MaterialSection(
    title: 'Simulados',
    intro: 'Os simulados mostram onde você está. Anote a nota de cada um.',
    items: [
      'Jan–jun: 1 prova antiga da FUVEST por mês, cronometrada.',
      'Jul–set: 1 simulado a cada 2 semanas.',
      'Out–nov: 1 por semana, no mesmo horário da prova.',
      'Depois da 1ª fase: 2 discursivas por dia (2ª fases dos últimos 10 anos).',
      'Corrija no mesmo dia e classifique cada erro: conteúdo, interpretação ou conta.',
    ],
  ),
  MaterialSection(
    title: 'Livros obrigatórios (FUVEST 2028)',
    intro: 'Leia um a cada 5 semanas. Anote enredo, personagens, contexto e temas. Confirme a lista no edital.',
    items: [
      'Conselhos à minha filha (1842), Nísia Floresta',
      'Nebulosas (1872), Narcisa Amália',
      'Memórias de Martha (1899), Julia Lopes de Almeida',
      'João Miguel (1932), Rachel de Queiroz',
      'A paixão segundo G. H. (1964), Clarice Lispector',
      'Geografia (1967), Sophia de Mello Breyner Andresen',
      'Balada de amor ao vento (1990), Paulina Chiziane',
      'Canção para ninar menino grande (2018), Conceição Evaristo',
      'A visão das plantas (2019), Djaimilia Pereira de Almeida',
    ],
  ),
];

/// Conteúdos por matéria e nível.
const Map<Subject, Map<Level, String>> contentByLevel = {
  Subject.biologia: {
    Level.basico: 'Bioquímica, células procariótica e eucariótica, organelas.',
    Level.intermediario: 'Mitose e meiose, metabolismo energético, Mendel, grupos sanguíneos, ecologia.',
    Level.avancado: 'Herança ligada ao sexo, biotecnologia, fisiologia humana integrada, evolução, questões com gráficos e experimentos.',
  },
  Subject.quimica: {
    Level.basico: 'Átomo, tabela periódica, ligações, misturas.',
    Level.intermediario: 'Estequiometria, soluções, funções inorgânicas, termoquímica.',
    Level.avancado: 'Equilíbrio, pH, eletroquímica, orgânica (isomeria e reações), cálculos com várias etapas.',
  },
  Subject.fisica: {
    Level.basico: 'Cinemática, leis de Newton, unidades.',
    Level.intermediario: 'Energia, impulso, calorimetria, gases, óptica, circuitos simples.',
    Level.avancado: 'Termodinâmica, ondulatória, eletromagnetismo, problemas que combinam dois assuntos.',
  },
  Subject.matematica: {
    Level.basico: 'Frações, porcentagem, equações, funções do 1º e 2º grau.',
    Level.intermediario: 'Exponencial, logaritmo, PA e PG, trigonometria, geometria plana.',
    Level.avancado: 'Combinatória, probabilidade, geometria espacial e analítica, polinômios.',
  },
  Subject.humanas: {
    Level.basico: 'História: Antiguidade, Idade Média, Brasil Colônia. Geografia: cartografia, relevo, clima.',
    Level.intermediario: 'História: Idade Moderna, revoluções, Império e República. Geografia: população, urbanização, agropecuária, indústria.',
    Level.avancado: 'História: século XX, Guerra Fria, Ditadura. Geografia: geopolítica, globalização, meio ambiente, mapas e gráficos.',
  },
  Subject.linguagens: {
    Level.basico: 'Classes de palavras, concordância, interpretação. Redação: estrutura do texto. Inglês: vocabulário.',
    Level.intermediario: 'Sintaxe, figuras de linguagem, escolas literárias. Redação: tese e argumentos com repertório.',
    Level.avancado: 'Análise dos 9 livros obrigatórios e comparação entre obras. Redação no estilo FUVEST: dissertação crítica, sem fórmula pronta.',
  },
};
