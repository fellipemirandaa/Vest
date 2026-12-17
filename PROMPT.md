# Prompt: app "Rumo à Medicina USP"

Crie um aplicativo em **Flutter** (Dart) para um estudante que vai prestar
Medicina na USP pela FUVEST 2028 (provas no fim de 2027). O app transforma o
plano de estudos em algo interativo.

## Funcionalidades

1. **Cronograma clicável (jan–dez 2027)**
   - Lista dos 12 meses, agrupados nas 4 fases (Base, Aprofundamento,
     Treino de prova, 2ª fase), cada um com barra de progresso.
   - Ao tocar num mês, aparecem os tópicos por matéria (Biologia, Química,
     Física, Matemática, Humanas, Linguagens). Cada tópico tem uma caixa
     para marcar como estudado.
   - Ao tocar num tópico, abre o cronômetro já ligado àquele tópico.

2. **Cronômetro de estudo**
   - Botões Iniciar, Pausar, Retomar e Reiniciar (zerar).
   - Mostra o tempo em HH:MM:SS, atualizado a cada segundo.
   - Ao salvar a sessão, o tempo é somado à matéria e ao total do dia.
   - Tela de estatísticas: tempo total, tempo por matéria e tempo de hoje.

3. **Material de estudo dentro do app**
   - Como é a prova (FUVEST 2028), rotina semanal, conteúdos por nível
     (básico, intermediário, avançado) e a lista de livros obrigatórios.
   - Exercícios por matéria e nível. O gabarito fica escondido e aparece
     ao tocar em "Ver resposta". O aluno marca se acertou ou errou.

4. **Progresso salvo** no aparelho (shared_preferences), com tolerância a
   falha do armazenamento (o app continua funcionando em memória).

## Requisitos técnicos

- Lógica separada da interface: `StudyTimer` (com relógio injetável para
  teste), `ProgressStore` (tópicos feitos, tempo por matéria, acertos) e
  dados estáticos em `lib/data/`.
- Testes unitários do cronômetro (iniciar, pausar, retomar, reiniciar,
  acumulação), do progresso e da integridade dos dados; testes de widget
  das telas principais.
- `flutter analyze` sem erros e `flutter test` todo verde.
- Versão web gerada com `flutter build web` para abrir no celular.
- Interface em português, Material 3, funciona em tela de celular.
