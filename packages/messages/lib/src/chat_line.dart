class ChatLine {
  const ChatLine({required this.fromMentor, required this.text});

  final bool fromMentor;
  final String text;
}

const List<ChatLine> _irinaThread = [
  ChatLine(
    fromMentor: true,
    text:
        'Вы на пути «Системный аналитик». Ближайшая встреча в четверг в 18:00.',
  ),
  ChatLine(
    fromMentor: true,
    text: 'Тема встречи — «Где я на пути». Напишите, на каком курсе вы сейчас.',
  ),
];

List<ChatLine> threadFor(String mentorId) {
  switch (mentorId) {
    case 'irina':
      return _irinaThread;
    case 'maria':
      return const [
        ChatLine(
          fromMentor: true,
          text:
              'Я закрываю этапы курсов «Виды требований» и «Сбор требований».',
        ),
      ];
    case 'oleg':
      return const [
        ChatLine(
          fromMentor: true,
          text: 'Я закрываю этапы курсов «Описание требований» и «Итоговая спецификация».',
        ),
      ];
    case 'pavel':
      return const [
        ChatLine(
          fromMentor: true,
          text: 'Я закрываю этапы курсов «Базы данных» и «Интеграции».',
        ),
      ];
    default:
      return const [
        ChatLine(fromMentor: true, text: 'Напишите, с чем хотите разобраться.'),
      ];
  }
}
