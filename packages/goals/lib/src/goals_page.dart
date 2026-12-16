import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

import 'learning_goal.dart';

class GoalsPage extends StatelessWidget {
  const GoalsPage({required this.onBack, super.key});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MentorTitleBar(title: 'Цели', onBack: onBack),
        Expanded(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                children: [
                  for (final LearningGoal goal in goalCatalog) ...[
                    MentorPanel(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            goal.title,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              color: MentorColors.ink,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            goal.step,
                            style: const TextStyle(
                              fontSize: 14,
                              height: 1.2,
                              color: MentorColors.ink,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            goal.done ? 'Шаг сделан' : 'Следующий шаг',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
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
