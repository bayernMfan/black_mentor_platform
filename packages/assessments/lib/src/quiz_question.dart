class QuizQuestion {
  const QuizQuestion({
    required this.prompt,
    required this.options,
    required this.correctIndex,
  });

  final String prompt;
  final List<String> options;
  final int correctIndex;
}

const List<QuizQuestion> practiceQuiz = [
  QuizQuestion(
    prompt: 'С чем лучше прийти на первую встречу?',
    options: ['С отчётом за месяц', 'С одним вопросом', 'Со списком всех задач'],
    correctIndex: 1,
  ),
  QuizQuestion(
    prompt: 'Какой шаг можно проверить?',
    options: [
      'Стать увереннее',
      'Показать черновик цели в пятницу',
      'Подумать о карьере',
    ],
    correctIndex: 1,
  ),
  QuizQuestion(
    prompt: 'Что делает ассистент в этом демо?',
    options: [
      'Выходит в сеть за ответом',
      'Отвечает заготовкой',
      'Назначает встречу в календаре',
    ],
    correctIndex: 1,
  ),
];
