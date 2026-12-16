import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

import '../model/course.dart';
import '../model/stage_material.dart';
import '../repository/course_catalog.dart';
import '../repository/stage_material_catalog.dart';

class StageMaterialPage extends StatelessWidget {
  const StageMaterialPage({
    required this.courseId,
    required this.stageId,
    required this.onBack,
    required this.onOpenStage,
    super.key,
  });

  final String courseId;
  final String stageId;
  final VoidCallback onBack;
  final VoidCallback onOpenStage;

  @override
  Widget build(BuildContext context) {
    final Course? course = courseById(courseId);
    final Stage? stage = stageById(stageId);
    final StageMaterial? material = materialFor(courseId, stageId);
    final String title = stage?.title ?? 'Материал';
    return Column(
      children: [
        MentorTitleBar(title: title, onBack: onBack),
        Expanded(
          child: course == null
              ? const Center(child: Text('Курс не найден'))
              : stage == null
              ? const Center(child: Text('Этап не найден'))
              : material == null
              ? const Center(child: Text('Материал не найден'))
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
                                  fontSize: 14,
                                  height: 1.2,
                                  color: MentorColors.muted,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                material.body,
                                style: const TextStyle(
                                  fontSize: 17,
                                  height: 1.3,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        MentorButton(
                          key: const Key('materials-open-stage'),
                          label: 'К этапу',
                          kind: MentorButtonKind.secondary,
                          onPressed: onOpenStage,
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
