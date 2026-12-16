import 'package:courses/courses.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mentorship/mentorship.dart';
import 'package:sessions/sessions.dart';
import 'package:shell/shell.dart';

import '../model/mentor.dart';
import '../model/portrait.dart';

class MentorPage extends StatelessWidget {
  const MentorPage({
    required this.mentorId,
    required this.onBack,
    required this.onSessions,
    required this.onMessages,
    super.key,
  });

  final String mentorId;
  final VoidCallback onBack;
  final VoidCallback onSessions;
  final VoidCallback onMessages;

  @override
  Widget build(BuildContext context) {
    final Mentor? mentor = mentorById(mentorId);
    final bool lead = mentorId == CurrentPair.mentorId;
    final MentorSession? next = lead ? nextSessionFor(mentorId) : null;
    final List<Course> courses = coursesClosedBy(mentorId);
    return Column(
      children: [
        MentorTitleBar(
          title: lead ? 'Ведущий ментор' : 'Куратор',
          onBack: onBack,
        ),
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
                              Hero(
                                tag: 'person-${mentor.id}',
                                child: CircleAvatar(
                                  radius: 36,
                                  backgroundImage:
                                      portraitFor(mentor.id) == null
                                      ? null
                                      : AssetImage(
                                          portraitFor(mentor.id)!,
                                          package: 'mentors',
                                        ),
                                ),
                              ),
                              const SizedBox(height: 12),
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
                                style: const TextStyle(
                                  fontSize: 17,
                                  color: Colors.black,
                                ),
                              ),
                              if (lead && next != null) ...[
                                const SizedBox(height: 8),
                                Text(
                                  '${next.when} · ${next.topic}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    height: 1.2,
                                    color: MentorColors.ink,
                                  ),
                                ),
                              ],
                              if (!lead) ...[
                                const SizedBox(height: 12),
                                const Text(
                                  'Закрывает этапы',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: MentorColors.ink,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  courses.isEmpty
                                      ? 'Курсы не назначены'
                                      : courses
                                            .map(
                                              (Course course) => course.title,
                                            )
                                            .join('\n'),
                                  style: const TextStyle(
                                    fontSize: 14,
                                    height: 1.2,
                                    color: MentorColors.ink,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        if (lead) ...[
                          MentorButton(label: 'Встречи', onPressed: onSessions),
                          const SizedBox(height: 8),
                        ],
                        MentorButton(
                          label: 'Переписка',
                          kind: lead
                              ? MentorButtonKind.secondary
                              : MentorButtonKind.primary,
                          onPressed: onMessages,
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
