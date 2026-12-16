import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

import '../model/course.dart';
import '../repository/course_catalog.dart';
import '../repository/course_cover.dart';
import '../cubit/learner_path.dart';
import '../widgets/path_scope.dart';

class CoursePage extends StatelessWidget {
  const CoursePage({
    required this.email,
    required this.courseId,
    required this.curatorName,
    required this.onBack,
    required this.onCurator,
    required this.onOpenStage,
    super.key,
  });

  final String email;
  final String courseId;
  final String curatorName;
  final VoidCallback onBack;
  final VoidCallback onCurator;
  final ValueChanged<String> onOpenStage;

  @override
  Widget build(BuildContext context) {
    final Course? course = courseById(courseId);
    final LearnerPath path = PathScope.of(context);
    return Column(
      children: [
        MentorTitleBar(title: 'Курс', onBack: onBack),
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
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Hero(
                            tag: 'course-${course.id}',
                            child: Image.asset(
                              coverFor(course.id),
                              package: 'courses',
                              height: 160,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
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
                              const SizedBox(height: 12),
                              MentorButton(
                                label: 'Куратор: $curatorName',
                                kind: MentorButtonKind.secondary,
                                onPressed: onCurator,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        for (var index = 0; index < pathStages.length; index++)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _StageRow(
                              stage: pathStages[index],
                              label: path.stageLabel(email, course.id, index),
                              open: path.isStageOpen(email, course.id, index),
                              onTap: () => onOpenStage(pathStages[index].id),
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
  const _StageRow({
    required this.stage,
    required this.label,
    required this.open,
    required this.onTap,
  });

  final Stage stage;
  final String label;
  final bool open;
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
          key: Key('stage-${stage.id}'),
          onTap: open ? onTap : null,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    stage.title,
                    style: const TextStyle(fontSize: 17, color: Colors.black),
                  ),
                ),
                Text(
                  label,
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
