import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

import '../model/course.dart';
import '../repository/course_catalog.dart';
import '../repository/course_cover.dart';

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
              for (var index = 0; index < courseCatalog.length; index += 2) ...[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _PhotoCard(
                        course: courseCatalog[index],
                        stages: stages,
                        onTap: () => onOpenCourse(courseCatalog[index].id),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: index + 1 < courseCatalog.length
                          ? _PhotoCard(
                              course: courseCatalog[index + 1],
                              stages: stages,
                              onTap: () =>
                                  onOpenCourse(courseCatalog[index + 1].id),
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _PhotoCard extends StatelessWidget {
  const _PhotoCard({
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
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: Key('materials-course-${course.id}'),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    coverFor(course.id),
                    package: 'courses',
                    height: 148,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  course.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.2,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  stages,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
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
