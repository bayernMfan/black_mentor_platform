import 'package:material_ui/material_ui.dart';

import '../cubit/learner_path.dart';

class PathScope extends InheritedNotifier<LearnerPath> {
  const PathScope({required this.path, required super.child, super.key})
    : super(notifier: path);

  final LearnerPath path;

  static LearnerPath of(BuildContext context) {
    final PathScope? scope = context
        .dependOnInheritedWidgetOfExactType<PathScope>();
    if (scope == null) {
      throw StateError('PathScope is missing');
    }
    return scope.path;
  }
}
