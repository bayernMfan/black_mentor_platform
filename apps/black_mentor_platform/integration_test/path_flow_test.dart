import 'package:auth/auth.dart';
import 'package:black_mentor_platform/app.dart';
import 'package:courses/courses.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

Future<void> _signIn(WidgetTester tester) async {
  await tester.pumpWidget(const MentorApp());
  await tester.pumpAndSettle();
  expect(find.text('mentor@blackmentor.dev\nПароль: mentor'), findsOneWidget);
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
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('seeded sign-in opens six courses and keeps the profile', (
    WidgetTester tester,
  ) async {
    await _signIn(tester);

    expect(find.text('Виды требований'), findsWidgets);
    expect(find.text('в работе'), findsOneWidget);
    expect(find.text('не начат'), findsWidgets);
    expect(find.text('Ассистент'), findsNothing);
    await tester.scrollUntilVisible(find.text('Итоговая спецификация'), 200);
    expect(find.text('Итоговая спецификация'), findsOneWidget);

    await tester.tap(find.text('Профиль'));
    await tester.pumpAndSettle();
    expect(find.text('Анна Ковалёва'), findsOneWidget);
    expect(
      find.text('Системный аналитик · сейчас: Виды требований, разобрать'),
      findsOneWidget,
    );
    expect(find.widgetWithText(MentorButton, 'Выйти'), findsOneWidget);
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

  testWidgets('the course curator closes the stage and the lead does not', (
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

    await tester.tap(find.text('Менторы'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Павел Орлов'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(MentorButton, 'Встречи'), findsNothing);
    await tester.tap(find.widgetWithText(MentorButton, 'Переписка'));
    await tester.pumpAndSettle();
    expect(
      find.text('Запрос верный: он оставляет заказы клиента 42.'),
      findsOneWidget,
    );

    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ирина Соколова'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(MentorButton, 'Встречи'), findsOneWidget);
    await tester.tap(find.widgetWithText(MentorButton, 'Переписка'));
    await tester.pumpAndSettle();
    expect(
      find.text('Запрос верный: он оставляет заказы клиента 42.'),
      findsNothing,
    );
  });

  testWidgets('lead meetings keep the agreed times', (
    WidgetTester tester,
  ) async {
    await _signIn(tester);
    await tester.tap(find.text('Менторы'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ирина Соколова'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(MentorButton, 'Встречи'));
    await tester.pumpAndSettle();

    expect(find.text('Где я на пути'), findsOneWidget);
    expect(find.text('Черновик спецификации'), findsOneWidget);
    expect(find.text('Старт пути'), findsOneWidget);
    expect(find.text('четверг, 18:00'), findsOneWidget);
    expect(find.text('вторник, 19:00'), findsOneWidget);
    expect(find.text('среда, 18:00'), findsOneWidget);
    expect(find.text('Следующий вторник, 19:00'), findsNothing);
    expect(find.text('Прошлая среда, 18:00'), findsNothing);
  });

  testWidgets('opening a passed stage does not move the current place', (
    WidgetTester tester,
  ) async {
    await _signIn(tester);

    await tester.tap(find.widgetWithText(InkWell, 'Виды требований'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('stage-read')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('stage-next')));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Базы данных'), 400);
    await tester.ensureVisible(find.text('Базы данных'));
    await tester.tap(find.text('Базы данных'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('stage-read')));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.chevron_left).last);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.chevron_left).last);
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, 2000));
    await tester.pumpAndSettle();

    expect(find.text('Сейчас'), findsOneWidget);
    expect(find.text('Базы данных'), findsWidgets);
    expect(find.text('Разобрать'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.widgetWithText(InkWell, 'Виды требований'),
      400,
    );
    await tester.ensureVisible(find.widgetWithText(InkWell, 'Виды требований'));
    await tester.tap(find.widgetWithText(InkWell, 'Виды требований'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('stage-read')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Бизнес-требование'), findsOneWidget);
    expect(find.byKey(const Key('stage-next')), findsNothing);
    await tester.tap(find.byIcon(Icons.chevron_left).last);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.chevron_left).last);
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, 2000));
    await tester.pumpAndSettle();

    expect(find.text('Сейчас'), findsOneWidget);
    expect(find.text('Базы данных'), findsWidgets);
    expect(find.text('Разобрать'), findsOneWidget);
  });
}
