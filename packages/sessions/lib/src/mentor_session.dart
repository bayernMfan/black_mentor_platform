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
    when: 'четверг, 18:00',
    topic: 'Где я на пути',
    status: 'Скоро',
  ),
  MentorSession(
    mentorId: 'irina',
    when: 'Следующий вторник, 19:00',
    topic: 'Черновик спецификации',
    status: 'Запланирована',
  ),
  MentorSession(
    mentorId: 'irina',
    when: 'Прошлая среда, 18:00',
    topic: 'Старт пути',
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
