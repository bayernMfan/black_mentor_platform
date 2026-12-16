import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

import '../model/course.dart';
import '../repository/course_catalog.dart';
import '../repository/stage_material_catalog.dart';

class CourseMaterialsPage extends StatelessWidget {
  const CourseMaterialsPage({
    required this.courseId,
    required this.onBack,
    required this.onOpenStage,
    super.key,
  });

  final String courseId;
  final VoidCallback onBack;
  final ValueChanged<String> onOpenStage;

  @override
  Widget build(BuildContext context) {
    final Course? course = courseById(courseId);
    return Column(
      children: [
        MentorTitleBar(title: 'Материалы', onBack: onBack),
        Expanded(
          child: course == null
              ? const Center(child: Text('Курс не найден'))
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
                                course.title,
                                style: const TextStyle(
                                  fontSize: 24,
                                  height: 1.2,
                                  fontWeight: FontWeight.w600,
                                  color: MentorColors.ink,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                course.summary,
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
                        for (final Stage stage in pathStages)
                          if (materialFor(course.id, stage.id) != null)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: _StageRow(
                                stage: stage,
                                onTap: () => onOpenStage(stage.id),
                              ),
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

class _StageRow extends StatelessWidget {
  const _StageRow({required this.stage, required this.onTap});

  final Stage stage;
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
          key: Key('materials-stage-${stage.id}'),
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                stage.title,
                style: const TextStyle(fontSize: 17, color: Colors.black),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
