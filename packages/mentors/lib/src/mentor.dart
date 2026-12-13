import 'package:material_ui/material_ui.dart';

class Mentor {
  const Mentor({
    required this.id,
    required this.name,
    required this.role,
    required this.topics,
    required this.rating,
    required this.review,
    required this.swatch,
  });

  final String id;
  final String name;
  final String role;
  final String topics;
  final String rating;
  final String review;
  final Color swatch;
}

const List<Mentor> mentorCatalog = [
  Mentor(
    id: 'irina',
    name: 'Ирина Соколова',
    role: 'Руководитель продукта',
    topics: 'Цели, обратная связь, первая встреча',
    rating: '4.9',
    review: 'Помогла сформулировать вопрос к первой встрече за двадцать минут.',
    swatch: Color(0xFF333333),
  ),
  Mentor(
    id: 'pavel',
    name: 'Павел Орлов',
    role: 'Инженер',
    topics: 'Разбор задачи, код, план на неделю',
    rating: '4.8',
    review: 'Разложил рабочую задачу на один проверяемый шаг.',
    swatch: Color(0xFF575757),
  ),
  Mentor(
    id: 'maria',
    name: 'Мария Лебедева',
    role: 'Дизайнер',
    topics: 'Портфолио, текст, структура курса',
    rating: '4.7',
    review: 'Убрала лишнее из описания и оставила один акцент.',
    swatch: Color(0xFF3E3E3E),
  ),
  Mentor(
    id: 'oleg',
    name: 'Олег Никитин',
    role: 'Карьерный наставник',
    topics: 'Смена роли, собеседования',
    rating: '4.9',
    review: 'Собрал три вопроса, которые стоит задать на собеседовании.',
    swatch: Color(0xFF222222),
  ),
];

Mentor? mentorById(String id) {
  for (final Mentor mentor in mentorCatalog) {
    if (mentor.id == id) {
      return mentor;
    }
  }
  return null;
}
