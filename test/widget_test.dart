import 'package:assistant/assistant.dart';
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
  testWidgets('empty sign-in stays on the login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MentorApp());
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(MentorButton, 'Войти'));
    await tester.pumpAndSettle();

    expect(find.text('Введите почту и пароль'), findsOneWidget);
    expect(find.text(courseCatalog.first.title), findsNothing);
  });

  testWidgets('seeded session shows a course title', (WidgetTester tester) async {
    await _signIn(tester);
    expect(find.text(courseCatalog.first.title), findsOneWidget);
  });

  testWidgets('mentor catalog shows a mock mentor', (WidgetTester tester) async {
    await _signIn(tester);
    await tester.tap(find.text('Менторы'));
    await tester.pumpAndSettle();
    expect(find.text(mentorCatalog.first.name), findsWidgets);
  });

  testWidgets('assistant answers with the course script', (WidgetTester tester) async {
    await _signIn(tester);
    await tester.tap(find.text('Ассистент'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('assistant-input')), 'курс');
    await tester.tap(find.text('Отправить'));
    await tester.pumpAndSettle();
    expect(find.text(replyTo('курс')), findsOneWidget);
  });
}

