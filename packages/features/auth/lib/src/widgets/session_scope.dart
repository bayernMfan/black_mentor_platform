import 'package:material_ui/material_ui.dart';

import '../cubit/session.dart';

class SessionScope extends InheritedNotifier<Session> {
  const SessionScope({required this.session, required super.child, super.key})
    : super(notifier: session);

  final Session session;

  static Session of(BuildContext context) {
    final SessionScope? scope = context
        .dependOnInheritedWidgetOfExactType<SessionScope>();
    if (scope == null) {
      throw StateError('SessionScope is missing');
    }
    return scope.session;
  }
}
