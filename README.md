# black_mentor_platform

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Тесты в том же изменении

Юнит-тесты и интеграционные тесты добавляет агент в том же изменении, которое приносит поведение. Отдельного git hook и webhook нет: хук не отличает новую возможность и пользовательский поток от мелкой правки.

Правило — `.cursor/rules/50-feature-tests.mdc`, оно применяется всегда. Агент добавляет тесты в том же изменении, если изменение делает хотя бы одно из этого:

- новая возможность или другой существенный кусок поведения — юнит-тесты на это поведение, в каталоге `test/` того пакета, где лежит модуль;
- пользовательский поток — интеграционный тест, который проходит этот поток, в `integration_test/` приложения.

Если изменение содержит и новое поведение, и поток, в том же изменении нужны оба вида тестов. Мелкий рефакторинг и багфикс новых тестов не требуют.

Прогон: `flutter test` для юнит-тестов и виджет-тестов. Потоки: `flutter test -d flutter-tester integration_test`. В репозитории нет desktop-раннера, а веб-устройство эти тесты не запускает.
