import 'package:auth/auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

import 'router.dart';

class MentorApp extends StatefulWidget {
  const MentorApp({super.key});

  @override
  State<MentorApp> createState() => _MentorAppState();
}

class _MentorAppState extends State<MentorApp> {
  late final Session _session = Session.seeded();
  late final router = createRouter(_session);

  @override
  void dispose() {
    router.dispose();
    _session.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SessionScope(
      session: _session,
      child: MaterialApp.router(
        title: 'Black Mentor',
        theme: MentorTheme.data,
        routerConfig: router,
      ),
    );
  }
}
