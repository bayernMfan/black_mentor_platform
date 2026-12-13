import 'package:material_ui/material_ui.dart';

import 'course.dart';
import 'course_card.dart';
import 'course_catalog.dart';

class CoursesPage extends StatelessWidget {
  const CoursesPage({required this.onOpen, super.key});

  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        const double gap = 15;
        final double width = constraints.maxWidth - 32;
        final int columns = width >= 164 * 4 + gap * 3
            ? 4
            : width >= 164 * 3 + gap * 2
            ? 3
            : 2;
        return SafeArea(
          bottom: false,
          child: CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16, 24, 16, 16),
                  child: Text(
                    'Курсы',
                    style: TextStyle(
                      fontSize: 24,
                      height: 1.2,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                sliver: SliverGrid(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: gap,
                    mainAxisSpacing: 16,
                    mainAxisExtent: 196,
                  ),
                  delegate: SliverChildBuilderDelegate((
                    BuildContext context,
                    int index,
                  ) {
                    final Course course = courseCatalog[index];
                    return CourseCard(
                      course: course,
                      onTap: () => onOpen(course.id),
                    );
                  }, childCount: courseCatalog.length),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
