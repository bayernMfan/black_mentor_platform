import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

import 'lesson.dart';

class LessonsList extends StatelessWidget {
  const LessonsList({required this.courseId, super.key});

  final String courseId;

  @override
  Widget build(BuildContext context) {
    final List<Lesson> lessons = lessonsFor(courseId);
    return Column(
      children: [
        for (var index = 0; index < lessons.length; index++)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              border: index < lessons.length - 1
                  ? const Border(
                      bottom: BorderSide(color: MentorColors.rowLine, width: 0.5),
                    )
                  : null,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    lessons[index].title,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.2,
                      fontWeight: FontWeight.w500,
                      color: MentorColors.ink,
                    ),
                  ),
                ),
                Text(
                  lessons[index].length,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: MentorColors.ink,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
