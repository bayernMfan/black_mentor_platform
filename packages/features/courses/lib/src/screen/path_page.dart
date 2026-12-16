import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

import '../model/course.dart';
import '../repository/course_catalog.dart';
import '../repository/course_cover.dart';
import '../cubit/learner_path.dart';
import '../widgets/path_scope.dart';

class PathPage extends StatelessWidget {
  const PathPage({
    required this.email,
    required this.leadLine,
    required this.onLead,
    required this.onOpenCourse,
    required this.onOpenStage,
    super.key,
  });

  final String email;
  final String leadLine;
  final VoidCallback onLead;
  final ValueChanged<String> onOpenCourse;
  final void Function(String courseId, String stageId) onOpenStage;

  @override
  Widget build(BuildContext context) {
    final LearnerPath path = PathScope.of(context);
    final bool done = path.pathDone(email);
    final Course? focus = courseById(path.focusCourseId(email));
    final String? stageId = focus == null
        ? null
        : path.currentStageId(email, focus.id);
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
                'Путь',
                style: TextStyle(
                  fontSize: 24,
                  height: 1.2,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 16),
              MentorPanel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Сейчас',
                      style: TextStyle(
                        fontSize: 20,
                        height: 1.2,
                        fontWeight: FontWeight.w600,
                        color: MentorColors.ink,
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (done)
                      const Text(
                        'Путь пройден',
                        style: TextStyle(fontSize: 17, color: Colors.black),
                      )
                    else if (focus != null) ...[
                      Text(
                        focus.title,
                        style: const TextStyle(
                          fontSize: 17,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        stageId == null
                            ? 'сдан'
                            : pathStages[stageIndex(stageId)].title,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.2,
                          color: MentorColors.muted,
                        ),
                      ),
                      if (stageId != null) ...[
                        const SizedBox(height: 12),
                        MentorButton(
                          key: const Key('path-continue'),
                          label: 'Продолжить',
                          onPressed: () => onOpenStage(focus.id, stageId),
                        ),
                      ],
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 12),
              _Row(title: leadLine, detail: 'Ведущий ментор', onTap: onLead),
              const SizedBox(height: 24),
              const Text(
                'Курсы',
                style: TextStyle(
                  fontSize: 24,
                  height: 1.2,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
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
                        status: path.courseLabel(
                          email,
                          courseCatalog[index].id,
                        ),
                        onTap: () => onOpenCourse(courseCatalog[index].id),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: index + 1 < courseCatalog.length
                          ? _PhotoCard(
                              course: courseCatalog[index + 1],
                              status: path.courseLabel(
                                email,
                                courseCatalog[index + 1].id,
                              ),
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
    required this.status,
    required this.onTap,
  });

  final Course course;
  final String status;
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
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Hero(
                  tag: 'course-${course.id}',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      coverFor(course.id),
                      package: 'courses',
                      height: 148,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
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
                  status,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.2,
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

class _Row extends StatelessWidget {
  const _Row({required this.title, required this.detail, required this.onTap});

  final String title;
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
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(fontSize: 17, color: Colors.black),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  detail,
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
