import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

import 'quiz_question.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({required this.onBack, super.key});

  final VoidCallback onBack;

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final List<int?> _answers = List<int?>.filled(practiceQuiz.length, null);
  int? _score;

  void _check() {
    var correct = 0;
    for (var index = 0; index < practiceQuiz.length; index++) {
      if (_answers[index] == practiceQuiz[index].correctIndex) {
        correct++;
      }
    }
    setState(() => _score = correct);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MentorTitleBar(title: 'Пробный тест', onBack: widget.onBack),
        Expanded(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                children: [
                  for (var index = 0; index < practiceQuiz.length; index++) ...[
                    MentorPanel(
                      child: RadioGroup<int>(
                        groupValue: _answers[index],
                        onChanged: (int? value) {
                          setState(() => _answers[index] = value);
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              practiceQuiz[index].prompt,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                                color: MentorColors.ink,
                              ),
                            ),
                            const SizedBox(height: 8),
                            for (
                              var option = 0;
                              option < practiceQuiz[index].options.length;
                              option++
                            )
                              RadioListTile<int>(
                                value: option,
                                contentPadding: EdgeInsets.zero,
                                title: Text(practiceQuiz[index].options[option]),
                              ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  MentorButton(label: 'Проверить', onPressed: _check),
                  if (_score != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      'Верно $_score из ${practiceQuiz.length}',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: MentorColors.ink,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
