String? portraitFor(String mentorId) {
  switch (mentorId) {
    case 'irina':
      return 'assets/portraits/irina.jpg';
    case 'maria':
      return 'assets/portraits/maria.jpg';
    case 'oleg':
      return 'assets/portraits/oleg.jpg';
    case 'pavel':
      return 'assets/portraits/pavel.jpg';
    default:
      return null;
  }
}
