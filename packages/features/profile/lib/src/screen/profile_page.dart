import 'package:auth/auth.dart';
import 'package:courses/courses.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final Account? account = SessionScope.of(context).current;
    final String name = account?.name ?? '';
    final String email = account?.email ?? '';
    final String place = PathScope.of(context).profileLine(email);
    final String initial = name.isEmpty ? '?' : name.substring(0, 1);
    return Column(
      children: [
        const MentorTitleBar(title: 'Профиль'),
        Expanded(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: MentorColors.ink,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 26,
                            backgroundColor: const Color(0xFFD9D9D9),
                            child: Text(
                              initial,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: MentorColors.ink,
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  email,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.white.withValues(alpha: 0.5),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    place,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.2,
                      color: MentorColors.ink,
                    ),
                  ),
                  const SizedBox(height: 16),
                  MentorButton(
                    label: 'Выйти',
                    kind: MentorButtonKind.secondary,
                    onPressed: () => SessionScope.of(context).signOut(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
