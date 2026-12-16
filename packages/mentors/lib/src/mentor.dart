class Mentor {
  const Mentor({
    required this.id,
    required this.name,
    required this.role,
    required this.lead,
  });

  final String id;
  final String name;
  final String role;
  final bool lead;
}

const List<Mentor> mentorCatalog = [
  Mentor(
    id: 'irina',
    name: 'Ирина Соколова',
    role: 'Ведущий ментор',
    lead: true,
  ),
  Mentor(id: 'maria', name: 'Мария Лебедева', role: 'Куратор', lead: false),
  Mentor(id: 'oleg', name: 'Олег Никитин', role: 'Куратор', lead: false),
  Mentor(id: 'pavel', name: 'Павел Орлов', role: 'Куратор', lead: false),
];

Mentor? mentorById(String id) {
  for (final Mentor mentor in mentorCatalog) {
    if (mentor.id == id) {
      return mentor;
    }
  }
  return null;
}

List<Mentor> curatorCatalog() {
  return [
    for (final Mentor mentor in mentorCatalog)
      if (!mentor.lead) mentor,
  ];
}
