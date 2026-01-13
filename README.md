# Subscription App

Flutter приложение с системой подписок, онбордингом и главным экраном с контентом из API.

## Архитектура

Проект построен на принципах **Clean Architecture** с разделением на три основных слоя:

### 1. Domain Layer (`lib/domain/`)
**Слой бизнес-логики** - не зависит от внешних библиотек и фреймворков.

- **Models** - доменные модели:
  - `SubscriptionType` - enum с типами подписок и их свойствами
  - `Character` - модель персонажа из Rick and Morty API
  - `Episode` - модель эпизода из Rick and Morty API

- **Repositories** - абстрактные интерфейсы:
  - `SubscriptionRepository` - работа с подписками
  - `ContentRepository` - получение контента из API

### 2. Data Layer (`lib/data/`)
**Слой данных** - реализация репозиториев и работа с внешними источниками.

- **Repositories** - реализации интерфейсов:
  - `SubscriptionRepositoryImpl` - сохранение подписок через SharedPreferences
  - `ContentRepositoryImpl` - HTTP запросы к внешним API через Dio

### 3. Presentation Layer (`lib/presentation/`)
**Слой представления** - UI компоненты и экраны.

- **Screens**:
  - `SplashScreen` - экран загрузки с проверкой подписки
  - `OnboardingScreen` - онбординг (2 экрана)
  - `PaywallScreen` - экран выбора подписки
  - `HomeScreen` - главный экран с контентом из Rick and Morty API

### 4. Core Layer (`lib/core/`)
**Общие компоненты** приложения.

- **Router** (`app_router.dart`) - навигация через `go_router` с редиректами
- **DI** (`service_locator.dart`) - простой Service Locator для зависимостей
- **Network** (`dio_client.dart`) - настройка Dio клиента для сетевых запросов
- **Logger** (`talker_setup.dart`) - настройка Talker для логирования

## Структура проекта

```
lib/
├── core/
│   ├── di/
│   │   └── service_locator.dart      # Dependency Injection
│   ├── logger/
│   │   └── talker_setup.dart         # Настройка Talker
│   ├── network/
│   │   └── dio_client.dart           # Dio клиент с интерцепторами
│   └── router/
│       └── app_router.dart           # GoRouter конфигурация
├── data/
│   └── repositories/
│       ├── content_repository_impl.dart
│       └── subscription_repository_impl.dart
├── domain/
│   ├── models/
│   │   ├── character.dart
│   │   ├── episode.dart
│   │   └── subscription_type.dart
│   └── repositories/
│       ├── content_repository.dart
│       └── subscription_repository.dart
├── presentation/
│   └── screens/
│       ├── home_screen.dart
│       ├── onboarding_screen.dart
│       ├── paywall_screen.dart
│       └── splash_screen.dart
└── main.dart
```

## Навигация

Используется **go_router** для декларативной навигации:

- `/` - Splash экран с автоматическим редиректом
- `/onboarding` - Онбординг
- `/paywall` - Экран подписок
- `/home` - Главный экран

Роутер автоматически проверяет наличие подписки и перенаправляет пользователя:
- Если есть подписка → сразу на `/home`
- Если нет → на `/onboarding`

## Используемые API

- **Rick and Morty API** (`https://rickandmortyapi.com/api`) - данные о персонажах и эпизодах
  - `/character` - список персонажей с пагинацией
  - `/character/{id}` - информация о конкретном персонаже
  - `/episode/{id}` - информация об эпизоде

## Сетевой слой

### Dio
Используется **Dio** для HTTP запросов вместо стандартного `http` пакета:
- Более удобный API для работы с запросами
- Встроенная поддержка интерцепторов
- Автоматическая сериализация/десериализация
- Лучшая обработка ошибок

### Talker
**Talker** настроен для логирования всех сетевых запросов:
- Автоматическое логирование запросов и ответов
- Логирование заголовков и тела запросов
- Удобный вывод в консоль для отладки
- Интеграция через `talker_dio_logger` интерцептор

Все сетевые запросы автоматически логируются в консоль с полной информацией о:
- URL запроса
- Методе (GET, POST, etc.)
- Заголовках
- Теле запроса
- Статусе ответа
- Теле ответа
- Времени выполнения

## Зависимости

- `flutter` - SDK
- `go_router` - навигация
- `dio` - HTTP клиент для сетевых запросов
- `talker` - система логирования
- `talker_dio_logger` - интеграция Talker с Dio
- `shared_preferences` - локальное хранилище

## Запуск

```bash
flutter pub get
flutter run
```

При запуске приложения все сетевые запросы будут автоматически логироваться в консоль благодаря Talker.

## Что можно улучшить при большем времени

### 1. State Management
- Добавить **Riverpod** или **Bloc** для управления состоянием
- Убрать прямые вызовы репозиториев из UI
- Добавить Use Cases (интеракторы) между UI и репозиториями

### 2. Обработка ошибок
- Глобальная обработка ошибок через Dio interceptor
- Retry механизм для сетевых запросов
- Показ понятных сообщений об ошибках пользователю
- Обработка различных типов ошибок (сеть, таймаут, сервер)

### 3. Тестирование
- Unit тесты для репозиториев и моделей
- Widget тесты для экранов
- Integration тесты для основных сценариев
- Моки для Dio клиента

### 4. Кэширование
- Кэширование изображений (cached_network_image)
- Кэширование API ответов через Dio cache interceptor
- Offline режим с локальным хранилищем

### 5. Локализация
- Поддержка нескольких языков (flutter_localizations)
- Вынос всех строк в отдельные файлы

### 6. Аналитика и мониторинг
- Firebase Analytics / Mixpanel
- Crashlytics для отслеживания ошибок
- Performance мониторинг
- Интеграция Talker с удаленным логированием

### 7. Безопасность
- Шифрование данных подписки
- Certificate pinning для API через Dio
- Obfuscation кода

### 8. UI/UX улучшения
- Анимации переходов между экранами
- Skeleton loaders вместо простых индикаторов
- Более продуманный дизайн системы
- Pull-to-refresh на всех экранах со списками

### 9. Архитектурные улучшения
- Добавить слой Use Cases
- Реализовать Result/Either паттерн для обработки ошибок
- Добавить валидацию данных
- Добавить репозиторий для кэширования

### 10. CI/CD
- Автоматические тесты в CI
- Автоматическая сборка релизов
- Автоматическое обновление версий
