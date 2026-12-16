import 'package:flutter_test/flutter_test.dart';
import 'package:messages/messages.dart';

void main() {
  test('the assistant stays pinned above the mentors', () {
    final List<String> ids = chatIndex();
    expect(ids.first, assistantId);
    expect(ids, containsAll(['irina', 'maria', 'oleg', 'pavel']));
    expect(ids.length, 5);
  });

  test('replies follow the path and skip the old grid', () {
    expect(replyTo('где мой курс'), contains('Шесть курсов открыты сразу'));
    expect(replyTo('Материалы'), contains('вкладке «Материалы»'));
    expect(replyTo('кто ментор'), contains('Ирина Соколова'));
    expect(replyTo('привет'), contains('не выхожу в сеть'));
    expect(replyTo('курс'), isNot(contains('Первый разговор')));
    expect(replyTo('тест'), isNot(contains('Пробный тест')));
  });
}
