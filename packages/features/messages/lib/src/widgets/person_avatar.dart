import 'package:material_ui/material_ui.dart';
import 'package:mentors/mentors.dart';
import 'package:shell/shell.dart';

import '../model/chat_line.dart';

class PersonAvatar extends StatelessWidget {
  const PersonAvatar({required this.personId, required this.radius, super.key});

  final String personId;
  final double radius;

  @override
  Widget build(BuildContext context) {
    if (personId == assistantId) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: MentorColors.ink,
        child: Icon(Icons.auto_awesome, size: radius, color: Colors.white),
      );
    }
    final String? asset = portraitFor(personId);
    final Mentor? mentor = mentorById(personId);
    final String initial = mentor == null || mentor.name.isEmpty
        ? '?'
        : mentor.name.substring(0, 1);
    return CircleAvatar(
      radius: radius,
      backgroundColor: const Color(0xFFD9D9D9),
      backgroundImage: asset == null
          ? null
          : AssetImage(asset, package: 'mentors'),
      child: asset == null
          ? Text(
              initial,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: MentorColors.ink,
              ),
            )
          : null,
    );
  }
}
