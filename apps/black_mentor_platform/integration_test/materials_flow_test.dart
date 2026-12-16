import 'package:auth/auth.dart';
import 'package:black_mentor_platform/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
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
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('study text for a locked stage leaves the path where it was', (
    WidgetTester tester,
  ) async {
    await _signIn(tester);

    expect(find.text('в работе'), findsOneWidget);
    expect(find.text('Ассистент'), findsNothing);

    await tester.tap(find.text('Материалы'));
    await tester.pumpAndSettle();

    expect(find.text('Виды требований'), findsOneWidget);
    expect(find.text('Сбор требований'), findsOneWidget);
    expect(find.text('Описание требований'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Базы данных'), 400);
    await tester.ensureVisible(find.text('Базы данных'));
    expect(find.text('Базы данных'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Интеграции'), 200);
    expect(find.text('Интеграции'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Итоговая спецификация'), 200);
    expect(find.text('Итоговая спецификация'), findsOneWidget);
    expect(find.text('Повестка на 25 минут'), findsNothing);
    expect(find.text('Первый разговор с ментором'), findsNothing);
    expect(find.text('не начат'), findsNothing);
    expect(find.text('в работе'), findsNothing);

    await tester.scrollUntilVisible(find.text('Базы данных'), 400);
    await tester.ensureVisible(find.text('Базы данных'));
    await tester.tap(find.text('Базы данных'));
    await tester.pumpAndSettle();

    expect(find.text('Разобрать'), findsOneWidget);
    expect(find.text('Сделать'), findsOneWidget);
    expect(find.text('Сдать'), findsOneWidget);
    expect(find.text('закрыт'), findsNothing);

    await tester.tap(find.byKey(const Key('materials-stage-practice')));
    await tester.pumpAndSettle();
    expect(find.textContaining('id = 42'), findsOneWidget);

    await tester.tap(find.byKey(const Key('materials-open-stage')));
    await tester.pumpAndSettle();
    expect(find.text('Этот этап откроется после предыдущего'), findsOneWidget);
    expect(find.textContaining('id = 42'), findsNothing);

    await tester.tap(find.text('Путь'));
    await tester.pumpAndSettle();
    expect(find.text('в работе'), findsOneWidget);

    await tester.tap(find.text('Профиль'));
    await tester.pumpAndSettle();
    expect(
      find.text('Системный аналитик · сейчас: Виды требований, разобрать'),
      findsOneWidget,
    );
  });
}
