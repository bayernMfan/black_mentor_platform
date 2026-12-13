class ChatLine {
  const ChatLine({required this.fromMentor, required this.text});

  final bool fromMentor;
  final String text;
}

const List<ChatLine> _irinaThread = [
  ChatLine(
    fromMentor: true,
    text: 'Пришлите один вопрос, с которым придёте на встречу.',
  ),
  ChatLine(
    fromMentor: false,
    text: 'Хочу понять, как поставить цель на неделю.',
  ),
  ChatLine(
    fromMentor: true,
    text: 'Запишите, что можно проверить в пятницу. Разберём это на созвоне.',
  ),
  ChatLine(
    fromMentor: false,
    text: 'Записала: показать черновик цели.',
  ),
];

List<ChatLine> threadFor(String mentorId) {
  if (mentorId == 'irina') {
    return _irinaThread;
  }
  return const [
    ChatLine(fromMentor: true, text: 'Напишите, с чем хотите разобраться.'),
  ];
}
