class PracticeDraft {
  const PracticeDraft({
    this.kinds = const {},
    this.kindsCorrect = false,
    this.pickedLines = const {},
    this.role = '',
    this.action = '',
    this.value = '',
    this.sqlIndex = -1,
    this.apiFields = const {},
    this.specSentence = '',
  });

  final Map<int, String> kinds;
  final bool kindsCorrect;
  final Set<int> pickedLines;
  final String role;
  final String action;
  final String value;
  final int sqlIndex;
  final Set<String> apiFields;
  final String specSentence;

  bool get storyComplete =>
      role.isNotEmpty && action.isNotEmpty && value.isNotEmpty;

  bool get storyCorrect =>
      role == 'оператор' &&
      action == 'отправить оплаченный заказ в доставку' &&
      value == 'чтобы не писать менеджеру письмо';
}

class StageClose {
  const StageClose({
    required this.curatorId,
    required this.studentText,
    required this.curatorReply,
    required this.withNote,
  });

  final String curatorId;
  final String studentText;
  final String curatorReply;
  final bool withNote;
}
