import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

import '../repository/course_catalog.dart';
import '../model/practice_draft.dart';
import '../utils/stage_work.dart';

class StagePractice extends StatelessWidget {
  const StagePractice({
    required this.courseId,
    required this.initialSentence,
    required this.onAdvance,
    required this.onMeetLead,
    super.key,
  });

  final String courseId;
  final String initialSentence;
  final ValueChanged<PracticeDraft> onAdvance;
  final VoidCallback onMeetLead;

  @override
  Widget build(BuildContext context) {
    switch (courseId) {
      case kindsCourseId:
        return _KindsPractice(onAdvance: onAdvance);
      case elicitationCourseId:
        return _LinesPractice(onAdvance: onAdvance);
      case writingCourseId:
        return _StoryPractice(onAdvance: onAdvance);
      case databasesCourseId:
        return _SqlPractice(onAdvance: onAdvance);
      case integrationsCourseId:
        return _ApiPractice(onAdvance: onAdvance);
      case specCourseId:
        return _SpecPractice(
          initialSentence: initialSentence,
          onAdvance: onAdvance,
          onMeetLead: onMeetLead,
        );
      default:
        return const Text('Упражнение не найдено');
    }
  }
}

class _KindsPractice extends StatefulWidget {
  const _KindsPractice({required this.onAdvance});

  final ValueChanged<PracticeDraft> onAdvance;

  @override
  State<_KindsPractice> createState() => _KindsPracticeState();
}

class _KindsPracticeState extends State<_KindsPractice> {
  final Map<int, String> _chosen = {};
  int _checks = 0;
  bool _revealed = false;

  bool get _complete => _chosen.length == kindPhrases.length;

  bool get _correct {
    if (!_complete) {
      return false;
    }
    for (var index = 0; index < kindPhrases.length; index++) {
      if (_chosen[index] != kindPhrases[index].kindId) {
        return false;
      }
    }
    return true;
  }

  void _next() {
    if (!_complete) {
      return;
    }
    if (_correct) {
      widget.onAdvance(
        PracticeDraft(kinds: Map<int, String>.of(_chosen), kindsCorrect: true),
      );
      return;
    }
    if (_checks == 0) {
      setState(() => _checks = 1);
      return;
    }
    if (!_revealed) {
      setState(() => _revealed = true);
      return;
    }
    widget.onAdvance(
      PracticeDraft(kinds: Map<int, String>.of(_chosen), kindsCorrect: false),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var index = 0; index < kindPhrases.length; index++) ...[
          Text(
            kindPhrases[index].text,
            style: const TextStyle(
              fontSize: 14,
              height: 1.2,
              fontWeight: FontWeight.w500,
              color: MentorColors.ink,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final MapEntry<String, String> kind in kindLabels.entries)
                _Choice(
                  label: kind.value,
                  selected: _chosen[index] == kind.key,
                  onTap: () => setState(() => _chosen[index] = kind.key),
                ),
            ],
          ),
          if (_checks > 0 && _chosen[index] != kindPhrases[index].kindId) ...[
            const SizedBox(height: 8),
            Text(
              _revealed
                  ? 'Не сходится. Верно: ${kindLabels[kindPhrases[index].kindId]}'
                  : 'Не сходится',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: MentorColors.ink,
              ),
            ),
          ],
          const SizedBox(height: 16),
        ],
        MentorButton(
          key: const Key('stage-next'),
          label: 'Дальше',
          onPressed: _complete ? _next : null,
        ),
      ],
    );
  }
}

class _Choice extends StatelessWidget {
  const _Choice({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? MentorColors.ink : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: MentorColors.ink),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: selected ? Colors.white : MentorColors.ink,
            ),
          ),
        ),
      ),
    );
  }
}

class _LinesPractice extends StatefulWidget {
  const _LinesPractice({required this.onAdvance});

  final ValueChanged<PracticeDraft> onAdvance;

  @override
  State<_LinesPractice> createState() => _LinesPracticeState();
}

class _LinesPracticeState extends State<_LinesPractice> {
  final Set<int> _picked = {};

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Отметьте реплики, из которых получается требование.',
          style: TextStyle(fontSize: 14, height: 1.2, color: MentorColors.ink),
        ),
        const SizedBox(height: 8),
        for (var index = 0; index < elicitationLines.length; index++)
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: _picked.contains(index),
            onChanged: (bool? value) {
              setState(() {
                if (value ?? false) {
                  _picked.add(index);
                } else {
                  _picked.remove(index);
                }
              });
            },
            title: Text(elicitationLines[index]),
            controlAffinity: ListTileControlAffinity.leading,
          ),
        const SizedBox(height: 12),
        MentorButton(
          key: const Key('stage-next'),
          label: 'Дальше',
          onPressed: _picked.isEmpty
              ? null
              : () => widget.onAdvance(
                  PracticeDraft(pickedLines: Set<int>.of(_picked)),
                ),
        ),
      ],
    );
  }
}

class _StoryPractice extends StatefulWidget {
  const _StoryPractice({required this.onAdvance});

  final ValueChanged<PracticeDraft> onAdvance;

  @override
  State<_StoryPractice> createState() => _StoryPracticeState();
}

class _StoryPracticeState extends State<_StoryPractice> {
  String _role = '';
  String _action = '';
  String _value = '';

  bool get _ready =>
      _role.isNotEmpty && _action.isNotEmpty && _value.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Group(
          title: 'Роль',
          options: storyRoles,
          groupValue: _role,
          onChanged: (String value) => setState(() => _role = value),
        ),
        _Group(
          title: 'Действие',
          options: storyActions,
          groupValue: _action,
          onChanged: (String value) => setState(() => _action = value),
        ),
        _Group(
          title: 'Ценность',
          options: storyValues,
          groupValue: _value,
          onChanged: (String value) => setState(() => _value = value),
        ),
        const SizedBox(height: 8),
        const Text(
          storyCriterion,
          style: TextStyle(fontSize: 14, height: 1.2, color: MentorColors.ink),
        ),
        const SizedBox(height: 16),
        MentorButton(
          key: const Key('stage-next'),
          label: 'Дальше',
          onPressed: _ready
              ? () => widget.onAdvance(
                  PracticeDraft(role: _role, action: _action, value: _value),
                )
              : null,
        ),
      ],
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({
    required this.title,
    required this.options,
    required this.groupValue,
    required this.onChanged,
  });

  final String title;
  final List<String> options;
  final String groupValue;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: MentorColors.ink,
          ),
        ),
        RadioGroup<String>(
          groupValue: groupValue.isEmpty ? null : groupValue,
          onChanged: (String? value) {
            if (value != null) {
              onChanged(value);
            }
          },
          child: Column(
            children: [
              for (final String option in options)
                RadioListTile<String>(
                  value: option,
                  contentPadding: EdgeInsets.zero,
                  title: Text(option),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SqlPractice extends StatefulWidget {
  const _SqlPractice({required this.onAdvance});

  final ValueChanged<PracticeDraft> onAdvance;

  @override
  State<_SqlPractice> createState() => _SqlPracticeState();
}

class _SqlPracticeState extends State<_SqlPractice> {
  int? _index;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          sqlQuestion,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: MentorColors.ink,
          ),
        ),
        RadioGroup<int>(
          groupValue: _index,
          onChanged: (int? value) => setState(() => _index = value),
          child: Column(
            children: [
              for (var index = 0; index < sqlChoices.length; index++)
                RadioListTile<int>(
                  value: index,
                  contentPadding: EdgeInsets.zero,
                  title: Text(sqlChoices[index]),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        MentorButton(
          key: const Key('stage-next'),
          label: 'Дальше',
          onPressed: _index == null
              ? null
              : () => widget.onAdvance(PracticeDraft(sqlIndex: _index!)),
        ),
      ],
    );
  }
}

class _ApiPractice extends StatefulWidget {
  const _ApiPractice({required this.onAdvance});

  final ValueChanged<PracticeDraft> onAdvance;

  @override
  State<_ApiPractice> createState() => _ApiPracticeState();
}

class _ApiPracticeState extends State<_ApiPractice> {
  final Set<String> _fields = {};

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Отметьте обязательные поля POST /orders.',
          style: TextStyle(fontSize: 14, height: 1.2, color: MentorColors.ink),
        ),
        for (final String id in apiFieldIds)
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: _fields.contains(id),
            onChanged: (bool? value) {
              setState(() {
                if (value ?? false) {
                  _fields.add(id);
                } else {
                  _fields.remove(id);
                }
              });
            },
            title: Text(apiFieldLabels[id] ?? id),
            controlAffinity: ListTileControlAffinity.leading,
          ),
        const SizedBox(height: 12),
        MentorButton(
          key: const Key('stage-next'),
          label: 'Дальше',
          onPressed: _fields.isEmpty
              ? null
              : () => widget.onAdvance(
                  PracticeDraft(apiFields: Set<String>.of(_fields)),
                ),
        ),
      ],
    );
  }
}

class _SpecPractice extends StatefulWidget {
  const _SpecPractice({
    required this.initialSentence,
    required this.onAdvance,
    required this.onMeetLead,
  });

  final String initialSentence;
  final ValueChanged<PracticeDraft> onAdvance;
  final VoidCallback onMeetLead;

  @override
  State<_SpecPractice> createState() => _SpecPracticeState();
}

class _SpecPracticeState extends State<_SpecPractice> {
  late final TextEditingController _sentence = TextEditingController(
    text: widget.initialSentence,
  );

  @override
  void dispose() {
    _sentence.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool ready = _sentence.text.trim().isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Поправьте одну фразу постановки.',
          style: TextStyle(fontSize: 14, height: 1.2, color: MentorColors.ink),
        ),
        const SizedBox(height: 12),
        DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: MentorColors.hairline),
          ),
          child: TextField(
            key: const Key('spec-sentence'),
            controller: _sentence,
            minLines: 3,
            maxLines: 5,
            onChanged: (_) => setState(() {}),
            style: const TextStyle(
              fontSize: 14,
              height: 1.2,
              color: Colors.black,
            ),
            cursorColor: MentorColors.ink,
            decoration: const InputDecoration(
              hintText: 'Формулировка',
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(12),
            ),
          ),
        ),
        const SizedBox(height: 12),
        MentorButton(
          label: 'К встрече с Ириной',
          kind: MentorButtonKind.secondary,
          onPressed: widget.onMeetLead,
        ),
        const SizedBox(height: 8),
        MentorButton(
          key: const Key('stage-next'),
          label: 'Дальше',
          onPressed: ready
              ? () => widget.onAdvance(
                  PracticeDraft(specSentence: _sentence.text.trim()),
                )
              : null,
        ),
      ],
    );
  }
}
