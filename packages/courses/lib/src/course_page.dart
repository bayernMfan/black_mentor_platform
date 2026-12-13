import 'package:lessons/lessons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:materials/materials.dart';
import 'package:shell/shell.dart';

import 'course.dart';
import 'course_catalog.dart';

class CoursePage extends StatelessWidget {
  const CoursePage({
    required this.courseId,
    required this.onBack,
    required this.onOpenQuiz,
    super.key,
  });

  final String courseId;
  final VoidCallback onBack;
  final VoidCallback onOpenQuiz;

  @override
  Widget build(BuildContext context) {
    final Course? course = courseById(courseId);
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
                        _Panel(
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
                              const SizedBox(height: 16),
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  color: course.swatch,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const SizedBox(height: 180, width: double.infinity),
                              ),
                              const SizedBox(height: 16),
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
                        const SizedBox(height: 20),
                        _Panel(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Уроки',
                                style: TextStyle(
                                  fontSize: 20,
                                  height: 1.2,
                                  fontWeight: FontWeight.w600,
                                  color: MentorColors.ink,
                                ),
                              ),
                              const SizedBox(height: 4),
                              LessonsList(courseId: course.id),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        _Panel(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Материалы',
                                style: TextStyle(
                                  fontSize: 20,
                                  height: 1.2,
                                  fontWeight: FontWeight.w600,
                                  color: MentorColors.ink,
                                ),
                              ),
                              const SizedBox(height: 4),
                              MaterialsList(materials: course.materials),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        MentorButton(label: 'Пробный тест', onPressed: onOpenQuiz),
                      ],
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({required this.child});

  final Widget child;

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
      child: Padding(padding: const EdgeInsets.all(16), child: child),
    );
  }
}
