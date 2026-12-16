import '../model/course.dart';
import '../model/stage_material.dart';
import 'course_catalog.dart';

const List<StageMaterial> stageMaterials = [
  StageMaterial(
    courseId: kindsCourseId,
    stageId: 'read',
    body: '«Хочу заказы» на сайте магазина — это не одно требование. Бизнес-требование — зачем это бизнесу. Пользовательское — что нужно человеку. Функциональное — что делает система. Нефункциональное — ограничение: скорость, доступ, надёжность.',
  ),
  StageMaterial(
    courseId: kindsCourseId,
    stageId: 'practice',
    body: 'Шесть фраз про заказ в интернет-магазине. Каждую отнесите к одному виду. Фраза про цель бизнеса — бизнес. Про действие человека — пользовательское. Про то, что делает система — функциональное. Про скорость или доступ — ограничение, не функция. «Дальше» включается, когда размечены все шесть.',
  ),
  StageMaterial(
    courseId: kindsCourseId,
    stageId: 'submit',
    body: 'Раскладка уходит Марии Лебедевой, куратору этого курса. Она закрывает этап. Если виды перепутаны, этап всё равно закрывается, с замечанием. Соседние курсы от этой сдачи не меняются.',
  ),
  StageMaterial(
    courseId: elicitationCourseId,
    stageId: 'read',
    body: 'Требование к заказу появляется из чужих слов. На этом заказе три источника: заказчик — владелец магазина, пользователь — оператор, смежная система — доставка.',
  ),
  StageMaterial(
    courseId: elicitationCourseId,
    stageId: 'practice',
    body: 'Три реплики владельца магазина. Отметьте те, из которых получается требование. Симптом и настроение в постановку не кладут. В постановку идёт то, что магазин должен начать делать.',
  ),
  StageMaterial(
    courseId: elicitationCourseId,
    stageId: 'submit',
    body: 'Черновик читает Мария, куратор курса. Она закрывает этап и пишет, какую реплику брать в постановку, какую оставить контекстом и какую отбросить.',
  ),
  StageMaterial(
    courseId: writingCourseId,
    stageId: 'read',
    body: 'Собранное требование к заказу записывают без догадок. Шаблон user story: «Как <роль>, я хочу <действие>, чтобы <ценность>». Один критерий приёмки: «если / когда / тогда».',
  ),
  StageMaterial(
    courseId: writingCourseId,
    stageId: 'practice',
    body: 'Соберите историю заказа из роли, действия и ценности. Критерий уже задан: оплаченный заказ, кнопка «В доставку», трек-номер. Пустой слот дальше не пускает.',
  ),
  StageMaterial(
    courseId: writingCourseId,
    stageId: 'submit',
    body: 'Текст уходит Олегу Никитину, куратору курса. Он закрывает этап: история и критерий на месте, либо какой слот пустой.',
  ),
  StageMaterial(
    courseId: databasesCourseId,
    stageId: 'read',
    body: 'Заказ в магазине лежит в трёх таблицах: «Клиент», «Заказ», «Позиция заказа». У заказа есть свой ключ и ссылка на клиента. Нормальные формы здесь не нужны.',
  ),
  StageMaterial(
    courseId: databasesCourseId,
    stageId: 'practice',
    body: 'Вопрос этапа: какие заказы у клиента с id = 42. Нужен запрос, который читает заказы и оставляет строки этого клиента. Запрос без отбора и запрос к таблице клиентов на вопрос не отвечают.',
  ),
  StageMaterial(
    courseId: databasesCourseId,
    stageId: 'submit',
    body: 'Выбранный запрос уходит Павлу Орлову, куратору курса. Он закрывает этап и пишет, тот ли запрос выбран.',
  ),
  StageMaterial(
    courseId: integrationsCourseId,
    stageId: 'read',
    body: 'Магазин отдаёт оплаченный заказ в доставку одним вызовом. Вызывает магазин, принимает служба доставки. Метод POST /orders. Без полей order_id, address и items вызов не собрать.',
  ),
  StageMaterial(
    courseId: integrationsCourseId,
    stageId: 'practice',
    body: 'Отметьте поля, без которых доставка не примет заказ. Поле, которое службе доставки не нужно, в вызов не входит.',
  ),
  StageMaterial(
    courseId: integrationsCourseId,
    stageId: 'submit',
    body: 'Набор полей смотрит Павел, куратор курса. Он закрывает этап: подтверждает набор или называет пропущенное.',
  ),
  StageMaterial(
    courseId: specCourseId,
    stageId: 'read',
    body: 'Четыре заготовки по заказу складываются в одну страницу: вид требования, формулировка, таблица, ручка. Если курс, из которого берётся поле, уже сдан, на этапе стоит его текст. Иначе поле пустое.',
  ),
  StageMaterial(
    courseId: specCourseId,
    stageId: 'practice',
    body: 'Поправьте одну фразу постановки заказа. Кнопка «К встрече с Ириной» только открывает встречи и этот этап не закрывает. Встреча с ведущим — разговор о черновике, не зачёт.',
  ),
  StageMaterial(
    courseId: specCourseId,
    stageId: 'submit',
    body: 'Этап закрывает Олег, куратор курса. Реплика: черновик можно нести на встречу с Ириной. Ирина этап не закрывает. Сданным становится только этот курс.',
  ),
];

StageMaterial? materialFor(String courseId, String stageId) {
  for (final StageMaterial material in stageMaterials) {
    if (material.courseId == courseId && material.stageId == stageId) {
      return material;
    }
  }
  return null;
}

List<StageMaterial> materialsForCourse(String courseId) {
  final List<StageMaterial> found = [];
  for (final Stage stage in pathStages) {
    final StageMaterial? material = materialFor(courseId, stage.id);
    if (material != null) {
      found.add(material);
    }
  }
  return found;
}
