import 'package:auth/auth.dart';
import 'package:courses/courses.dart';
import 'package:material_ui/material_ui.dart';
import 'package:messages/messages.dart';
import 'package:shell/shell.dart';

import 'router.dart';

class MentorApp extends StatefulWidget {
  const MentorApp({super.key});

  @override
  State<MentorApp> createState() => _MentorAppState();
}

class _MentorAppState extends State<MentorApp> {
  late final Session _session = Session.seeded();
  late final LearnerPath _path = LearnerPath();
  late final Inbox _inbox = Inbox();
  late final router = createRouter(_session);

  @override
  void dispose() {
    router.dispose();
    _inbox.dispose();
    _path.dispose();
    _session.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SessionScope(
      session: _session,
      child: PathScope(
        path: _path,
        child: InboxScope(
          inbox: _inbox,
          child: MaterialApp.router(
            title: 'Black Mentor',
            theme: MentorTheme.data,
            routerConfig: router,
          ),
        ),
      ),
    );
  }
}
