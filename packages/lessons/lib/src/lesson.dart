class Lesson {
  const Lesson({required this.title, required this.length});

  final String title;
  final String length;
}

const List<Lesson> _defaultLessons = [
  Lesson(title: 'С чего начать', length: '8 мин'),
  Lesson(title: 'Один проверяемый шаг', length: '12 мин'),
];

const Map<String, List<Lesson>> _byCourse = {
  'first-talk': [
    Lesson(title: 'Зачем один вопрос', length: '6 мин'),
    Lesson(title: 'Как собрать повестку', length: '10 мин'),
    Lesson(title: 'Что принести на встречу', length: '8 мин'),
  ],
};

List<Lesson> lessonsFor(String courseId) {
  return _byCourse[courseId] ?? _defaultLessons;
}
