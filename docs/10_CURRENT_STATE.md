# 10 — CURRENT STATE

**Дата:** 2026-12-06
**Фаза:** 0 (основа репозитория), в работе.

## Решено
- Проект начинается заново как продукт, ядро на FastAPI, изменения идут на GitHub по мере готовности.
- Решения D1-D8 (см. 06): PostgreSQL (после SQLite), Vagrant+Ansible, свой детектор + Suricata, REST+polling, nftables, MIT, `obscure-server`, старые VM удалить.

## Сделано
- Набор файлов 00-10.
- Конфиги и скрипты v1 выгружены в архив `v1-archive` (вне репозитория), старые VM удалены.
- Подготовлен стартовый каркас репозитория: README, LICENSE, .gitignore, .env.example, pre-commit, CI, Makefile, шаблон PR, скрипт для Milestones и Issues.

## Не сделано
- Репозиторий `obscure-server` на GitHub не создан, первый коммит не сделан.
- `pre-commit autoupdate` не выполнен.
- Milestones и Issues не созданы.
- Открытые вопросы N1-N7 из 06 не решены (срочные: N6 и N7).

## Известные неизвестные
- Версия Android Studio и окружения на текущем ПК.

## Следующие шаги
1. Заменить имя в LICENSE (N7), решить N6.
2. Установить git, gh CLI, Python и pre-commit.
3. Первый коммит, `pre-commit autoupdate`, создание репозитория и пуш.
4. Запустить `scripts/bootstrap-github.ps1` (Milestones и Issues).
5. Начать Фазу 1: Vagrantfile и роли Ansible (решить N1).
