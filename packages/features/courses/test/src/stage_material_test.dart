import 'package:courses/courses.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('each course has one study text per stage', () {
    expect(stageMaterials, hasLength(courseCatalog.length * pathStages.length));

    for (final Course course in courseCatalog) {
      final List<StageMaterial> materials = materialsForCourse(course.id);
      expect(materials, hasLength(pathStages.length));
      for (var index = 0; index < pathStages.length; index++) {
        expect(materials[index].courseId, course.id);
        expect(materials[index].stageId, pathStages[index].id);
        expect(materials[index].body.trim(), isNotEmpty);
      }
    }
  });

  test('an unknown course or stage has no study text', () {
    expect(materialFor('first-talk', 'read'), isNull);
    expect(materialFor(kindsCourseId, 'quiz'), isNull);
    expect(materialFor('', ''), isNull);
    expect(materialsForCourse('goals'), isEmpty);
  });

  test('study texts follow the shop order and skip the old grid notes', () {
    expect(
      materialFor(kindsCourseId, 'read')!.body,
      contains('Бизнес-требование'),
    );
    expect(
      materialFor(elicitationCourseId, 'read')!.body,
      contains('владелец магазина'),
    );
    expect(materialFor(writingCourseId, 'read')!.body, contains('Как <роль>'));
    expect(materialFor(databasesCourseId, 'read')!.body, contains('Клиент'));
    expect(
      materialFor(databasesCourseId, 'practice')!.body,
      contains('id = 42'),
    );
    expect(
      materialFor(integrationsCourseId, 'read')!.body,
      contains('POST /orders'),
    );
    expect(materialFor(specCourseId, 'read')!.body, contains('вид требования'));

    const List<String> gone = [
      'Повестка на 25 минут',
      'О чём просить',
      'Цель на неделю',
      'Факт и следующий шаг',
      'Первый разговор с ментором',
      'Как ставить учебные цели',
      'first-talk',
    ];
    for (final StageMaterial material in stageMaterials) {
      for (final String phrase in gone) {
        expect(material.body, isNot(contains(phrase)));
      }
    }
  });
}
