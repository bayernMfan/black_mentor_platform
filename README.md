# black_mentor_platform

Платформа наставничества: человек учится по курсам вместе с наставником. Репозиторий [bayernMfan/black_mentor_platform](https://github.com/bayernMfan/black_mentor_platform) этот продукт ещё не содержит. На ветке `develop` лежит одно Flutter-приложение, и всё его поведение — счётчик из шаблона `flutter create`. На ветке `main` исходников приложения нет: там только лицензия и `.gitignore`.

Этого файла достаточно, чтобы понять замысел, границы и фактическое дерево. Где возможности нет в репозитории, ниже так и сказано. Выдуманных экранов, ролей и модулей здесь нет.

## Содержание

- [Что это](#что-это)
- [Для кого](#для-кого)
- [Роли](#роли)
- [Область продукта](#область-продукта)
- [Текущее состояние репозитория](#текущее-состояние-репозитория)
- [Архитектура](#архитектура)
- [Стек](#стек)
- [Как запустить](#как-запустить)
- [Как тестировать](#как-тестировать)
- [Структура репозитория](#структура-репозитория)
- [Соглашения](#соглашения)
- [Ветки](#ветки)
- [Как поддерживается README](#как-поддерживается-readme)
- [Текущий статус](#текущий-статус)
- [Лицензия](#лицензия)

## Что это

`black_mentor_platform` — приложение для наставничества и обучения по курсам. Это замысел продукта, под который открыт репозиторий. Как именно устроены курс и работа с наставником, ни один файл не описывает. Отдельного продуктового описания на GitHub нет: поле description пустое, topics нет, issues нет, каталога `docs/` нет.

Имя пакета в `pubspec.yaml` — `black_mentor_platform`. Описание пакета до сих пор шаблонное: `A new Flutter project.` Версия `1.0.0+1` — тоже из шаблона, она не означает готовность продукта. Пакет закрыт от публикации: `publish_to: none`.

То, что сегодня запускается, называется иначе, чем продукт:

| Место | Строка |
| --- | --- |
| `MaterialApp.title` в `lib/main.dart` | `Flutter Demo` |
| Заголовок `AppBar` | `Flutter Demo Home Page` |
| Текст на экране | `You have pushed the button this many times:` |
| Подсказка кнопки | `Increment` |
| Android `android:label` | `black_mentor_platform` |
| iOS `CFBundleDisplayName` | `Black Mentor Platform` |
| Web `<title>` и `manifest.json` `name` | `black_mentor_platform` |
| Web `description` и `pubspec.yaml` `description` | `A new Flutter project.` |

Пользовательский текст на экране английский. Русской локализации в проекте нет.

## Для кого

Продукт задуман для двух сторон наставничества: для человека, который учится по курсам, и для наставника, который его ведёт. Других аудиторий репозиторий не называет. Нет возраста, языка интерфейса как требования, организации, платного или бесплатного доступа, онбординга.

GitHub-репозиторий публичный. Это не описание аудитории продукта, а видимость кода.

## Роли

В замысле две стороны: наставник и тот, кто учится. Ролей приложения из этого не следует. В коде нет пользователя, аккаунта, сессии, прав и переключения роли. В `.cursor/rules` продуктовые роли тоже не заданы.

Отдельных ролей вроде администратора, автора курса или организации репозиторий не вводит. Пока их нельзя считать ни сделанными, ни запланированными: списка ролей нигде нет.

## Область продукта

В области замысла — наставничество и обучение по курсам.

В области кода — один экран. `MyHomePage` показывает число и увеличивает его на 1 по нажатию `FloatingActionButton`. Число живёт в памяти виджета. После полного перезапуска оно снова 0. Сеть не вызывается, данные никуда не пишутся.

Каталога функций, экранов и границ MVP в репозитории нет. Из дерева нельзя вывести курсы, уроки, прогресс, профиль наставника, запись на обучение, чат или оплату: таких модулей нет, и требования на них не записаны. Пока продукт в коде равен демо-счётчику.

## Текущее состояние репозитория

Рабочее дерево — ветка `develop`. История короткая, автор коммитов — Andrey Butuzov.

| Коммит | Когда (Europe/Moscow) | Что появилось |
| --- | --- | --- |
| `e8bc60a` `Initial commit` | 13 декабря 2026, 13:12 | Только `.gitignore` и `LICENSE`. Это вся ветка `main`. |
| `114ef5b` `init commit` | 13 декабря 2026, 13:28 | Проект Flutter: `lib/main.dart`, `test/widget_test.dart`, `pubspec.yaml`, платформы Android, iOS и Web, шаблонный `README.md`. |
| `b805abd` `add cursor rules` | 13 декабря 2026, 13:30 | `.cursor/rules/*.mdc` и файл `.DS_Store`. |

Продуктовых коммитов после шаблона нет.

Уже есть:

- Одно приложение Flutter с точкой входа `lib/main.dart`. Других файлов в `lib/` нет.
- Виджет-тест счётчика `test/widget_test.dart`.
- Платформы Android, iOS и Web. Список в `.metadata` совпадает с каталогами: `android`, `ios`, `web`.
- Правила для агентов в `.cursor/rules/`.
- Лицензия Apache 2.0.
- Файлы IntelliJ/Android Studio в `.idea/` и модули `black_mentor_platform.iml`, `android/black_mentor_platform_android.iml`. Run configuration `main.dart` запускает `$PROJECT_DIR$/lib/main.dart`.
- Стандартный `.gitignore` шаблона Flutter. В нём есть пути desktop-платформ, самих платформ в дереве нет.

Ещё не сделано и в дереве отсутствует:

- Курсы, наставники, ученики, роли, авторизация.
- Навигация кроме `MaterialApp.home`. Именованных маршрутов, deep link и роутера нет.
- Слой данных, модели, API, бэкенд, база, файлы окружения с секретами.
- Пакеты состояния (`provider`, `riverpod`, `bloc` и любые другие). В `pubspec.yaml` их нет.
- `melos.yaml`, каталог `packages/`, несколько pub-пакетов. Это не монорепозиторий, хотя правило `10-flutter-monorepo.mdc` говорит о микромодулях.
- `pubspec.lock`. Версии зависимостей с `^` репозиторий не фиксирует.
- FVM и `.fvmrc`. Версия Flutter не закреплена менеджером версий. Её видно только по revision в `.metadata`.
- `integration_test/`, golden-тесты, CI (каталога `.github/` нет).
- Локализация: нет `l10n.yaml`, нет arb-файлов, нет `flutter_localizations` в зависимостях.
- Свои assets и шрифты. Секции `assets` и `fonts` в `pubspec.yaml` закомментированы.
- Desktop-таргеты: каталогов `linux`, `macos`, `windows` нет.
- `Podfile` в `ios/`. Как машина разработчика подключает iOS-движок, отдельным файлом зависимостей не зафиксировано.

Служебное, что попало в git и к продукту не относится: `.DS_Store` в корне (коммит `b805abd`).

## Архитектура

Архитектура сейчас — один библиотечный файл и два виджета. Слоёв между ними нет.

`test/widget_test.dart` импортирует приложение как `package:black_mentor_platform/main.dart`. Публичные типы этого файла — `MyApp` и `MyHomePage`. Состояние `_MyHomePageState`, поле `_counter` и метод `_incrementCounter` приватные для библиотеки.

### Дерево виджетов

Точка входа:

```dart
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}
```

`MyApp` — `StatelessWidget`. Он строит `MaterialApp`:

- `title`: `Flutter Demo`
- `theme`: `ThemeData` с `colorScheme: .fromSeed(seedColor: Colors.deepPurple)`
- `home`: `const MyHomePage(title: 'Flutter Demo Home Page')`
- `darkTheme` не задан. Отдельной тёмной темы в коде нет.

`MyHomePage` — `StatefulWidget`. У него одно поле от родителя, `final String title`. `build` у состояния возвращает `Scaffold`:

- `AppBar` с фоном `Theme.of(context).colorScheme.inversePrimary` и заголовком `widget.title`
- `body`: `Center` → `Column` с `mainAxisAlignment: .center`, внутри два `Text`
- первый текст константный: `You have pushed the button this many times:`
- второй текст — `'$_counter'` со стилем `textTheme.headlineMedium`
- `FloatingActionButton`: `onPressed` → `_incrementCounter`, `tooltip` → `Increment`, иконка `Icons.add`

Запись `.fromSeed` и `.center` — dot shorthand Dart. Тип берётся из контекста: это `ColorScheme.fromSeed` и `MainAxisAlignment.center`. Ограничение SDK `^3.14.3` этот синтаксис допускает.

И `lib/main.dart`, и тест импортируют `package:material_ui/material_ui.dart`. Пакет `material_ui` — официальная библиотека Material. Раньше те же виджеты жили во Flutter SDK как `package:flutter/material.dart`; в этом репозитории исходники подключают уже отдельный пакет.

Комментарии в `lib/main.dart` — английский текст шаблона `flutter create` про hot reload и цвет `AppBar`. На поведение кроме пояснений они не влияют.

### Состояние и данные

Единственное состояние — `int _counter = 0` внутри `_MyHomePageState`. `_incrementCounter` вызывает `setState` и делает `_counter++`. Других полей, контроллеров и унаследованных моделей нет.

Состояние не сохраняется. Его не пишет диск, сеть или inherited widget выше `MyHomePage`. Hot reload оставляет `State` живым, поэтому счётчик при hot reload не обнуляется. Hot restart создаёт состояние заново, счётчик снова 0. Это поведение Flutter для `State`, и именно его описывают комментарии шаблона в `lib/main.dart`.

Навигатора с несколькими страницами нет. `Navigator` существует только как часть `MaterialApp` с одним `home`.

Платформенный код тонкий:

- Android: `android/app/src/main/kotlin/com/emilio/black_mentor_platform/MainActivity.kt` — класс `MainActivity` наследует `FlutterActivity` и ничего не добавляет.
- iOS: `ios/Runner/AppDelegate.swift` наследует `FlutterAppDelegate` и `FlutterImplicitEngineDelegate`. В `didInitializeImplicitFlutterEngine` вызывается `GeneratedPluginRegistrant.register`. `ios/Runner/SceneDelegate.swift` — пустой наследник `FlutterSceneDelegate`.
- Web: `web/index.html` подключает `flutter_bootstrap.js`. Своего JavaScript приложения нет.

### Чего в коде нет

- Репозиториев, use case, сервисов, DTO, `sealed class` для состояний экрана. Правило `10-flutter-monorepo.mdc` просит такие иерархии для конечных состояний, но в коде конечное состояние — один `int`.
- Обработки ошибок, загрузки, пустых состояний. Кнопку нельзя нажать «в никуда»: обработчик синхронный.
- Темы кроме одного `ColorScheme.fromSeed`. Токенов отступов нет. Экран — одна колонка по центру.
- Плагинов в `pubspec.yaml` кроме `material_ui` и `cupertino_icons`. `cupertino_icons` ни один Dart-файл не импортирует.

### Где правила шире кода

`.cursor/rules/10-flutter-monorepo.mdc` описывает микромодули, ациклический граф пакетов и Melos. Сейчас модуль один: сам пакет `black_mentor_platform`. Правило — планка для следующего кода, а не карта текущего дерева. Подробнее расхождение разобрано в [Соглашения](#соглашения).

## Стек

### Dart и Flutter

| | |
| --- | --- |
| Язык | Dart |
| Ограничение SDK | `sdk: ^3.14.3` в `pubspec.yaml` (Dart `>=3.14.3 <4.0.0`) |
| Фреймворк | Flutter, `project_type: app` |
| Канал и revision создания | stable, `493b58a7f990b9f69491a0116208c713946ece77` в `.metadata` |
| Релиз этого revision | Flutter 3.50.3, Dart 3.14.3, тег `3.50.3` от 10 декабря 2026 |

Revision в `.metadata` — версия, которой проект сгенерирован, а не файл, который Flutter читает при каждом запуске. Менеджера версий в репозитории нет. Для сборки нужен Flutter SDK, чей Dart удовлетворяет `^3.14.3`. Проект создан на Flutter 3.50.3 stable. Более новый SDK может подойти, пока Dart остаётся в этом диапазоне. Какой именно SDK стоит у разработчика, репозиторий не записывает.

`analysis_options.yaml` подключает `package:flutter_lints/flutter.yaml`. Свои правила в `linter.rules` не включены: строки `avoid_print` и `prefer_single_quotes` остались закомментированными примерами шаблона. Анализатор исключает `build/**`, `android/**`, `ios/**`, `web/**`.

Ключей `strict-casts`, `strict-inference`, `strict-raw-types` в файле нет. Правило `10-flutter-monorepo.mdc` требует эти проверки, конфигурация их пока не включает.

### Пакеты

Зависимости `pubspec.yaml`:

| Пакет | Ограничение | Зачем в дереве |
| --- | --- | --- |
| `flutter` | SDK | Фреймворк |
| `material_ui` | `^1.1.0` | Material. Импортируют `lib/main.dart` и `test/widget_test.dart` |
| `cupertino_icons` | `^1.0.8` | Объявлен шаблоном. В `lib/` и `test/` не используется |
| `flutter_test` | SDK, dev | Виджет-тест |
| `flutter_lints` | `^6.0.0`, dev | Набор линтов через `analysis_options.yaml` |

`uses-material-design: true`. Своих шрифтов и ассетов нет.

`^1.1.0` для `material_ui` означает `>=1.1.0 <2.0.0`. Без `pubspec.lock` конкретную версию выбирает `flutter pub get` в день установки. На 16 декабря 2026 последняя версия на pub.dev — 1.14.0. Репозиторий её не запирает. Издатель пакета — flutter.dev. Это библиотека Material, которую раньше импортировали как `package:flutter/material.dart`.

Других прямых зависимостей нет: ни HTTP-клиента, ни Firebase, ни Supabase, ни генераторов кода.

### Android

Каталог `android/`. Идентификатор приложения `com.emilio.black_mentor_platform` (`namespace` и `applicationId` в `android/app/build.gradle.kts`). Подпись release сейчас — debug-ключ: в `buildTypes.release` стоит `signingConfig = signingConfigs.getByName("debug")`, рядом комментарий шаблона, что свой signing config ещё не добавлен.

Версии из файлов Gradle, не из догадки:

| | Версия или значение |
| --- | --- |
| Android Gradle Plugin | 9.3.1 (`android/settings.gradle.kts`) |
| Kotlin Android plugin | 2.4.20 |
| Gradle wrapper | 9.5.0 (`android/gradle/wrapper/gradle-wrapper.properties`) |
| JVM | 17 (`sourceCompatibility`, `targetCompatibility`, `jvmTarget`) |
| `compileSdk`, `minSdk`, `targetSdk` | `flutter.compileSdkVersion`, `flutter.minSdkVersion`, `flutter.targetSdkVersion` |

Числа SDK в репозитории не продублированы: их подставляет Flutter SDK при сборке. `local.properties` в git не входит. Его создаёт Flutter, когда на машине есть SDK. Скрипты `gradlew` / `gradlew.bat` и `gradle-wrapper.jar` в gitignore. Сборку Android запускают командами Flutter, не прямым вызовом отсутствующего wrapper.

`MainActivity` не добавляет разрешений. `INTERNET` есть только в `android/app/src/debug/AndroidManifest.xml` и `android/app/src/profile/AndroidManifest.xml` — это разрешение шаблона для отладки и hot reload. В основном манифесте его нет. Само приложение запросов в сеть не делает.

Иконки и splash — файлы шаблона во `android/app/src/main/res/`.

### iOS

Каталог `ios/`. Bundle id приложения `com.emilio.blackMentorPlatform`. Bundle id тестов `com.emilio.blackMentorPlatform.RunnerTests`. Отображаемое имя `Black Mentor Platform`.

Из `ios/Runner.xcodeproj/project.pbxproj`:

| Настройка | Значение |
| --- | --- |
| Минимальная iOS | 15.0 (`IPHONEOS_DEPLOYMENT_TARGET`) |
| Устройства | iPhone и iPad (`TARGETED_DEVICE_FAMILY = 1,2`) |
| Swift | 5.0 |
| Подпись | Automatic, `DEVELOPMENT_TEAM = HM95M47KSS` |
| Bitcode | выключен |
| Конфигурации | Debug, Release, Profile |

Сборка на устройство использует эту команду разработчика Apple. Если её нет в аккаунте Xcode, подпись нужно сменить локально. Симулятор и устройство в репозитории не описаны отдельной инструкцией: стандартный путь — `flutter run` на macOS с Xcode.

`ios/RunnerTests/RunnerTests.swift` — пустой пример Swift Testing. Функция `testExample` ничего не проверяет. К Dart-тестам она не подключена.

`ios/Runner/Assets.xcassets/LaunchImage.imageset/README.md` — английская заметка шаблона о замене картинки launch screen. Картинки там стоковые.

Каталога `macos/` нет. iOS-проект не означает сборку под macOS.

### Web

Каталог `web/`. `manifest.json`: `display` = `standalone`, `orientation` = `portrait-primary`, `background_color` и `theme_color` = `#0175C2`. Это синий цвет шаблона Flutter. Он не равен seed `Colors.deepPurple` в `lib/main.dart`. Цвет PWA и цвет `ColorScheme` приложения заданы в разных местах и друг с другом не связаны.

`web/index.html` не задаёт viewport meta (строка закомментирована, как в шаблоне). Иконки — стандартные `web/icons/` и `web/favicon.png`.

## Как запустить

Нужен Flutter SDK с Dart `>=3.14.3`. Проект сгенерирован Flutter 3.50.3 stable. Android-сборка дополнительно хочет Android SDK. iOS-сборка хочет macOS и Xcode. Web-сборка хочет браузер, для отладки обычно Chrome. Desktop-таргетов в проекте нет, `flutter run -d macos` и аналоги без `flutter create --platforms` не к чему подключаться.

Из корня репозитория, на ветке `develop`:

```sh
flutter pub get
flutter devices
flutter run
```

`flutter run` без `-d` берёт устройство, которое выбрал Flutter. Явный выбор:

```sh
flutter run -d <id из flutter devices>
flutter run -d chrome
```

Полезные команды сессии `flutter run`: `r` — hot reload, `R` — hot restart, `q` — выход. После hot reload счётчик сохраняется. После hot restart он снова 0.

Сборка артефактов, когда понадобится стенд, а не отладка:

```sh
flutter build apk
flutter build web
flutter build ios
```

`flutter build apk` подпишет release debug-ключом, пока `signingConfig` в `android/app/build.gradle.kts` указывает на debug. Сборка iOS на устройство берёт команду `HM95M47KSS` из Xcode-проекта. Web-артефакт — `build/web`, этот каталог в gitignore.

Проверки без запуска UI:

```sh
flutter analyze
flutter test
```

`flutter analyze` смотрит Dart по `analysis_options.yaml` и не анализирует исключённые `android/`, `ios/`, `web/`.

Этот README команды не прогонял: в среде, где он написан, Flutter SDK не установлен. Ожидаемое поведение ниже снято с текста `lib/main.dart` и `test/widget_test.dart`.

## Как тестировать

Автотесты Dart — один файл, `test/widget_test.dart`. Имя теста: `Counter increments smoke test`.

Что он делает:

1. `tester.pumpWidget(const MyApp())`.
2. Ожидает один виджет с текстом `0` и ни одного с текстом `1`.
3. Нажимает `find.byIcon(Icons.add)` и делает `pump`.
4. Ожидает, что `0` исчез и появился один текст `1`.

Запуск всех тестов пакета:

```sh
flutter test
```

Один файл:

```sh
flutter test test/widget_test.dart
```

Тест смотрит только на цифры счётчика и иконку `Icons.add`. Заголовок, тему и другие виджеты он не трогает. Других пользовательских сценариев в приложении нет.

`ios/RunnerTests/RunnerTests.swift` из `flutter test` не запускается. Это пустой Swift-тест внутри Xcode-таргета `RunnerTests`.

Правило `30-testing-verification.mdc` требует перед заявлением, что правка работает, прогнать `dart analyze` и `flutter test` и смотреть полный вывод. CI, который делает это на каждый push, в репозитории нет. Golden-тестов и `integration_test` нет.

## Структура репозитория

Корень — один пакет Flutter. Пути, которые имеют значение для разработки:

| Путь | Что это |
| --- | --- |
| `lib/main.dart` | Всё приложение: `main`, `MyApp`, `MyHomePage` |
| `test/widget_test.dart` | Единственный Dart-тест, счётчик 0 → 1 |
| `pubspec.yaml` | Имя, версия `1.0.0+1`, SDK, зависимости |
| `analysis_options.yaml` | `flutter_lints`, исключения анализатора |
| `.metadata` | Тип `app`, revision Flutter, платформы android/ios/web |
| `.cursor/rules/` | Правила агентов. Список — в [Соглашения](#соглашения) |
| `android/` | Gradle-проект, `applicationId` `com.emilio.black_mentor_platform` |
| `ios/` | Xcode-проект Runner, bundle id `com.emilio.blackMentorPlatform` |
| `ios/RunnerTests/` | Пустой Swift-тест |
| `web/` | `index.html`, `manifest.json`, иконки шаблона |
| `.idea/` | Проект IDE, закоммичен |
| `README.md` | Этот файл |
| `LICENSE` | Apache 2.0 |
| `.gitignore` | Шаблонный ignore Flutter |

Каталогов `lib/features`, `lib/ui`, `lib/data`, `packages`, `integration_test`, `.github` нет. Пока файл называется `lib/main.dart`, правило `20-flutter-ui.mdc` на него само не садится: его globs ищут `*widget*`, `*screen*`, `*page*`, `*view*` и пути `ui/**`, `presentation/**`. Файл всё равно попадает под `00-core-principles.mdc`, `10-flutter-monorepo.mdc` (`**/*.dart`) и `40-readme.mdc`.

## Соглашения

Правила лежат в `.cursor/rules/*.mdc`. Они на английском. Ответ человеку по правилу `00-core-principles.mdc` — на русском; код, пути и общепринятые технические имена остаются на английском. Этот README по той же договорённости написан по-русски.

Правила говорят, как писать следующие изменения. Они не описывают модули, которых нет.

### Правила Cursor

| Файл | Когда попадает в контекст | О чём |
| --- | --- | --- |
| `00-core-principles.mdc` | всегда | Сначала смысл задачи. Упрощать: удалить важнее, чем добавить слой. Один источник правды. Сначала маленький сквозной кусок. Не выдавать догадку за проверенный факт. Ответ на русском, первым предложением суть, дальше короткие нумерованные пункты. |
| `10-flutter-monorepo.mdc` | `**/*.dart`, `**/pubspec.yaml`, `**/analysis_options.yaml`, `melos.yaml` | Микромодуль с одной обязанностью и маленьким публичным API. Граф зависимостей без циклов. Не плодить слои «на будущее». Ноль ошибок и предупреждений `dart analyze`. Строгие проверки типов. Конечные состояния — `sealed class` и полный `switch`. Не держать два способа сделать одно и то же. |
| `20-flutter-ui.mdc` | виджеты, экраны, `ui/**`, `presentation/**` | Один главный фокус на экран. Без лишнего текста. Одинаковые отступы и имена. Без overflow на телефоне, планшете и desktop. Кнопку на время долгой работы блокировать. UI проверять глазами или golden-тестом. |
| `30-testing-verification.mdc` | `**/*_test.dart`, `test/**`, `integration_test/**` | Не заявлять, что правка работает, без `dart analyze` и `flutter test`. Мало тестов, на поведение целиком. Прямо писать, что проверено, а что нет. |
| `40-readme.mdc` | всегда | Обновлять этот README в том же изменении, если меняются область продукта, возможности, архитектура, стек или запуск. Мелкий рефакторинг и багфикс README не требуют. |
| `90-deep-audit-mode.mdc` | когда начинают крупную задачу, аудит или явно просят отдалиться | Семь разделов первого ответа: замысел, пять решений, разрывы, пять вариантов, план упрощения, что проверено, пачка вопросов. Не для обычной мелкой правки. |

`melos.yaml` в glob правила 10 указан заранее. Файла в репозитории нет, Melos не подключён.

### Чем код пока не совпадает с правилами

Это не список работ. Это чтобы не принять правило за уже сделанное.

- Строгих флагов анализатора из правила 10 в `analysis_options.yaml` нет.
- Микромодулей, Melos и `sealed class` нет. Состояние экрана — `int`.
- Правило 20 просит токены, проверку на нескольких размерах и тишину в интерфейсе. Экран один, текст шаблонный английский, токенов нет, desktop-таргета нет.
- Правило 30 говорит прогонять анализ и тесты. Автоматического прогона в CI нет. Единственный тест — шаблонный счётчик.
- Правило 00 задаёт язык ответа агента: русский. К строкам на экране оно не относится. Пользователь приложения по-прежнему видит `Flutter Demo` и `You have pushed the button this many times:`.
- В `android/app/build.gradle.kts` остались TODO шаблона про свой application id и release-подпись. Идентификатор уже не `com.example`, но комментарий TODO на месте.

## Ветки

Ветка по умолчанию на GitHub — `main`. Приложения там нет.

| Ветка | Содержимое |
| --- | --- |
| `main` | `e8bc60a`: `.gitignore` и `LICENSE` |
| `develop` | Flutter-приложение и `.cursor/rules` |

Новую работу ответвляют от `develop`. Сборка из свежего клона `main` не получится: там нет `pubspec.yaml` и `lib/`.

Тегов и релизов GitHub нет. Включённых workflow нет.

## Как поддерживается README

README обновляет агент в том же изменении, которое меняет смысл проекта. Отдельного git hook и webhook нет: хук не отличает архитектурное изменение от мелкой правки.

Правило — `.cursor/rules/40-readme.mdc`, оно `alwaysApply`. Агент правит `README.md` в том же коммите, если коммит меняет хотя бы одно из этого:

- область продукта, аудиторию или роли;
- пользовательскую возможность: появилась, исчезла или стала вести себя иначе;
- архитектуру: структуру, границы модулей, навигацию, состояние, поток данных, границу с бэкендом;
- стек: язык, ограничение SDK, фреймворк, зависимость, на которой собрано приложение, целевую платформу;
- способ запуска и тестов: команды, нужный SDK, окружение, точку входа.

Мелкий рефакторинг и багфикс README не требуют. То же относится к форматированию, комментариям, тестам на уже описанное поведение и к поднятию версии зависимости, если от этого не меняется запуск и возможности приложения. Багфикс, который возвращает уже описанное поведение, README не меняет.

Если меняется раздел «Текущий статус», дату в нём ставят днём правки по Europe/Moscow. Пока картина кода та же, дату не трогают.

Текст README остаётся русским. Писать только то, что есть в репозитории. Если возможность не сделана, так и писать.

## Текущий статус

Дата: 16 декабря 2026 (Europe/Moscow).

Приложение — шаблонный счётчик Flutter. Замысел наставничества и курсов в коде не начат. Последние изменения самого приложения — коммиты `114ef5b` (проект) и `b805abd` (правила Cursor) от 13 декабря 2026. Отдельного бэкенда, ролей, курсов и навигации нет.

`flutter analyze` и `flutter test` при составлении этого раздела не запускались: Flutter SDK в той среде не был установлен. Что делает тест, видно из `test/widget_test.dart`, а не из прогона.

Ближайший источник правды по поведению экрана — `lib/main.dart`. Ближайший источник правды по тому, как писать следующий код, — `.cursor/rules/`, с оговоркой из раздела [Соглашения](#соглашения): правила шире текущего дерева.

## Лицензия

Apache License 2.0. Текст — в `LICENSE`.
