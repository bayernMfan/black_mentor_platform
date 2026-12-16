import 'package:material_ui/material_ui.dart';
import 'package:shell/shell.dart';

import 'learning_material.dart';

class MaterialsList extends StatelessWidget {
  const MaterialsList({required this.materials, super.key});

  final List<LearningMaterial> materials;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var index = 0; index < materials.length; index++)
          _Row(
            material: materials[index],
            showLine: index < materials.length - 1,
          ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.material, required this.showLine});

  final LearningMaterial material;
  final bool showLine;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: showLine
            ? const Border(bottom: BorderSide(color: MentorColors.rowLine, width: 0.5))
            : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              material.title,
              style: const TextStyle(
                fontSize: 14,
                height: 1.2,
                fontWeight: FontWeight.w500,
                color: MentorColors.ink,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              material.detail,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 14,
                height: 1.2,
                fontWeight: FontWeight.w700,
                color: MentorColors.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
