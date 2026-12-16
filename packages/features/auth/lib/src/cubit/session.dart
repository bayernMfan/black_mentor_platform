import 'package:flutter/foundation.dart';

import '../model/account.dart';

class Session extends ChangeNotifier {
  Session.seeded()
    : _accounts = {
        seedEmail: const Account(
          name: 'Анна Ковалёва',
          email: seedEmail,
          password: seedPassword,
        ),
      };

  static const String seedEmail = 'mentor@blackmentor.dev';
  static const String seedPassword = 'mentor';

  final Map<String, Account> _accounts;
  Account? _current;

  Account? get current => _current;

  bool signIn({required String email, required String password}) {
    final String key = email.trim();
    final Account? account = _accounts[key];
    if (key.isEmpty || password.isEmpty || account == null) {
      return false;
    }
    if (account.password != password) {
      return false;
    }
    _current = account;
    notifyListeners();
    return true;
  }

  String? register({
    required String name,
    required String email,
    required String password,
  }) {
    final String trimmedName = name.trim();
    final String key = email.trim();
    if (trimmedName.isEmpty || key.isEmpty || password.isEmpty) {
      return 'Заполните имя, почту и пароль';
    }
    if (_accounts.containsKey(key)) {
      return 'Такая почта уже есть';
    }
    final Account account = Account(
      name: trimmedName,
      email: key,
      password: password,
    );
    _accounts[key] = account;
    _current = account;
    notifyListeners();
    return null;
  }

  void signOut() {
    _current = null;
    notifyListeners();
  }
}
