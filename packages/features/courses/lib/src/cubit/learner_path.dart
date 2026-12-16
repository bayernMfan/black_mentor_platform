import 'package:flutter/foundation.dart';

import '../model/course.dart';
import '../repository/course_catalog.dart';
import '../model/practice_draft.dart';

enum CourseStatus { fresh, going, done }

enum StageState { locked, current, passed, passedWithNote }

class LearnerPath extends ChangeNotifier {
  final Map<String, _AccountPath> _accounts = {};

  _AccountPath _of(String email) {
    return _accounts.putIfAbsent(email, _AccountPath.new);
  }

  String focusCourseId(String email) => _of(email).focusCourseId;

  int openIndex(String email, String courseId) {
    return _of(email).openIndex[courseId] ?? 0;
  }

  PracticeDraft draftOf(String email, String courseId) {
    return _of(email).drafts[courseId] ?? const PracticeDraft();
  }

  bool isCourseDone(String email, String courseId) {
    return openIndex(email, courseId) >= pathStages.length;
  }

  bool pathDone(String email) {
    for (final Course course in courseCatalog) {
      if (!isCourseDone(email, course.id)) {
        return false;
      }
    }
    return true;
  }

  CourseStatus courseStatus(String email, String courseId) {
    if (isCourseDone(email, courseId)) {
      return CourseStatus.done;
    }
    if (_of(email).started.contains(courseId)) {
      return CourseStatus.going;
    }
    return CourseStatus.fresh;
  }

  StageState stageState(String email, String courseId, int index) {
    final int open = openIndex(email, courseId);
    if (open >= pathStages.length) {
      if (index == pathStages.length - 1 &&
          _of(email).withNote.contains(courseId)) {
        return StageState.passedWithNote;
      }
      return StageState.passed;
    }
    if (index < open) {
      return StageState.passed;
    }
    if (index == open) {
      return StageState.current;
    }
    return StageState.locked;
  }

  bool isStageOpen(String email, String courseId, int index) {
    if (index < 0 || index >= pathStages.length) {
      return false;
    }
    final int open = openIndex(email, courseId);
    if (open >= pathStages.length) {
      return true;
    }
    return index <= open;
  }

  String? currentStageId(String email, String courseId) {
    final int open = openIndex(email, courseId);
    if (open < 0 || open >= pathStages.length) {
      return null;
    }
    return pathStages[open].id;
  }

  String courseLabel(String email, String courseId) {
    switch (courseStatus(email, courseId)) {
      case CourseStatus.fresh:
        return 'не начат';
      case CourseStatus.going:
        return 'в работе';
      case CourseStatus.done:
        return 'сдан';
    }
  }

  String stageLabel(String email, String courseId, int index) {
    switch (stageState(email, courseId, index)) {
      case StageState.locked:
        return 'закрыт';
      case StageState.current:
        return 'сейчас';
      case StageState.passed:
        return 'сдан';
      case StageState.passedWithNote:
        return 'сдан с замечанием';
    }
  }

  String profileLine(String email) {
    if (pathDone(email)) {
      return 'Системный аналитик · путь пройден';
    }
    final Course? course = courseById(focusCourseId(email));
    final int open = openIndex(email, course?.id ?? '');
    final String stageName = open >= 0 && open < pathStages.length
        ? pathStages[open].title.toLowerCase()
        : 'сдан';
    return 'Системный аналитик · сейчас: ${course?.title ?? ''}, $stageName';
  }

  void touch(String email, String courseId) {
    final _AccountPath account = _of(email);
    final bool changed =
        account.focusCourseId != courseId ||
        !account.started.contains(courseId);
    account.focusCourseId = courseId;
    account.started.add(courseId);
    if (changed) {
      notifyListeners();
    }
  }

  bool advance(String email, String courseId, {PracticeDraft? draft}) {
    final _AccountPath account = _of(email);
    final int open = account.openIndex[courseId] ?? 0;
    if (open >= pathStages.length - 1) {
      return false;
    }
    if (draft != null) {
      account.drafts[courseId] = draft;
    }
    account.openIndex[courseId] = open + 1;
    account.started.add(courseId);
    account.focusCourseId = courseId;
    notifyListeners();
    return true;
  }

  bool closeStage(String email, String courseId, {required bool withNote}) {
    final _AccountPath account = _of(email);
    final int open = account.openIndex[courseId] ?? 0;
    if (open != pathStages.length - 1) {
      return false;
    }
    account.openIndex[courseId] = pathStages.length;
    if (withNote) {
      account.withNote.add(courseId);
    }
    account.started.add(courseId);
    account.focusCourseId = courseId;
    notifyListeners();
    return true;
  }
}

class _AccountPath {
  _AccountPath() {
    focusCourseId = courseCatalog.first.id;
    started.add(focusCourseId);
  }

  late String focusCourseId;
  final Set<String> started = {};
  final Map<String, int> openIndex = {};
  final Map<String, PracticeDraft> drafts = {};
  final Set<String> withNote = {};
}
