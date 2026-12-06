# 07 — CODE STYLE GUIDE

## Python
- Python 3.12, type hints везде, `ruff` (lint + format), `mypy` в базовом режиме.
- Async для ввода-вывода в ядре. Бизнес-логика в `services/`, а не в роутах.
- Структура ядра: `app/api`, `app/models`, `app/schemas`, `app/services`, `app/policies`, `app/db`, `tests/`.
- Конфигурация через `pydantic-settings`, значения из env.
- Тесты: `pytest`, у каждого эндпоинта минимум: успех, 401/403, невалидные данные.
- Исключения не глотаются молча: логировать и возвращать корректный код.

## Kotlin / Android
- MVVM, один ViewModel на экран, состояние через StateFlow.
- Сеть: Retrofit + OkHttp, базовый URL из настроек, не из констант.
- Токены только в EncryptedSharedPreferences.
- Стиль: ktlint.

## Git
- Ветки: `feat/...`, `fix/...`, `docs/...`, `chore/...`.
- Коммиты: Conventional Commits (`feat(core): add event ingestion endpoint`).
- Один логический шаг = один коммит. PR с описанием и чеклистом (тесты, changelog).
- Теги версий: `v0.1.0`, `v1.0.0`.

## Документация
- README: что это, схема, быстрый старт, статус.
- Каждый модуль с публичным API имеет короткое описание в `docs/`.
- Диаграммы: PlantUML или Mermaid в репозитории.

## Именование
- Python: `snake_case`, классы `PascalCase`, константы `UPPER_CASE`.
- Эндпоинты: существительные во множественном числе, версия в пути (`/v1/events`).
- Типы событий: `UPPER_SNAKE_CASE`.
