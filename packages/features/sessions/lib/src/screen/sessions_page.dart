import 'package:material_ui/material_ui.dart';
import 'package:mentorship/mentorship.dart';
import 'package:shell/shell.dart';

import '../model/mentor_session.dart';

class SessionsPage extends StatelessWidget {
  const SessionsPage({required this.onBack, super.key});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final List<MentorSession> sessions = [
      for (final MentorSession session in sessionCatalog)
        if (session.mentorId == CurrentPair.mentorId) session,
    ];
    return Column(
      children: [
        MentorTitleBar(title: 'Встречи', onBack: onBack),
        Expanded(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                children: [
                  for (final MentorSession session in sessions) ...[
                    MentorPanel(
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  session.topic,
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                    color: MentorColors.ink,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  session.when,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: MentorColors.muted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            session.status,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: MentorColors.ink,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
