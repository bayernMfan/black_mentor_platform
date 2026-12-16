import 'package:courses/courses.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('buildClose', () {
    const Map<String, String> curators = {
      kindsCourseId: 'maria',
      elicitationCourseId: 'maria',
      writingCourseId: 'oleg',
      databasesCourseId: 'pavel',
      integrationsCourseId: 'pavel',
      specCourseId: 'oleg',
    };

    test('the course curator closes the stage and the lead does not', () {
      expect(courseCatalog, hasLength(curators.length));
      expect(
        courseCatalog.map((Course course) => course.id),
        orderedEquals(curators.keys),
      );

      for (final Course course in courseCatalog) {
        final StageClose? closed = buildClose(
          course.id,
          const PracticeDraft(),
          leadMentorId: 'irina',
        );

        expect(closed, isNotNull);
        expect(closed!.curatorId, curators[course.id]);
        expect(closed.curatorId, isNot('irina'));
        expect(
          buildClose(
            course.id,
            const PracticeDraft(),
            leadMentorId: course.curatorId,
          ),
          isNull,
        );
      }

      expect(
        buildClose(
          'missing-course',
          const PracticeDraft(),
          leadMentorId: 'irina',
        ),
        isNull,
      );
    });

    test('Maria closes kinds cleanly or with a note', () {
      final Map<int, String> correct = {
        for (var index = 0; index < kindPhrases.length; index++)
          index: kindPhrases[index].kindId,
      };
      final StageClose? clean = buildClose(
        kindsCourseId,
        PracticeDraft(kinds: correct, kindsCorrect: true),
        leadMentorId: 'irina',
      );

      expect(clean!.curatorId, 'maria');
      expect(clean.withNote, isFalse);
      expect(
        clean.curatorReply,
        'Виды не перепутаны. Можно собирать требования у заказчика.',
      );

      final StageClose? noted = buildClose(
        kindsCourseId,
        const PracticeDraft(),
        leadMentorId: 'irina',
      );
      expect(noted!.curatorId, 'maria');
      expect(noted.withNote, isTrue);
      expect(noted.curatorReply, contains('скорость'));
    });

    test('Maria closes elicitation and Oleg closes an empty story', () {
      final StageClose? elicitation = buildClose(
        elicitationCourseId,
        const PracticeDraft(),
        leadMentorId: 'irina',
      );
      expect(elicitation!.curatorId, 'maria');
      expect(
        elicitation.curatorReply,
        'В постановку берём только вторую реплику. Первую положите в контекст, третью отбросьте.',
      );

      final StageClose? writing = buildClose(
        writingCourseId,
        const PracticeDraft(),
        leadMentorId: 'irina',
      );
      expect(writing!.curatorId, 'oleg');
      expect(writing.curatorReply, 'Пустой слот: роль.');
      expect(writing.withNote, isTrue);
    });

    test('Pavel closes a wrong query and Oleg closes the spec', () {
      final StageClose? query = buildClose(
        databasesCourseId,
        const PracticeDraft(sqlIndex: 1),
        leadMentorId: 'irina',
      );
      expect(query!.curatorId, 'pavel');
      expect(query.withNote, isTrue);
      expect(query.curatorReply, contains('не отбирает'));
      expect(
        buildClose(
          databasesCourseId,
          const PracticeDraft(sqlIndex: 1),
          leadMentorId: 'pavel',
        ),
        isNull,
      );

      final StageClose? spec = buildClose(
        specCourseId,
        const PracticeDraft(specSentence: 'Заказ уходит в доставку'),
        leadMentorId: 'irina',
      );
      expect(spec!.curatorId, 'oleg');
      expect(spec.withNote, isFalse);
      expect(spec.curatorReply, 'Черновик можно нести на встречу с Ириной.');
      expect(spec.studentText, 'Заказ уходит в доставку');
    });
  });
}
