import 'package:courses/courses.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('LearnerPath', () {
    const String email = 'learner@test.dev';
    late LearnerPath path;

    setUp(() {
      path = LearnerPath();
    });

    test('six courses are open and only the first stage is current', () {
      expect(courseCatalog, hasLength(6));
      expect(path.focusCourseId(email), kindsCourseId);
      expect(path.courseStatus(email, kindsCourseId), CourseStatus.going);
      expect(path.pathDone(email), isFalse);
      expect(
        path.profileLine(email),
        'Системный аналитик · сейчас: Виды требований, разобрать',
      );

      for (final Course course in courseCatalog) {
        expect(path.isStageOpen(email, course.id, 0), isTrue);
        expect(path.stageState(email, course.id, 0), StageState.current);
        expect(path.isStageOpen(email, course.id, 1), isFalse);
        expect(path.stageState(email, course.id, 1), StageState.locked);
        expect(path.isStageOpen(email, course.id, 2), isFalse);
        expect(course.curatorId, isNot('irina'));
        if (course.id != kindsCourseId) {
          expect(path.courseStatus(email, course.id), CourseStatus.fresh);
        }
      }
    });

    test('stages advance only inside the course that moved', () {
      expect(path.advance(email, kindsCourseId), isTrue);
      expect(path.isStageOpen(email, kindsCourseId, 1), isTrue);
      expect(path.stageState(email, kindsCourseId, 0), StageState.passed);
      expect(path.stageState(email, kindsCourseId, 1), StageState.current);
      expect(path.isStageOpen(email, kindsCourseId, 2), isFalse);
      expect(path.isStageOpen(email, databasesCourseId, 1), isFalse);
      expect(path.courseStatus(email, databasesCourseId), CourseStatus.fresh);
      expect(path.closeStage(email, kindsCourseId, withNote: false), isFalse);

      expect(path.advance(email, kindsCourseId), isTrue);
      expect(path.advance(email, kindsCourseId), isFalse);
      expect(path.currentStageId(email, kindsCourseId), 'submit');
      expect(path.isStageOpen(email, elicitationCourseId, 0), isTrue);
      expect(path.isStageOpen(email, elicitationCourseId, 1), isFalse);
    });

    test('closing one course leaves the other five on read', () {
      expect(path.advance(email, databasesCourseId), isTrue);
      expect(path.advance(email, databasesCourseId), isTrue);
      expect(path.closeStage(email, databasesCourseId, withNote: true), isTrue);

      expect(path.isCourseDone(email, databasesCourseId), isTrue);
      expect(path.courseStatus(email, databasesCourseId), CourseStatus.done);
      expect(
        path.stageState(email, databasesCourseId, 2),
        StageState.passedWithNote,
      );
      expect(path.stageState(email, databasesCourseId, 0), StageState.passed);
      expect(
        path.closeStage(email, databasesCourseId, withNote: false),
        isFalse,
      );
      expect(path.pathDone(email), isFalse);

      for (final Course course in courseCatalog) {
        if (course.id == databasesCourseId) {
          continue;
        }
        expect(path.isCourseDone(email, course.id), isFalse);
        expect(path.isStageOpen(email, course.id, 1), isFalse);
      }
    });

    test('the path is done only after every curator close', () {
      for (final Course course in courseCatalog) {
        expect(path.advance(email, course.id), isTrue);
        expect(path.advance(email, course.id), isTrue);
        expect(path.closeStage(email, course.id, withNote: false), isTrue);
      }

      expect(path.pathDone(email), isTrue);
      expect(path.profileLine(email), 'Системный аналитик · путь пройден');
    });
  });
}
