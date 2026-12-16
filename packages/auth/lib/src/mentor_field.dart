import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

class MentorField extends StatelessWidget {
  const MentorField({
    required this.controller,
    required this.hint,
    this.obscure = false,
    super.key,
  });

  final TextEditingController controller;
  final String hint;
  final bool obscure;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: MentorColors.hairline),
      ),
      child: SizedBox(
        height: 50,
        child: TextField(
          controller: controller,
          obscureText: obscure,
          textAlignVertical: TextAlignVertical.center,
          style: const TextStyle(fontSize: 17, height: 1, color: Colors.black),
          cursorColor: MentorColors.ink,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(fontSize: 17, color: MentorColors.muted),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
            isCollapsed: true,
          ),
        ),
      ),
    );
  }
}
