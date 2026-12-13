import 'package:material_ui/material_ui.dart';
import 'package:materials/materials.dart';

import 'course.dart';

const List<Course> courseCatalog = [
  Course(
    id: 'first-talk',
    title: 'Первый разговор с ментором',
    summary: 'Как прийти на первую встречу с вопросом, а не с отчётом.',
    swatch: Color(0xFF333333),
    materials: [
      LearningMaterial(title: 'Заметка', detail: 'О чём просить'),
      LearningMaterial(title: 'Шаблон', detail: 'Повестка на 25 минут'),
      LearningMaterial(title: 'Пример', detail: 'Первый вопрос'),
    ],
  ),
  Course(
    id: 'goals',
    title: 'Как ставить учебные цели',
    summary: 'Одна цель на неделю, которую можно проверить.',
    swatch: Color(0xFF575757),
    materials: [
      LearningMaterial(title: 'Памятка', detail: 'Цель на неделю'),
      LearningMaterial(title: 'Чеклист', detail: 'Как понять, что готово'),
    ],
  ),
  Course(
    id: 'task-review',
    title: 'Разбор рабочей задачи',
    summary: 'Разложить задачу так, чтобы ментор увидел решение, а не симптом.',
    swatch: Color(0xFF3E3E3E),
    materials: [
      LearningMaterial(title: 'Схема', detail: 'Контекст и ограничение'),
      LearningMaterial(title: 'Пример', detail: 'Разбор одной задачи'),
    ],
  ),
  Course(
    id: 'feedback',
    title: 'Обратная связь без воды',
    summary: 'Коротко сказать, что сработало и что менять.',
    swatch: Color(0xFF222222),
    materials: [
      LearningMaterial(title: 'Формула', detail: 'Факт и следующий шаг'),
      LearningMaterial(title: 'Заметка', detail: 'Чего не писать'),
    ],
  ),
];

Course? courseById(String id) {
  for (final Course course in courseCatalog) {
    if (course.id == id) {
      return course;
    }
  }
  return null;
}
