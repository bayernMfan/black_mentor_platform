import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../utils/mentor_colors.dart';

class ShellTab {
  const ShellTab({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

class ShellScaffold extends StatelessWidget {
  const ShellScaffold({
    required this.tabs,
    required this.selectedIndex,
    required this.onSelect,
    required this.child,
    super.key,
  });

  final List<ShellTab> tabs;
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MentorColors.background,
      body: child,
      bottomNavigationBar: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: DecoratedBox(
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: MentorColors.divider)),
            ),
            child: SafeArea(
              top: false,
              child: SizedBox(
                height: 49,
                child: Row(
                  children: [
                    for (var index = 0; index < tabs.length; index++)
                      _Tab(
                        label: tabs[index].label,
                        icon: tabs[index].icon,
                        selected: selectedIndex == index,
                        onTap: () => onSelect(index),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color color = selected ? MentorColors.activeTab : MentorColors.muted;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 24, color: color),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                letterSpacing: -0.24,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
