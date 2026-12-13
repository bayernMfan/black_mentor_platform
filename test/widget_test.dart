import 'package:auth/auth.dart';
import 'package:black_mentor_platform/app.dart';
import 'package:courses/courses.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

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

    expect(find.text(courseCatalog.first.title), findsOneWidget);
  });
}
