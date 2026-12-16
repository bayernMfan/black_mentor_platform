class LearningGoal {
  const LearningGoal({
    required this.title,
    required this.step,
    required this.done,
  });

  final String title;
  final String step;
  final bool done;
}

const List<LearningGoal> goalCatalog = [
  LearningGoal(
    title: 'Сформулировать цель на неделю',
    step: 'Записать, что можно проверить в пятницу',
    done: false,
  ),
  LearningGoal(
    title: 'Подготовить вопрос к встрече',
    step: 'Оставить один вопрос, без отчёта',
    done: true,
  ),
  LearningGoal(
    title: 'Разобрать рабочую задачу',
    step: 'Описать ограничение в двух предложениях',
    done: false,
  ),
];
