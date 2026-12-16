import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

import 'mentor.dart';

class MentorPage extends StatelessWidget {
  const MentorPage({
    required this.mentorId,
    required this.onBack,
    required this.onSessions,
    required this.onMessages,
    required this.onGoals,
    super.key,
  });

  final String mentorId;
  final VoidCallback onBack;
  final VoidCallback onSessions;
  final VoidCallback onMessages;
  final VoidCallback onGoals;

  @override
  Widget build(BuildContext context) {
    final Mentor? mentor = mentorById(mentorId);
    return Column(
      children: [
        MentorTitleBar(title: 'Ментор', onBack: onBack),
        Expanded(
          child: mentor == null
              ? const Center(child: Text('Ментор не найден'))
              : Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                      children: [
                        MentorPanel(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                mentor.name,
                                style: const TextStyle(
                                  fontSize: 24,
                                  height: 1.2,
                                  fontWeight: FontWeight.w600,
                                  color: MentorColors.ink,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                mentor.role,
                                style: const TextStyle(fontSize: 17, color: Colors.black),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                mentor.topics,
                                style: const TextStyle(
                                  fontSize: 14,
                                  height: 1.2,
                                  color: MentorColors.ink,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                mentor.rating,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: MentorColors.ink,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                mentor.review,
                                style: const TextStyle(
                                  fontSize: 14,
                                  height: 1.2,
                                  color: MentorColors.ink,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        MentorButton(label: 'Встречи', onPressed: onSessions),
                        const SizedBox(height: 8),
                        MentorButton(
                          label: 'Переписка',
                          kind: MentorButtonKind.secondary,
                          onPressed: onMessages,
                        ),
                        const SizedBox(height: 8),
                        MentorButton(
                          label: 'Цели',
                          kind: MentorButtonKind.secondary,
                          onPressed: onGoals,
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}
