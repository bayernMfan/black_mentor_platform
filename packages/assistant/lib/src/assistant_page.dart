import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

import 'reply.dart';

class AssistantPage extends StatefulWidget {
  const AssistantPage({super.key});

  @override
  State<AssistantPage> createState() => _AssistantPageState();
}

class _AssistantPageState extends State<AssistantPage> {
  final List<AssistantLine> _lines = [
    const AssistantLine(
      fromUser: false,
      text: 'Я ассистент по курсу. Спросите про курс, тест или ментора.',
    ),
  ];
  final TextEditingController _draft = TextEditingController();

  @override
  void dispose() {
    _draft.dispose();
    super.dispose();
  }

  void _send() {
    final String text = _draft.text.trim();
    if (text.isEmpty) {
      return;
    }
    setState(() {
      _lines.add(AssistantLine(fromUser: true, text: text));
      _lines.add(AssistantLine(fromUser: false, text: replyTo(text)));
      _draft.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 24, 16, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Ассистент',
                style: TextStyle(
                  fontSize: 24,
                  height: 1.2,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          Expanded(
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                  children: [
                    for (final AssistantLine line in _lines) ...[
                      Align(
                        alignment: line.fromUser
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 300),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: line.fromUser ? MentorColors.ink : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Text(
                                line.text,
                                style: TextStyle(
                                  fontSize: 14,
                                  height: 1.2,
                                  color: line.fromUser ? Colors.white : MentorColors.ink,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ],
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: MentorColors.hairline),
                        ),
                        child: SizedBox(
                          height: 44,
                          child: TextField(
                            key: const Key('assistant-input'),
                            controller: _draft,
                            textAlignVertical: TextAlignVertical.center,
                            decoration: const InputDecoration(
                              hintText: 'Сообщение',
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(horizontal: 12),
                              isCollapsed: true,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    TextButton(onPressed: _send, child: const Text('Отправить')),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
