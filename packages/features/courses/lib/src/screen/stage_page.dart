import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

import '../model/course.dart';
import '../repository/course_catalog.dart';
import '../cubit/learner_path.dart';
import '../widgets/path_scope.dart';
import '../model/practice_draft.dart';
import '../widgets/stage_practice.dart';
import '../utils/stage_work.dart';

class StagePage extends StatefulWidget {
  const StagePage({
    required this.email,
    required this.courseId,
    required this.stageId,
    required this.leadMentorId,
    required this.onBack,
    required this.onOpenStage,
    required this.onMeetLead,
    required this.onClosed,
    super.key,
  });

  final String email;
  final String courseId;
  final String stageId;
  final String leadMentorId;
  final VoidCallback onBack;
  final ValueChanged<String> onOpenStage;
  final VoidCallback onMeetLead;
  final ValueChanged<StageClose> onClosed;

  @override
  State<StagePage> createState() => _StagePageState();
}

class _StagePageState extends State<StagePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      final int index = stageIndex(widget.stageId);
      final LearnerPath path = PathScope.of(context);
      if (path.stageState(widget.email, widget.courseId, index) !=
          StageState.current) {
        return;
      }
      path.touch(widget.email, widget.courseId);
    });
  }

  void _advance(PracticeDraft? draft) {
    final LearnerPath path = PathScope.of(context);
    if (path.openIndex(widget.email, widget.courseId) !=
        stageIndex(widget.stageId)) {
      return;
    }
    final bool moved = path.advance(
      widget.email,
      widget.courseId,
      draft: draft,
    );
    if (!moved) {
      return;
    }
    final String? next = path.currentStageId(widget.email, widget.courseId);
    if (next != null) {
      widget.onOpenStage(next);
    }
  }

  void _close() {
    final LearnerPath path = PathScope.of(context);
    final PracticeDraft draft = path.draftOf(widget.email, widget.courseId);
    final StageClose? close = buildClose(
      widget.courseId,
      draft,
      leadMentorId: widget.leadMentorId,
    );
    if (close == null) {
      return;
    }
    final bool closed = path.closeStage(
      widget.email,
      widget.courseId,
      withNote: close.withNote,
    );
    if (closed) {
      widget.onClosed(close);
    }
  }

  @override
  Widget build(BuildContext context) {
    final Course? course = courseById(widget.courseId);
    final Stage? stage = stageById(widget.stageId);
    final int index = stage == null ? -1 : stageIndex(stage.id);
    final LearnerPath path = PathScope.of(context);
    final bool open =
        course != null &&
        path.isStageOpen(widget.email, widget.courseId, index);
    final StageState? state = course == null || index < 0
        ? null
        : path.stageState(widget.email, widget.courseId, index);
    return Column(
      children: [
        MentorTitleBar(title: stage?.title ?? 'Этап', onBack: widget.onBack),
        Expanded(
          child: course == null
              ? const Center(child: Text('Курс не найден'))
              : stage == null
              ? const Center(child: Text('Этап не найден'))
              : !open
              ? const Center(
                  child: Text('Этот этап откроется после предыдущего'),
                )
              : Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                      children: [
                        Text(
                          course.title,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 12),
                        MentorPanel(
                          child: _Body(
                            email: widget.email,
                            course: course,
                            stage: stage,
                            state: state ?? StageState.locked,
                            leadMentorId: widget.leadMentorId,
                            onAdvance: _advance,
                            onClose: _close,
                            onMeetLead: widget.onMeetLead,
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

class _Body extends StatelessWidget {
  const _Body({
    required this.email,
    required this.course,
    required this.stage,
    required this.state,
    required this.leadMentorId,
    required this.onAdvance,
    required this.onClose,
    required this.onMeetLead,
  });

  final String email;
  final Course course;
  final Stage stage;
  final StageState state;
  final String leadMentorId;
  final void Function(PracticeDraft? draft) onAdvance;
  final VoidCallback onClose;
  final VoidCallback onMeetLead;

  @override
  Widget build(BuildContext context) {
    final bool current = state == StageState.current;
    switch (stage.id) {
      case 'read':
        return _ReadBody(
          email: email,
          course: course,
          current: current,
          onAdvance: () => onAdvance(null),
        );
      case 'practice':
        if (!current) {
          return const Text(
            'Упражнение сделано',
            style: TextStyle(
              fontSize: 14,
              height: 1.2,
              color: MentorColors.ink,
            ),
          );
        }
        final LearnerPath path = PathScope.of(context);
        return StagePractice(
          courseId: course.id,
          initialSentence: _specFields(path, email).formulation,
          onAdvance: (PracticeDraft draft) => onAdvance(draft),
          onMeetLead: onMeetLead,
        );
      case 'submit':
        return _SubmitBody(
          email: email,
          course: course,
          current: current,
          leadMentorId: leadMentorId,
          onClose: onClose,
        );
      default:
        return const Text('Этап не найден');
    }
  }
}

SpecFields _specFields(LearnerPath path, String email) {
  return specFields(
    kindsDone: path.isCourseDone(email, kindsCourseId),
    writingDone: path.isCourseDone(email, writingCourseId),
    databasesDone: path.isCourseDone(email, databasesCourseId),
    integrationsDone: path.isCourseDone(email, integrationsCourseId),
    writingDraft: path.draftOf(email, writingCourseId),
  );
}

class _ReadBody extends StatelessWidget {
  const _ReadBody({
    required this.email,
    required this.course,
    required this.current,
    required this.onAdvance,
  });

  final String email;
  final Course course;
  final bool current;
  final VoidCallback onAdvance;

  @override
  Widget build(BuildContext context) {
    final SpecFields? fields = course.id == specCourseId
        ? _specFields(PathScope.of(context), email)
        : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          course.readText,
          style: const TextStyle(
            fontSize: 14,
            height: 1.2,
            color: MentorColors.ink,
          ),
        ),
        if (fields != null) ...[
          _Field(label: 'Вид требования', value: fields.kind),
          _Field(label: 'Формулировка', value: fields.formulation),
          _Field(label: 'Таблица', value: fields.table),
          _Field(label: 'Ручка', value: fields.endpoint),
        ],
        if (current) ...[
          const SizedBox(height: 16),
          MentorButton(
            key: const Key('stage-next'),
            label: 'Дальше',
            onPressed: onAdvance,
          ),
        ],
      ],
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 14, color: MentorColors.muted),
          ),
          const SizedBox(height: 4),
          Text(
            value.isEmpty ? '—' : value,
            style: const TextStyle(
              fontSize: 14,
              height: 1.2,
              fontWeight: FontWeight.w600,
              color: MentorColors.ink,
            ),
          ),
        ],
      ),
    );
  }
}

class _SubmitBody extends StatelessWidget {
  const _SubmitBody({
    required this.email,
    required this.course,
    required this.current,
    required this.leadMentorId,
    required this.onClose,
  });

  final String email;
  final Course course;
  final bool current;
  final String leadMentorId;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final LearnerPath path = PathScope.of(context);
    final PracticeDraft draft = path.draftOf(email, course.id);
    final StageClose? close = buildClose(
      course.id,
      draft,
      leadMentorId: leadMentorId,
    );
    final String reply = close?.curatorReply ?? '';
    final bool withNote = close?.withNote ?? false;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          close?.studentText ?? '',
          style: const TextStyle(
            fontSize: 14,
            height: 1.2,
            color: MentorColors.ink,
          ),
        ),
        const SizedBox(height: 16),
        if (current)
          MentorButton(
            key: const Key('stage-submit'),
            label: 'Сдать',
            onPressed: onClose,
          )
        else ...[
          Text(
            reply,
            style: const TextStyle(
              fontSize: 14,
              height: 1.2,
              fontWeight: FontWeight.w600,
              color: MentorColors.ink,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            withNote ? 'Сдано с замечанием' : 'Сдано',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: MentorColors.ink,
            ),
          ),
        ],
      ],
    );
  }
}
