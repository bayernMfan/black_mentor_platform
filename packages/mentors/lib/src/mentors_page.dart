import 'package:material_ui/material_ui.dart';
import 'package:mentorship/mentorship.dart';
import 'package:sessions/sessions.dart';
import 'package:shell/shell.dart';

import 'mentor.dart';

class MentorsPage extends StatelessWidget {
  const MentorsPage({
    required this.onOpen,
    required this.onMessages,
    required this.onGoals,
    super.key,
  });

  final ValueChanged<String> onOpen;
  final VoidCallback onMessages;
  final VoidCallback onGoals;

  @override
  Widget build(BuildContext context) {
    final Mentor? paired = mentorById(CurrentPair.mentorId);
    final MentorSession? next = nextSessionFor(CurrentPair.mentorId);
    final String nextLabel = next == null ? 'Встреча не назначена' : '${next.when} · ${next.topic}';
    return SafeArea(
      bottom: false,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
            children: [
              if (paired != null) ...[
                PairBanner(
                  mentorName: paired.name,
                  nextSession: nextLabel,
                  onMessages: onMessages,
                  onGoals: onGoals,
                ),
                const SizedBox(height: 24),
              ],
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
              for (final Mentor mentor in mentorCatalog) ...[
                _MentorCard(mentor: mentor, onTap: () => onOpen(mentor.id)),
                const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MentorCard extends StatelessWidget {
  const _MentorCard({required this.mentor, required this.onTap});

  final Mentor mentor;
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
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: mentor.swatch,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        mentor.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 17, color: Colors.black),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        mentor.role,
                        style: const TextStyle(fontSize: 14, color: MentorColors.muted),
                      ),
                    ],
                  ),
                ),
                Text(
                  mentor.rating,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: MentorColors.ink,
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
