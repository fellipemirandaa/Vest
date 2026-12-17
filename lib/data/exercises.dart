import 'subjects.dart';

class Exercise {
  const Exercise({
    required this.id,
    required this.subject,
    required this.level,
    required this.question,
    required this.answer,
    this.discursive = false,
  });

  final String id;
  final Subject subject;
  final Level level;
  final String question;
  final String answer;
  final bool discursive;
}

const List<Exercise> exercises = [
  // ---------------- Biologia ----------------
  Exercise(
    id: 'bio-1',
    subject: Subject.biologia,
    level: Level.basico,
    question: 'Qual organela faz a respiração celular aeróbica? E qual faz a fotossíntese?',
    answer: 'Mitocôndria (respiração aeróbica) e cloroplasto (fotossíntese).',
  ),
  Exercise(
    id: 'bio-2',
    subject: Subject.biologia,
    level: Level.basico,
    question: 'Uma célula sem núcleo definido e sem organelas membranosas é de que tipo? Dê um exemplo.',
    answer: 'Procariótica. Exemplo: bactéria.',
  ),
  Exercise(
    id: 'bio-3',
    subject: Subject.biologia,
    level: Level.intermediario,
    question: 'Em ervilhas, semente amarela (A) domina sobre verde (a). No cruzamento Aa × Aa, quais são as proporções genotípica e fenotípica?',
    answer: 'Genotípica 1 AA : 2 Aa : 1 aa. Fenotípica 3 amarelas : 1 verde.',
  ),
  Exercise(
    id: 'bio-4',
    subject: Subject.biologia,
    level: Level.intermediario,
    question: 'Um homem daltônico se casa com uma mulher de visão normal, filha de pai daltônico. Qual a probabilidade de um filho homem desse casal ser daltônico?',
    answer: '1/2. A mulher é portadora (recebeu o X com o gene do pai). Todo filho homem recebe o Y do pai e um dos dois X da mãe.',
  ),
  Exercise(
    id: 'bio-5',
    subject: Subject.biologia,
    level: Level.avancado,
    question: 'Um casal é do tipo sanguíneo A, ambos heterozigotos. Qual a probabilidade de terem duas crianças, ambas do tipo O?',
    answer: '1/16. Cada filho tem 1/4 de chance de ser ii (tipo O); para dois filhos, 1/4 × 1/4.',
  ),
  Exercise(
    id: 'bio-6',
    subject: Subject.biologia,
    level: Level.avancado,
    discursive: true,
    question: 'Uma pessoa produz pouca insulina. Explique por que a glicose no sangue fica alta e cite onde a insulina atua.',
    answer: 'A insulina faz as células (músculos e tecido adiposo) absorverem glicose e faz o fígado e os músculos guardarem glicose como glicogênio. Sem ela, a glicose fica no sangue.',
  ),
  // ---------------- Química ----------------
  Exercise(
    id: 'qui-1',
    subject: Subject.quimica,
    level: Level.basico,
    question: 'Quantos prótons, nêutrons e elétrons tem o átomo de sódio (Z = 11, A = 23)? E o íon Na⁺?',
    answer: 'Átomo: 11 prótons, 12 nêutrons, 11 elétrons. Na⁺: 11 prótons, 12 nêutrons, 10 elétrons.',
  ),
  Exercise(
    id: 'qui-2',
    subject: Subject.quimica,
    level: Level.basico,
    question: 'Classifique a ligação química em NaCl e em H₂O.',
    answer: 'NaCl: iônica (metal + ametal). H₂O: covalente polar.',
  ),
  Exercise(
    id: 'qui-3',
    subject: Subject.quimica,
    level: Level.intermediario,
    question: 'Quantos gramas de CO₂ se formam na combustão completa de 16 g de metano (CH₄)? Massas: C = 12, H = 1, O = 16.',
    answer: '44 g. CH₄ + 2 O₂ → CO₂ + 2 H₂O; 16 g de CH₄ = 1 mol, que gera 1 mol de CO₂ = 44 g.',
  ),
  Exercise(
    id: 'qui-4',
    subject: Subject.quimica,
    level: Level.intermediario,
    question: 'Qual o pH de uma solução de HCl 0,01 mol/L?',
    answer: 'pH = 2. Ácido forte se ioniza todo: [H⁺] = 10⁻² mol/L.',
  ),
  Exercise(
    id: 'qui-5',
    subject: Subject.quimica,
    level: Level.avancado,
    question: 'Na síntese da amônia, N₂ + 3 H₂ ⇌ 2 NH₃ (exotérmica), o que acontece com o rendimento de NH₃ ao aumentar a pressão? E ao aumentar a temperatura?',
    answer: 'Mais pressão: o rendimento sobe, pois o equilíbrio vai para o lado com menos mols de gás (4 → 2). Mais temperatura: o rendimento cai, pois o equilíbrio vai para o sentido endotérmico (inverso).',
  ),
  Exercise(
    id: 'qui-6',
    subject: Subject.quimica,
    level: Level.avancado,
    question: 'Escreva a fórmula estrutural e o nome do álcool de 3 carbonos com a hidroxila no carbono 2. Qual é o seu isômero de posição?',
    answer: 'CH₃–CH(OH)–CH₃, propan-2-ol (isopropanol). Isômero de posição: propan-1-ol, CH₃–CH₂–CH₂OH.',
  ),
  // ---------------- Física ----------------
  Exercise(
    id: 'fis-1',
    subject: Subject.fisica,
    level: Level.basico,
    question: 'Um carro vai de 0 a 108 km/h em 10 s. Qual a aceleração média?',
    answer: '3 m/s². 108 km/h = 30 m/s; 30 ÷ 10 = 3.',
  ),
  Exercise(
    id: 'fis-2',
    subject: Subject.fisica,
    level: Level.basico,
    question: 'Qual a força resultante sobre um bloco de 5 kg com aceleração de 2 m/s²?',
    answer: '10 N. F = m · a = 5 · 2.',
  ),
  Exercise(
    id: 'fis-3',
    subject: Subject.fisica,
    level: Level.intermediario,
    question: 'Um objeto cai do repouso de 20 m de altura, sem resistência do ar (g = 10 m/s²). Com que velocidade chega ao solo e quanto tempo leva?',
    answer: '20 m/s em 2 s. v² = 2gh = 400; t = v/g = 2 s.',
  ),
  Exercise(
    id: 'fis-4',
    subject: Subject.fisica,
    level: Level.intermediario,
    question: 'Resistores de 6 Ω e 3 Ω em paralelo são ligados a 12 V. Qual a resistência equivalente e a corrente total?',
    answer: 'Req = 2 Ω (6 · 3 / (6 + 3)); I = 12 / 2 = 6 A.',
  ),
  Exercise(
    id: 'fis-5',
    subject: Subject.fisica,
    level: Level.avancado,
    question: 'Quanta energia é preciso para levar 500 g de água de 20 °C a 100 °C e depois vaporizar toda ela? Use c = 1 cal/g·°C e L = 540 cal/g.',
    answer: '310.000 cal (310 kcal). Aquecer: 500 · 1 · 80 = 40.000 cal. Vaporizar: 500 · 540 = 270.000 cal.',
  ),
  Exercise(
    id: 'fis-6',
    subject: Subject.fisica,
    level: Level.avancado,
    question: 'Um objeto está a 30 cm de uma lente convergente de distância focal 10 cm. Onde se forma a imagem e quais são suas características?',
    answer: 'A 15 cm da lente: real, invertida e com metade do tamanho. 1/10 = 1/30 + 1/p′ dá p′ = 15 cm; A = −p′/p = −0,5.',
  ),
  // ---------------- Matemática ----------------
  Exercise(
    id: 'mat-1',
    subject: Subject.matematica,
    level: Level.basico,
    question: 'Um produto passou de R\$ 80 para R\$ 92. Qual foi o aumento percentual?',
    answer: '15%. O aumento foi de 12 sobre 80.',
  ),
  Exercise(
    id: 'mat-2',
    subject: Subject.matematica,
    level: Level.basico,
    question: 'Resolva x² − 5x + 6 = 0.',
    answer: 'x = 2 ou x = 3.',
  ),
  Exercise(
    id: 'mat-3',
    subject: Subject.matematica,
    level: Level.intermediario,
    question: 'Calcule log₂ 32 + log₁₀ 1000.',
    answer: '8 (5 + 3).',
  ),
  Exercise(
    id: 'mat-4',
    subject: Subject.matematica,
    level: Level.intermediario,
    question: 'Numa PA com a₁ = 3 e razão 4, calcule a₂₀ e a soma dos 20 primeiros termos.',
    answer: 'a₂₀ = 3 + 19 · 4 = 79. S₂₀ = (3 + 79) · 20 / 2 = 820.',
  ),
  Exercise(
    id: 'mat-5',
    subject: Subject.matematica,
    level: Level.avancado,
    question: 'Lançando dois dados comuns, qual a probabilidade de a soma ser 7?',
    answer: '1/6. São 6 pares favoráveis em 36 possíveis.',
  ),
  Exercise(
    id: 'mat-6',
    subject: Subject.matematica,
    level: Level.avancado,
    question: 'Quantos anagramas tem a palavra MEDICINA?',
    answer: '20.160. São 8 letras com o I repetido 2 vezes: 8! / 2! = 40.320 / 2.',
  ),
  // ---------------- Humanas ----------------
  Exercise(
    id: 'hum-1',
    subject: Subject.humanas,
    level: Level.basico,
    question: 'Qual a diferença entre tempo e clima?',
    answer: 'Tempo é a condição da atmosfera num momento. Clima é o padrão dessas condições ao longo de cerca de 30 anos.',
  ),
  Exercise(
    id: 'hum-2',
    subject: Subject.humanas,
    level: Level.intermediario,
    question: 'Cite duas causas da Independência do Brasil (1822).',
    answer: 'Exemplos: a vinda da família real (1808) e a abertura dos portos; a Revolução do Porto (1820) e a tentativa de recolonização; o interesse das elites em manter a autonomia.',
  ),
  Exercise(
    id: 'hum-3',
    subject: Subject.humanas,
    level: Level.avancado,
    discursive: true,
    question: 'Por que a urbanização brasileira é chamada de acelerada e concentrada? Cite uma consequência social.',
    answer: 'A população passou de majoritariamente rural para urbana em poucas décadas, a partir de 1950, com a industrialização concentrada no Sudeste e a modernização do campo. Consequência: crescimento de favelas e periferias sem infraestrutura.',
  ),
  // ---------------- Linguagens ----------------
  Exercise(
    id: 'lin-1',
    subject: Subject.linguagens,
    level: Level.basico,
    question: 'Qual figura de linguagem aparece em "Aquela casa tinha olhos tristes"?',
    answer: 'Personificação (prosopopeia): uma característica humana dada a um objeto.',
  ),
  Exercise(
    id: 'lin-2',
    subject: Subject.linguagens,
    level: Level.intermediario,
    question: 'Compare "Os alunos que estudaram passaram" com "Os alunos, que estudaram, passaram". Qual a diferença de sentido?',
    answer: 'Sem vírgulas (restritiva): só os alunos que estudaram passaram. Com vírgulas (explicativa): todos os alunos estudaram e todos passaram.',
  ),
  Exercise(
    id: 'lin-3',
    subject: Subject.linguagens,
    level: Level.avancado,
    discursive: true,
    question: 'Depois de ler "A paixão segundo G. H.", de Clarice Lispector, descreva em até 5 linhas o episódio central e o que ele provoca na narradora.',
    answer: 'G. H., uma escultora, arruma o quarto da ex-empregada, encontra uma barata, esmaga-a na porta do armário e entra numa crise. A experiência a leva a questionar sua identidade e a perceber a matéria viva e "neutra" que existe em tudo.',
  ),
  Exercise(
    id: 'lin-4',
    subject: Subject.linguagens,
    level: Level.avancado,
    discursive: true,
    question: 'Redação (estilo FUVEST): escreva uma dissertação de 25 a 30 linhas sobre "O excesso de informação torna as pessoas mais bem informadas?". Defenda uma tese própria, com dois argumentos e um exemplo concreto. Dê um título.',
    answer: 'Confira: tese clara no 1º parágrafo, um argumento por parágrafo, exemplo concreto, conclusão que retoma a tese e nenhuma fuga do tema. Peça a um professor para corrigir.',
  ),
  // ---------------- 2ª fase (discursivas) ----------------
  Exercise(
    id: 'f2-1',
    subject: Subject.biologia,
    level: Level.avancado,
    discursive: true,
    question: '2ª fase: um atleta treina a 4.000 m de altitude, onde a pressão do ar é cerca de 0,6 atm e o O₂ forma 21% do ar. (a) Calcule a pressão parcial de O₂. (b) Por que ele se cansa mais rápido nos primeiros dias? (c) Que adaptação do sangue ocorre depois de semanas e qual hormônio a estimula?',
    answer: '(a) 0,6 × 0,21 ≈ 0,13 atm. (b) Com menos O₂ disponível, menos oxigênio se liga à hemoglobina e chega aos músculos; sobra mais respiração anaeróbica e ácido láctico. (c) Aumenta a produção de hemácias, estimulada pela eritropoetina, produzida pelos rins.',
  ),
  Exercise(
    id: 'f2-2',
    subject: Subject.quimica,
    level: Level.avancado,
    discursive: true,
    question: '2ª fase: um paciente recebe soro fisiológico (NaCl a 0,9% m/v; Na = 23, Cl = 35,5). (a) Quantos gramas de NaCl há em 500 mL? (b) Qual a concentração em mol/L? (c) O que aconteceria com as hemácias se fosse injetada água destilada?',
    answer: '(a) 4,5 g. (b) Cerca de 0,15 mol/L: 9 g/L ÷ 58,5 g/mol ≈ 0,154. (c) A água destilada é hipotônica: a água entra nas hemácias por osmose, elas incham e se rompem (hemólise).',
  ),
];
