import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

import '../widgets/mentor_field.dart';
import '../widgets/session_scope.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({required this.onRegister, super.key});

  final VoidCallback onRegister;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (_email.text.trim().isEmpty || _password.text.isEmpty) {
      setState(() => _error = 'Введите почту и пароль');
      return;
    }
    final bool ok = SessionScope.of(context)
        .signIn(email: _email.text, password: _password.text);
    if (!ok) {
      setState(() => _error = 'Неверная почта или пароль');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MentorColors.background,
      body: Column(
        children: [
          const MentorTitleBar(title: 'Вход'),
          Expanded(
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
                  children: [
                    MentorField(
                      key: const Key('login-email'),
                      controller: _email,
                      hint: 'Почта',
                    ),
                    const SizedBox(height: 12),
                    MentorField(
                      key: const Key('login-password'),
                      controller: _password,
                      hint: 'Пароль',
                      obscure: true,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'mentor@blackmentor.dev\nПароль: mentor',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.2,
                        color: MentorColors.muted,
                      ),
                    ),
                    if (_error != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        _error!,
                        style: const TextStyle(
                          fontSize: 14,
                          color: MentorColors.ink,
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    MentorButton(label: 'Войти', onPressed: _submit),
                    const SizedBox(height: 12),
                    MentorButton(
                      label: 'Создать аккаунт',
                      kind: MentorButtonKind.secondary,
                      onPressed: widget.onRegister,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
