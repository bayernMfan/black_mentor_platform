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

  testWidgets('chats pins the assistant and answers about the path', (
    WidgetTester tester,
  ) async {
    await _signIn(tester);

    await tester.tap(find.text('Чаты'));
    await tester.pumpAndSettle();

    expect(find.text('Ассистент'), findsOneWidget);
    expect(find.text('Ирина Соколова'), findsOneWidget);
    expect(find.byIcon(Icons.push_pin), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Ассистент')).dy,
      lessThan(tester.getTopLeft(find.text('Ирина Соколова')).dy),
    );

    await tester.tap(find.byKey(const Key('chat-assistant')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('message-draft')), 'где курс');
    await tester.tap(find.text('Отправить'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Шесть курсов открыты сразу'), findsOneWidget);
    expect(find.textContaining('Первый разговор'), findsNothing);

    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('chat-irina')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Где я на пути'), findsOneWidget);
  });
}
