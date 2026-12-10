# 02 — ROADMAP И CHANGELOG

Статусы: [ ] не начато, [~] в работе, [x] готово.

## Фаза 0. Основа репозитория
- [x] Репозиторий `obscure-server` на GitHub, структура каталогов, LICENSE (MIT)
- [x] README (описание, схема, статус)
- [x] .gitignore, .env.example, pre-commit (gitleaks, ruff)
- [x] Файлы 00-10 в `docs/`
- [x] Issues и Milestones по фазам
**Готово, когда:** чистый клон проходит pre-commit, секретов в истории нет.

## Фаза 1. Воспроизводимый стенд
- [x] Vagrant: 3 хоста, 2 сети (+ attacker), проверено
- [x] Ansible-роль base (шаг 1)
- [~] Ansible-роль firewall (nftables, таблица `inet filter`; шаг 2), fail2ban, hardening, ssh
- [ ] `make up` / `make down` / `make reset`
**Готово, когда:** стенд поднимается одной командой с нуля.

## Фаза 2. Ядро (FastAPI)
- [ ] Каркас, конфигурация из env, Alembic
- [ ] Модели: Event, Agent, Host, Policy, ActionLog, AuditLog, User, Device
- [ ] Auth: ключи агентов, JWT, роли
- [ ] `POST /v1/events`, `GET /v1/events`, `GET /v1/hosts`
- [ ] Тесты (pytest), CI
**Готово, когда:** агент с ключом шлёт событие, без ключа получает 401.

## Фаза 3. Агент и обнаружение
- [ ] Каркас агента, регистрация, heartbeat
- [ ] Firewall Manager в агенте (таблица `inet security_monitor`, наборы blocked/allow)
- [ ] Детектор сканирования портов
- [ ] Детектор брутфорса (SSH/FTP/web)
- [ ] Honeypot (SSH, HTTP)
- [ ] Опционально: приём событий Suricata
- [ ] Сценарии атак в `attacks/` + автотесты
**Готово, когда:** каждый детектор срабатывает на свой сценарий и не срабатывает на нормальный трафик.

## Фаза 4. Движок реагирования
- [ ] Политики YAML, allowlist
- [ ] Режимы auto / confirm / dry-run
- [ ] Действия: quarantine, isolate, snapshot, restore
- [ ] Откат и аудит
**Готово, когда:** ложный алерт с адресом шлюза не приводит к блокировке.

## Фаза 5. Клиенты
- [ ] Android: настройки, QR-сопряжение, поиск ядра, FCM v1
- [ ] Android: dashboard, события, подтверждение действий, тёмная тема
- [ ] Веб-дашборд (минимум: события, хосты, карантин)

## Фаза 6. Релиз
- [ ] Документация, скриншоты, демо-видео
- [ ] CHANGELOG, тег `v0.1.0` (после фазы 3), `v1.0.0` (после фазы 5)

## CHANGELOG
- 2026-12-06: решено начать проект заново, ядро на FastAPI, создан набор файлов 00-10.
- 2026-12-10: решение по Firewall Management (N4): отдельная таблица `inet security_monitor`, наборы blocked_ipv4/blocked_ipv6, Firewall Manager в агенте. Начат шаг 2 Фазы 1 (роль firewall).
- 2026-12-06: Фаза 0 завершена, начата Фаза 1 (шаг 1: Vagrantfile и роль base).
- 2026-12-06: конфиги v1 выгружены в архив, старые VM удалены, подготовлен стартовый каркас репозитория.
- 2026-12-06: приняты решения D1-D8 (PostgreSQL, Vagrant+Ansible, Suricata, polling, nftables, MIT, obscure-server, удаление старых VM).
