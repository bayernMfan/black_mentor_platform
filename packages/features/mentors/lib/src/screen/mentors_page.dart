import 'package:courses/courses.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mentorship/mentorship.dart';
import 'package:sessions/sessions.dart';
import 'package:shell/shell.dart';

import '../model/mentor.dart';
import '../model/portrait.dart';

class MentorsPage extends StatelessWidget {
  const MentorsPage({required this.onOpen, super.key});

  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final Mentor? lead = mentorById(CurrentPair.mentorId);
    final MentorSession? next = nextSessionFor(CurrentPair.mentorId);
    final String nextLabel = next == null
        ? 'Встреча не назначена'
        : '${next.when} · ${next.topic}';
    return SafeArea(
      bottom: false,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
            children: [
              const Text(
                'Менторы',
                style: TextStyle(
                  fontSize: 24,
                  height: 1.2,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 16),
              if (lead != null)
                _MentorCard(
                  id: lead.id,
                  name: lead.name,
                  role: lead.role,
                  detail: nextLabel,
                  onTap: () => onOpen(lead.id),
                ),
              const SizedBox(height: 24),
              for (final Mentor mentor in curatorCatalog()) ...[
                _MentorCard(
                  id: mentor.id,
                  name: mentor.name,
                  role: mentor.role,
                  detail: _courses(mentor.id),
                  onTap: () => onOpen(mentor.id),
                ),
                const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _courses(String mentorId) {
    final List<String> titles = [
      for (final Course course in coursesClosedBy(mentorId)) course.title,
    ];
    if (titles.isEmpty) {
      return 'Курсы не назначены';
    }
    return titles.join(', ');
  }
}

class _MentorCard extends StatelessWidget {
  const _MentorCard({
    required this.id,
    required this.name,
    required this.role,
    required this.detail,
    required this.onTap,
  });

  final String id;
  final String name;
  final String role;
  final String detail;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: MentorColors.cardShadow,
            blurRadius: 17,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Hero(
                  tag: 'person-$id',
                  child: CircleAvatar(
                    radius: 24,
                    backgroundImage: portraitFor(id) == null
                        ? null
                        : AssetImage(portraitFor(id)!, package: 'mentors'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 17,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        role,
                        style: const TextStyle(
                          fontSize: 14,
                          color: MentorColors.muted,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        detail,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.2,
                          color: MentorColors.ink,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
