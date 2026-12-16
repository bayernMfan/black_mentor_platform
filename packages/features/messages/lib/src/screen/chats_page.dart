import 'package:material_ui/material_ui.dart';
import 'package:mentors/mentors.dart';
import 'package:shell/shell.dart';

import '../cubit/inbox.dart';
import '../model/chat_index.dart';
import '../model/chat_line.dart';
import '../widgets/inbox_scope.dart';
import '../widgets/person_avatar.dart';

class ChatsPage extends StatelessWidget {
  const ChatsPage({required this.email, required this.onOpen, super.key});

  final String email;
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final Inbox inbox = InboxScope.of(context);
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
                'Чаты',
                style: TextStyle(
                  fontSize: 24,
                  height: 1.2,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Переписка с ассистентом и людьми пути. Ассистент закреплён сверху.',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.2,
                  color: MentorColors.ink,
                ),
              ),
              const SizedBox(height: 16),
              for (final String id in chatIndex()) ...[
                _ChatRow(
                  personId: id,
                  pinned: id == assistantId,
                  preview: _preview(inbox, id),
                  onTap: () => onOpen(id),
                ),
                const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _preview(Inbox inbox, String id) {
    final List<ChatLine> lines = inbox.lines(email, id);
    if (lines.isEmpty) {
      return '';
    }
    return lines.last.text;
  }
}

class _ChatRow extends StatelessWidget {
  const _ChatRow({
    required this.personId,
    required this.pinned,
    required this.preview,
    required this.onTap,
  });

  final String personId;
  final bool pinned;
  final String preview;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool assistant = personId == assistantId;
    final Mentor? mentor = mentorById(personId);
    final String title = assistant
        ? 'Ассистент'
        : (mentor?.name ?? 'Переписка');
    final String role = assistant ? 'Закреплено' : (mentor?.role ?? '');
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
          key: Key('chat-$personId'),
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Hero(
                  tag: 'person-$personId',
                  child: PersonAvatar(personId: personId, radius: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 17,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          if (pinned) ...[
                            const SizedBox(width: 6),
                            const Icon(
                              Icons.push_pin,
                              size: 16,
                              color: MentorColors.ink,
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        role,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 1.2,
                          color: MentorColors.muted,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        preview,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.2,
                          color: MentorColors.ink,
                        ),
                      ),
                    ],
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
