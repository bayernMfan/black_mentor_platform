import '../model/course.dart';
import '../repository/course_catalog.dart';
import '../model/practice_draft.dart';

class KindPhrase {
  const KindPhrase({required this.text, required this.kindId});

  final String text;
  final String kindId;
}

const Map<String, String> kindLabels = {
  'business': 'Бизнес',
  'user': 'Пользовательское',
  'functional': 'Функциональное',
  'nonfunctional': 'Нефункциональное',
};

const List<KindPhrase> kindPhrases = [
  KindPhrase(
    text: 'Выручка онлайн-заказов +15% за квартал',
    kindId: 'business',
  ),
  KindPhrase(
    text: 'Клиент оформляет заказ без звонка оператору',
    kindId: 'user',
  ),
  KindPhrase(text: 'Менеджер выгружает заказы за день', kindId: 'user'),
  KindPhrase(
    text: 'Система сохраняет заказ и показывает номер',
    kindId: 'functional',
  ),
  KindPhrase(
    text: 'Страница заказа открывается быстрее 2 секунд',
    kindId: 'nonfunctional',
  ),
  KindPhrase(
    text: 'Заказ видят только клиент и оператор его смены',
    kindId: 'nonfunctional',
  ),
];

const List<String> elicitationLines = [
  'Клиенты бросают корзину на оплате.',
  'Хочу, чтобы заказ уезжал в доставку сам, без письма менеджера.',
  'В прошлом квартале было тяжело.',
];

const int elicitationCorrect = 1;

const List<String> storyRoles = ['оператор', 'клиент', 'менеджер'];

const List<String> storyActions = [
  'отправить оплаченный заказ в доставку',
  'позвонить менеджеру',
  'удалить корзину',
];

const List<String> storyValues = [
  'чтобы не писать менеджеру письмо',
  'чтобы увидеть выручку',
  'чтобы сменить пароль',
];

const String storyCriterion =
    'Если заказ оплачен, когда оператор нажимает «В доставку», тогда заказ уходит в службу доставки и получает трек-номер.';

const List<String> sqlChoices = [
  'SELECT * FROM orders WHERE customer_id = 42',
  'SELECT * FROM orders',
  'SELECT * FROM customers',
];

const int sqlCorrect = 0;

const String sqlQuestion = 'Какие заказы у клиента с id = 42?';

const List<String> apiFieldIds = ['order_id', 'address', 'items', 'color'];

const Map<String, String> apiFieldLabels = {
  'order_id': 'order_id',
  'address': 'address',
  'items': 'items',
  'color': 'любимый цвет оператора',
};

const Set<String> apiRequired = {'order_id', 'address', 'items'};

class SpecFields {
  const SpecFields({
    required this.kind,
    required this.formulation,
    required this.table,
    required this.endpoint,
  });

  final String kind;
  final String formulation;
  final String table;
  final String endpoint;
}

SpecFields specFields({
  required bool kindsDone,
  required bool writingDone,
  required bool databasesDone,
  required bool integrationsDone,
  required PracticeDraft writingDraft,
}) {
  final String formulation = writingDone
      ? (writingDraft.storyComplete
            ? 'Как ${writingDraft.role}, я хочу ${writingDraft.action}, ${writingDraft.value}.'
            : 'Как оператор, я хочу отправить оплаченный заказ в доставку, чтобы не писать менеджеру письмо.')
      : '';
  return SpecFields(
    kind: kindsDone
        ? 'Функциональное — система сохраняет заказ и показывает номер'
        : '',
    formulation: formulation,
    table: databasesDone ? 'Клиент, Заказ, Позиция заказа' : '',
    endpoint: integrationsDone ? 'POST /orders' : '',
  );
}

StageClose? buildClose(
  String courseId,
  PracticeDraft draft, {
  required String leadMentorId,
}) {
  final Course? course = courseById(courseId);
  if (course == null || course.curatorId == leadMentorId) {
    return null;
  }
  switch (courseId) {
    case kindsCourseId:
      return _kindsClose(course.curatorId, draft);
    case elicitationCourseId:
      return _elicitationClose(course.curatorId, draft);
    case writingCourseId:
      return _writingClose(course.curatorId, draft);
    case databasesCourseId:
      return _sqlClose(course.curatorId, draft);
    case integrationsCourseId:
      return _apiClose(course.curatorId, draft);
    case specCourseId:
      return StageClose(
        curatorId: course.curatorId,
        studentText: draft.specSentence.trim().isEmpty
            ? 'Черновик постановки'
            : draft.specSentence.trim(),
        curatorReply: 'Черновик можно нести на встречу с Ириной.',
        withNote: false,
      );
    default:
      return null;
  }
}

StageClose _kindsClose(String curatorId, PracticeDraft draft) {
  final StringBuffer text = StringBuffer('Раскладка:');
  for (var index = 0; index < kindPhrases.length; index++) {
    final String? kindId = draft.kinds[index];
    final String label = kindLabels[kindId] ?? '—';
    text.write('\n${kindPhrases[index].text} — $label');
  }
  final bool clean =
      draft.kindsCorrect && draft.kinds.length == kindPhrases.length;
  return StageClose(
    curatorId: curatorId,
    studentText: text.toString(),
    curatorReply: clean
        ? 'Виды не перепутаны. Можно собирать требования у заказчика.'
        : 'Посмотрите ещё раз фразы про скорость и про доступ: это ограничения, не функции.',
    withNote: !clean,
  );
}

StageClose _elicitationClose(String curatorId, PracticeDraft draft) {
  final StringBuffer text = StringBuffer('Отмечено:');
  if (draft.pickedLines.isEmpty) {
    text.write('\nничего');
  } else {
    for (final int index in draft.pickedLines) {
      if (index >= 0 && index < elicitationLines.length) {
        text.write('\n${elicitationLines[index]}');
      }
    }
  }
  final bool clean =
      draft.pickedLines.length == 1 &&
      draft.pickedLines.contains(elicitationCorrect);
  return StageClose(
    curatorId: curatorId,
    studentText: text.toString(),
    curatorReply: 'В постановку берём только вторую реплику. Первую положите в контекст, третью отбросьте.',
    withNote: !clean,
  );
}

StageClose _writingClose(String curatorId, PracticeDraft draft) {
  final String story = draft.storyComplete
      ? 'Как ${draft.role}, я хочу ${draft.action}, ${draft.value}.'
      : 'История не собрана';
  final String missing = draft.role.isEmpty
      ? 'роль'
      : draft.action.isEmpty
      ? 'действие'
      : draft.value.isEmpty
      ? 'ценность'
      : '';
  final String reply = missing.isNotEmpty
      ? 'Пустой слот: $missing.'
      : draft.storyCorrect
      ? 'История и критерий на месте.'
      : 'История собрана не так. Сверьте роль, действие и ценность.';
  return StageClose(
    curatorId: curatorId,
    studentText: '$story\n$storyCriterion',
    curatorReply: reply,
    withNote: !draft.storyCorrect,
  );
}

StageClose _sqlClose(String curatorId, PracticeDraft draft) {
  final String query = draft.sqlIndex >= 0 && draft.sqlIndex < sqlChoices.length
      ? sqlChoices[draft.sqlIndex]
      : 'запрос не выбран';
  final bool clean = draft.sqlIndex == sqlCorrect;
  return StageClose(
    curatorId: curatorId,
    studentText: query,
    curatorReply: clean
        ? 'Запрос верный: он оставляет заказы клиента 42.'
        : 'Этот запрос не отбирает заказы клиента 42.',
    withNote: !clean,
  );
}

StageClose _apiClose(String curatorId, PracticeDraft draft) {
  final String listed = draft.apiFields.isEmpty
      ? 'поля не отмечены'
      : draft.apiFields.map((String id) => apiFieldLabels[id] ?? id).join(', ');
  final bool clean =
      draft.apiFields.length == apiRequired.length &&
      draft.apiFields.containsAll(apiRequired);
  String reply;
  if (clean) {
    reply = 'Обязательные поля: order_id, address, items.';
  } else if (draft.apiFields.contains('color') &&
      draft.apiFields.containsAll(apiRequired)) {
    reply = 'Лишнее поле уберите: любимый цвет оператора.';
  } else {
    final String missing = apiRequired
        .where((String id) => !draft.apiFields.contains(id))
        .join(', ');
    reply = missing.isEmpty
        ? 'Лишнее поле уберите: любимый цвет оператора.'
        : 'Не хватает поля $missing.';
  }
  return StageClose(
    curatorId: curatorId,
    studentText: listed,
    curatorReply: reply,
    withNote: !clean,
  );
}
