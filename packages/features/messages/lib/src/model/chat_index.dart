import 'package:mentors/mentors.dart';

import 'chat_line.dart';

List<String> chatIndex() {
  return [assistantId, for (final Mentor mentor in mentorCatalog) mentor.id];
}
