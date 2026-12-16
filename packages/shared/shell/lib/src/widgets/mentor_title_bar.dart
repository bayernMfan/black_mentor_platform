import 'package:material_ui/material_ui.dart';

class MentorTitleBar extends StatelessWidget {
  const MentorTitleBar({
    required this.title,
    this.onBack,
    this.badge,
    super.key,
  });

  final String title;
  final VoidCallback? onBack;
  final Widget? badge;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.white,
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 44,
          child: Row(
            children: [
              SizedBox(
                width: 56,
                child: onBack == null
                    ? null
                    : IconButton(
                        onPressed: onBack,
                        icon: const Icon(Icons.chevron_left, size: 28),
                      ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (badge != null) ...[badge!, const SizedBox(width: 8)],
                    Flexible(
                      child: Text(
                        title,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 56),
            ],
          ),
        ),
      ),
    );
  }
}
