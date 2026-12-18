# Rumo à Medicina USP

App em Flutter com o plano de estudos para a FUVEST 2028 (Medicina USP).
A especificação completa está em `PROMPT.md`.

## O que tem

- **Cronograma**: os 12 meses de 2027, divididos em 4 fases, com tópicos para marcar.
  Tocar num tópico abre o cronômetro já com ele selecionado.
- **Cronômetro**: Iniciar, Pausar, Retomar, Reiniciar e Salvar sessão; estatísticas
  de hoje, do total e de cada matéria.
- **Material**: como é a prova, método de estudo, semana modelo, simulados,
  livros obrigatórios e conteúdos por nível.
- **Videoaulas**: 220 aulas gratuitas do YouTube, de 136 canais de professores, ligadas aos
  tópicos do cronograma. Tocar num tópico mostra as aulas, abre o vídeo no app do YouTube e
  tem um botão de busca para achar mais. Todos os links foram conferidos em dezembro de 2026.
- **Exercícios**: 33 questões com filtro por matéria e nível, gabarito escondido e
  placar de acertos.
- O progresso fica salvo no aparelho (shared_preferences).

## Como rodar

```bash
flutter pub get
flutter test               # 49 testes unitários e de widget
flutter run                # no celular ou emulador conectado
flutter build apk --release  # gera o APK para Android
flutter build web --no-web-resources-cdn
```

Feito com Flutter 3.50.3 (Dart 3.14).

## Estrutura

```
lib/
  data/      cronograma, exercícios, material e matérias
  logic/     StudyTimer (cronômetro) e ProgressStore (progresso salvo)
  screens/   telas: cronograma, cronômetro, material, exercícios
test/        testes do cronômetro, do progresso, dos dados e das telas
```

## Instalar o APK no Android

1. Copie `app-release.apk` para o celular.
2. Toque no arquivo e permita "instalar apps de fontes desconhecidas" quando o Android pedir.
3. Abra o app **Rumo Medicina**.

O GitHub Actions (`.github/workflows/flutter.yml`) roda a análise, os testes e gera
o APK a cada envio; ele fica em **Actions → última execução → Artifacts**.
