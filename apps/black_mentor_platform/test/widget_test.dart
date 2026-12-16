import 'package:auth/auth.dart';
import 'package:black_mentor_platform/app.dart';
import 'package:courses/courses.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mentors/mentors.dart';
import 'package:shell/shell.dart';

Future<void> _signIn(WidgetTester tester) async {
  await tester.pumpWidget(const MentorApp());
  await tester.pumpAndSettle();
  await tester.enterText(
    find.descendant(
      of: find.byKey(const Key('login-email')),
      matching: find.byType(TextField),
    ),
    Session.seedEmail,
  );
  await tester.enterText(
    find.descendant(
      of: find.byKey(const Key('login-password')),
      matching: find.byType(TextField),
    ),
    Session.seedPassword,
  );
  await tester.tap(find.widgetWithText(MentorButton, 'Войти'));
  await tester.pumpAndSettle();
}

void main() {
  test('every course is open and the next stage stays shut', () {
    final LearnerPath path = LearnerPath();
    const String email = 'learner@test.dev';

    expect(path.courseStatus(email, kindsCourseId), CourseStatus.going);
    for (final Course course in courseCatalog) {
      expect(path.isStageOpen(email, course.id, 0), isTrue);
      expect(path.isStageOpen(email, course.id, 1), isFalse);
      expect(course.curatorId, isNot('irina'));
    }

    expect(path.advance(email, kindsCourseId), isTrue);
    expect(path.isStageOpen(email, kindsCourseId, 1), isTrue);
    expect(path.isStageOpen(email, databasesCourseId, 1), isFalse);
    expect(path.courseStatus(email, databasesCourseId), CourseStatus.fresh);
    expect(path.closeStage(email, kindsCourseId, withNote: false), isFalse);
  });

  test('the course curator closes the stage and the lead does not', () {
    const PracticeDraft wrongSql = PracticeDraft(sqlIndex: 1);
    final StageClose? closed = buildClose(
      databasesCourseId,
      wrongSql,
      leadMentorId: 'irina',
    );

    expect(closed, isNotNull);
    expect(closed!.curatorId, 'pavel');
    expect(closed.withNote, isTrue);
    expect(closed.curatorReply, contains('не отбирает'));
    expect(
      buildClose(databasesCourseId, wrongSql, leadMentorId: 'pavel'),
      isNull,
    );
  });

  testWidgets('empty sign-in stays on the login screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MentorApp());
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(MentorButton, 'Войти'));
    await tester.pumpAndSettle();

    expect(find.text('Введите почту и пароль'), findsOneWidget);
    expect(find.text('Виды требований'), findsNothing);
  });

  testWidgets('seeded session opens every course on the path', (
    WidgetTester tester,
  ) async {
    await _signIn(tester);

    expect(find.text('Виды требований'), findsWidgets);
    await tester.scrollUntilVisible(find.text('Базы данных'), 400);
    await tester.ensureVisible(find.text('Базы данных'));
    expect(find.text('Базы данных'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Итоговая спецификация'), 200);
    expect(find.text('Итоговая спецификация'), findsOneWidget);
    expect(find.text('Ассистент'), findsNothing);
    expect(find.text('mentor@blackmentor.dev\nПароль: mentor'), findsNothing);
  });

  testWidgets('a later stage stays closed inside an open course', (
    WidgetTester tester,
  ) async {
    await _signIn(tester);
    await tester.scrollUntilVisible(find.text('Базы данных'), 400);
    await tester.ensureVisible(find.text('Базы данных'));
    await tester.tap(find.text('Базы данных'));
    await tester.pumpAndSettle();

    expect(find.text('Разобрать'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Сдать'), 100);
    expect(find.text('закрыт'), findsNWidgets(2));
    expect(find.text(sqlQuestion), findsNothing);

    await tester.tap(find.byKey(const Key('stage-read')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('stage-next')));
    await tester.pumpAndSettle();
    expect(find.text(sqlQuestion), findsOneWidget);

    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Сбор требований'), 400);
    await tester.ensureVisible(find.text('Сбор требований'));
    await tester.tap(find.text('Сбор требований'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Сдать'), 100);
    expect(find.text('закрыт'), findsNWidgets(2));
  });

  testWidgets('the lead keeps meetings and a curator closes the stage', (
    WidgetTester tester,
  ) async {
    await _signIn(tester);
    await tester.tap(find.text('Менторы'));
    await tester.pumpAndSettle();
    expect(find.text(mentorCatalog.first.name), findsOneWidget);
    await tester.tap(find.text('Ирина Соколова'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(MentorButton, 'Встречи'), findsOneWidget);
    expect(find.text('Цели'), findsNothing);

    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Мария Лебедева'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(MentorButton, 'Встречи'), findsNothing);
    expect(find.widgetWithText(MentorButton, 'Переписка'), findsOneWidget);
  });

  testWidgets('the course curator closes the stage in the thread', (
    WidgetTester tester,
  ) async {
    await _signIn(tester);
    await tester.scrollUntilVisible(find.text('Базы данных'), 400);
    await tester.ensureVisible(find.text('Базы данных'));
    await tester.tap(find.text('Базы данных'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('stage-read')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('stage-next')));
    await tester.pumpAndSettle();
    await tester.tap(find.text(sqlChoices[sqlCorrect]));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('stage-next')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('stage-submit')));
    await tester.pumpAndSettle();

    expect(
      find.text('Запрос верный: он оставляет заказы клиента 42.'),
      findsOneWidget,
    );
    expect(find.text('Сдано'), findsOneWidget);

    await tester.tap(find.text('Менторы'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Павел Орлов'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(MentorButton, 'Переписка'));
    await tester.pumpAndSettle();
    expect(
      find.text('Запрос верный: он оставляет заказы клиента 42.'),
      findsOneWidget,
    );
    expect(find.text(sqlChoices[sqlCorrect]), findsOneWidget);

    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ирина Соколова'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(MentorButton, 'Переписка'));
    await tester.pumpAndSettle();
    expect(
      find.text('Запрос верный: он оставляет заказы клиента 42.'),
      findsNothing,
    );
  });
}
