import 'package:material_ui/material_ui.dart';
import 'package:mentors/mentors.dart';
import 'package:shell/shell.dart';

import 'chat_line.dart';

class MessagesPage extends StatefulWidget {
  const MessagesPage({required this.mentorId, required this.onBack, super.key});

  final String mentorId;
  final VoidCallback onBack;

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  late final List<ChatLine> _lines = List<ChatLine>.of(threadFor(widget.mentorId));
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
      _lines.add(ChatLine(fromMentor: false, text: text));
      _draft.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final Mentor? mentor = mentorById(widget.mentorId);
    return Column(
      children: [
        MentorTitleBar(title: mentor?.name ?? 'Переписка', onBack: widget.onBack),
        Expanded(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                children: [
                  for (final ChatLine line in _lines) ...[
                    Align(
                      alignment: line.fromMentor
                          ? Alignment.centerLeft
                          : Alignment.centerRight,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 280),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: line.fromMentor ? Colors.white : MentorColors.ink,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Text(
                              line.text,
                              style: TextStyle(
                                fontSize: 14,
                                height: 1.2,
                                color: line.fromMentor ? MentorColors.ink : Colors.white,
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
                          key: const Key('message-draft'),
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
    );
  }
}
