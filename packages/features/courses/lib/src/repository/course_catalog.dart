import '../model/course.dart';

const String kindsCourseId = 'requirements-kinds';
const String elicitationCourseId = 'requirements-elicitation';
const String writingCourseId = 'requirements-writing';
const String databasesCourseId = 'databases';
const String integrationsCourseId = 'integrations';
const String specCourseId = 'spec';

const List<Course> courseCatalog = [
  Course(
    id: kindsCourseId,
    title: 'Виды требований',
    summary: 'Одно и то же «хочу заказы» распадается на четыре вида. Путаница вида ломает постановку.',
    curatorId: 'maria',
    readText: 'Бизнес-требование — зачем это бизнесу. Пользовательское — что нужно человеку. Функциональное — что делает система. Нефункциональное — ограничение: скорость, доступ, надёжность.',
  ),
  Course(
    id: elicitationCourseId,
    title: 'Сбор требований',
    summary: 'Требование появляется из чужих слов, а не из головы аналитика.',
    curatorId: 'maria',
    readText: 'Три источника на заказе: заказчик (владелец магазина), пользователь (оператор), смежная система (доставка).',
  ),
  Course(
    id: writingCourseId,
    title: 'Описание требований',
    summary: 'Собранное требование записывается так, чтобы разработчик сделал его без догадок.',
    curatorId: 'oleg',
    readText: 'Шаблон user story: «Как <роль>, я хочу <действие>, чтобы <ценность>». Критерий приёмки пишется как «если / когда / тогда».',
  ),
  Course(
    id: databasesCourseId,
    title: 'Базы данных',
    summary: 'Аналитику нужно увидеть, какие данные хранит заказ, и проверить их одним запросом.',
    curatorId: 'pavel',
    readText: 'Три таблицы: «Клиент», «Заказ», «Позиция заказа». У заказа есть ключ и ссылка на клиента.',
  ),
  Course(
    id: integrationsCourseId,
    title: 'Интеграции',
    summary: 'Магазин отдаёт оплаченный заказ в доставку одним вызовом.',
    curatorId: 'pavel',
    readText: 'Магазин вызывает службу доставки. Метод POST /orders. Обязательные поля: order_id, address, items.',
  ),
  Course(
    id: specCourseId,
    title: 'Итоговая спецификация',
    summary: 'Четыре уже сделанные заготовки складываются в одну страницу постановки.',
    curatorId: 'oleg',
    readText: 'Страница постановки складывается из четырёх полей: вид требования, формулировка, таблица, ручка.',
  ),
];

Course? courseById(String id) {
  for (final Course course in courseCatalog) {
    if (course.id == id) {
      return course;
    }
  }
  return null;
}

List<Course> coursesClosedBy(String mentorId) {
  return [
    for (final Course course in courseCatalog)
      if (course.curatorId == mentorId) course,
  ];
}
