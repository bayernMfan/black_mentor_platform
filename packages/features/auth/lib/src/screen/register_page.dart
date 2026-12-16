import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

import '../widgets/mentor_field.dart';
import '../widgets/session_scope.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({required this.onSignIn, super.key});

  final VoidCallback onSignIn;

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    final String? error = SessionScope.of(context).register(
      name: _name.text,
      email: _email.text,
      password: _password.text,
    );
    if (error != null) {
      setState(() => _error = error);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MentorColors.background,
      body: Column(
        children: [
          MentorTitleBar(title: 'Регистрация', onBack: widget.onSignIn),
          Expanded(
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
                  children: [
                    MentorField(controller: _name, hint: 'Имя'),
                    const SizedBox(height: 12),
                    MentorField(
                      key: const Key('register-email'),
                      controller: _email,
                      hint: 'Почта',
                    ),
                    const SizedBox(height: 12),
                    MentorField(
                      key: const Key('register-password'),
                      controller: _password,
                      hint: 'Пароль',
                      obscure: true,
                    ),
                    if (_error != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        _error!,
                        style: const TextStyle(fontSize: 14, color: MentorColors.ink),
                      ),
                    ],
                    const SizedBox(height: 16),
                    MentorButton(label: 'Зарегистрироваться', onPressed: _submit),
                    const SizedBox(height: 12),
                    MentorButton(
                      label: 'Уже есть аккаунт',
                      kind: MentorButtonKind.secondary,
                      onPressed: widget.onSignIn,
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
