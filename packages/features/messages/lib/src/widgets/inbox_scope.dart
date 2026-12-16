import 'package:material_ui/material_ui.dart';

import '../cubit/inbox.dart';

class InboxScope extends InheritedNotifier<Inbox> {
  const InboxScope({required this.inbox, required super.child, super.key})
    : super(notifier: inbox);

  final Inbox inbox;

  static Inbox of(BuildContext context) {
    final InboxScope? scope = context
        .dependOnInheritedWidgetOfExactType<InboxScope>();
    if (scope == null) {
      throw StateError('InboxScope is missing');
    }
    return scope.inbox;
  }
}
