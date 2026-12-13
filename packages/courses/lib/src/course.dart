import 'package:material_ui/material_ui.dart';
import 'package:materials/materials.dart';

class Course {
  const Course({
    required this.id,
    required this.title,
    required this.summary,
    required this.swatch,
    required this.materials,
  });

  final String id;
  final String title;
  final String summary;
  final Color swatch;
  final List<LearningMaterial> materials;
}
