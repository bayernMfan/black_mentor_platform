import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

import '../model/course.dart';
import '../repository/course_catalog.dart';

class MaterialsPage extends StatelessWidget {
  const MaterialsPage({required this.onOpenCourse, super.key});

  final ValueChanged<String> onOpenCourse;

  @override
  Widget build(BuildContext context) {
    final String stages = pathStages
        .map((Stage stage) => stage.title)
        .join(' · ');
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
                'Материалы',
                style: TextStyle(
                  fontSize: 24,
                  height: 1.2,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Тексты к этапам шести курсов. Кейс один: заказ в интернет-магазине.',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.2,
                  color: MentorColors.ink,
                ),
              ),
              const SizedBox(height: 16),
              for (final Course course in courseCatalog) ...[
                _CourseRow(
                  course: course,
                  stages: stages,
                  onTap: () => onOpenCourse(course.id),
                ),
                const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _CourseRow extends StatelessWidget {
  const _CourseRow({
    required this.course,
    required this.stages,
    required this.onTap,
  });

  final Course course;
  final String stages;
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
          key: Key('materials-course-${course.id}'),
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course.title,
                  style: const TextStyle(fontSize: 17, color: Colors.black),
                ),
                const SizedBox(height: 4),
                Text(
                  stages,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.2,
                    color: MentorColors.muted,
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
