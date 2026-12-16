class MentorSession {
  const MentorSession({
    required this.mentorId,
    required this.when,
    required this.topic,
    required this.status,
  });

  final String mentorId;
  final String when;
  final String topic;
  final String status;
}

const List<MentorSession> sessionCatalog = [
  MentorSession(
    mentorId: 'irina',
    when: 'Четверг, 18:00',
    topic: 'Первый разговор',
    status: 'Скоро',
  ),
  MentorSession(
    mentorId: 'irina',
    when: 'Следующий вторник, 19:00',
    topic: 'Разбор цели на неделю',
    status: 'Запланирована',
  ),
  MentorSession(
    mentorId: 'irina',
    when: 'Прошлая среда, 18:00',
    topic: 'Знакомство',
    status: 'Прошла',
  ),
];

MentorSession? nextSessionFor(String mentorId) {
  for (final MentorSession session in sessionCatalog) {
    if (session.mentorId == mentorId && session.status != 'Прошла') {
      return session;
    }
  }
  return null;
}
