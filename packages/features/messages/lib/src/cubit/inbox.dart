import 'package:flutter/foundation.dart';

import '../model/chat_line.dart';

class Inbox extends ChangeNotifier {
  final Map<String, Map<String, List<ChatLine>>> _byAccount = {};

  List<ChatLine> lines(String email, String mentorId) {
    return List<ChatLine>.unmodifiable(_thread(email, mentorId));
  }

  void append(String email, String mentorId, ChatLine line) {
    _thread(email, mentorId).add(line);
    notifyListeners();
  }

  List<ChatLine> _thread(String email, String mentorId) {
    final Map<String, List<ChatLine>> account = _byAccount.putIfAbsent(
      email,
      () => {},
    );
    return account.putIfAbsent(
      mentorId,
      () => List<ChatLine>.of(threadFor(mentorId)),
    );
  }
}
