import 'package:material_ui/material_ui.dart';

import '../utils/mentor_colors.dart';

enum MentorButtonKind { primary, secondary }

class MentorButton extends StatelessWidget {
  const MentorButton({
    required this.label,
    required this.onPressed,
    this.kind = MentorButtonKind.primary,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final MentorButtonKind kind;

  @override
  Widget build(BuildContext context) {
    final bool enabled = onPressed != null;
    final bool primary = kind == MentorButtonKind.primary;
    final Color foreground = primary ? Colors.white : MentorColors.ink;
    return Opacity(
      opacity: enabled ? 1 : 0.4,
      child: Material(
        color: primary ? MentorColors.ink : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: primary
              ? BorderSide.none
              : const BorderSide(color: MentorColors.ink),
        ),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(12),
          child: SizedBox(
            height: 50,
            width: double.infinity,
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 17,
                  height: 22 / 17,
                  fontWeight: FontWeight.w400,
                  letterSpacing: primary ? -0.4 : 0,
                  color: foreground,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
