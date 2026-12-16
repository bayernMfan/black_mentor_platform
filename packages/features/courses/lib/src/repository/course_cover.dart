import 'course_catalog.dart';

String coverFor(String courseId) {
  switch (courseId) {
    case databasesCourseId:
      return 'assets/covers/db.jpg';
    case integrationsCourseId:
      return 'assets/covers/code.jpg';
    case writingCourseId:
    case specCourseId:
      return 'assets/covers/notes.jpg';
    default:
      return 'assets/covers/shop.jpg';
  }
}
