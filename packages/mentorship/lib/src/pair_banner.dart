import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

class PairBanner extends StatelessWidget {
  const PairBanner({
    required this.mentorName,
    required this.nextSession,
    required this.onMessages,
    required this.onGoals,
    super.key,
  });

  final String mentorName;
  final String nextSession;
  final VoidCallback onMessages;
  final VoidCallback onGoals;

  @override
  Widget build(BuildContext context) {
    return MentorPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Моя пара',
            style: TextStyle(
              fontSize: 20,
              height: 1.2,
              fontWeight: FontWeight.w600,
              color: MentorColors.ink,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            mentorName,
            style: const TextStyle(fontSize: 17, color: Colors.black),
          ),
          const SizedBox(height: 4),
          Text(
            nextSession,
            style: const TextStyle(fontSize: 14, height: 1.2, color: MentorColors.muted),
          ),
          const SizedBox(height: 12),
          MentorButton(label: 'Переписка', onPressed: onMessages),
          const SizedBox(height: 8),
          MentorButton(
            label: 'Цели',
            kind: MentorButtonKind.secondary,
            onPressed: onGoals,
          ),
        ],
      ),
    );
  }
}
