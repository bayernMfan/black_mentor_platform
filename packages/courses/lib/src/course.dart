class Stage {
  const Stage({required this.id, required this.title});

  final String id;
  final String title;
}

const List<Stage> pathStages = [
  Stage(id: 'read', title: 'Разобрать'),
  Stage(id: 'practice', title: 'Сделать'),
  Stage(id: 'submit', title: 'Сдать'),
];

Stage? stageById(String id) {
  for (final Stage stage in pathStages) {
    if (stage.id == id) {
      return stage;
    }
  }
  return null;
}

int stageIndex(String id) {
  for (var index = 0; index < pathStages.length; index++) {
    if (pathStages[index].id == id) {
      return index;
    }
  }
  return -1;
}

class Course {
  const Course({
    required this.id,
    required this.title,
    required this.summary,
    required this.curatorId,
    required this.readText,
  });

  final String id;
  final String title;
  final String summary;
  final String curatorId;
  final String readText;
}
