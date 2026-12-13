class AssistantLine {
  const AssistantLine({required this.fromUser, required this.text});

  final bool fromUser;
  final String text;
}

String replyTo(String message) {
  final String text = message.toLowerCase();
  if (text.contains('курс')) {
    return 'Начните с курса «Первый разговор с ментором»: там один вопрос к встрече и шаблон повестки.';
  }
  if (text.contains('тест')) {
    return 'Пробный тест из трёх вопросов лежит на экране курса. Он считает ответы на этом устройстве.';
  }
  if (text.contains('ментор')) {
    return 'Ваша пара — Ирина Соколова. Ближайшая встреча в четверг в 18:00, тема «Первый разговор».';
  }
  return 'Спросите про курс, тест или ментора. Я отвечаю заготовками и не выхожу в сеть.';
}
