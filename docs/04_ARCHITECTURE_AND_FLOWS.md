# 04 — ARCHITECTURE AND FLOWS

## Топология стенда
- Клиентская сеть `192.168.100.0/24`: Server1 (.10), Server2 (.20), клиенты/атакующий (.100+).
- Управляющая сеть `192.168.200.0/24`: Core (.1), Server1 (.10), Server2 (.20).
- Атакующий не имеет маршрута в управляющую сеть.

## Поток 1: обнаружение
1. Агент детектирует паттерн (например, >10 портов за 60 с с одного IP).
2. Агент формирует Event, подписывает ключом агента, шлёт `POST /v1/events` по HTTPS.
3. Ядро проверяет ключ и схему, сохраняет событие.
4. Policy Engine подбирает политику.

## Поток 2: реагирование
1. Policy Engine проверяет allowlist.
2. Режим `auto`: создаёт Action. Режим `confirm`: создаёт Action со статусом PENDING и шлёт push. Режим `dry-run`: только записывает, что было бы сделано.
3. Агент забирает Action из очереди (`GET /v1/agents/me/actions`), исполняет whitelisted-команду, отчитывается о результате.
4. Всё пишется в audit log.

## Поток 3: администратор
1. Телефон получает push (FCM v1).
2. Приложение запрашивает детали, админ подтверждает или отклоняет Action.
3. Решение пишется в audit log с id пользователя.

## Модель события (черновик контракта)
```json
{
  "id": "uuid",
  "ts": "2026-12-06T12:00:00Z",
  "agent_id": "uuid",
  "type": "PORT_SCAN | BRUTE_FORCE | HONEYPOT_SSH | HONEYPOT_HTTP | WEB_ATTACK | AGENT_HEALTH",
  "severity": "low | medium | high | critical",
  "source_ip": "192.168.100.100",
  "target_host": "server1",
  "details": {"ports": [22, 80, 443], "window_s": 60}
}
```

## Действия (Action)
`QUARANTINE_IP`, `RELEASE_IP`, `ISOLATE_HOST`, `RESTORE_HOST`, `SNAPSHOT_DATA`, `RESTORE_DATA`.
Статусы: `PENDING`, `APPROVED`, `REJECTED`, `RUNNING`, `DONE`, `FAILED`, `DRY_RUN`.

## Аутентификация
| Субъект | Механизм |
|---|---|
| Агент | `X-Agent-Key`, в БД хранится только хеш |
| Админ (web/Android) | JWT access + refresh, роли admin/operator/viewer |
| Сопряжение телефона | одноразовый код из QR, обмен на токен устройства |
| Транспорт | HTTPS (собственный CA в стенде) |

## Firewall Manager и nftables
Принцип: агент управляет исключительно собственными правилами и не изменяет системные правила firewall.

| Таблица | Кто владеет | Содержимое |
|---|---|---|
| `inet filter` | Ansible (роль `firewall`) | базовая политика хоста: drop по умолчанию, разрешённые сервисы |
| `inet security_monitor` | агент (Firewall Manager) | динамические блокировки и allowlist |

Таблица `inet security_monitor`:
- наборы `blocked_ipv4`, `blocked_ipv6` (флаг `timeout`: карантин истекает сам);
- наборы `allow_ipv4`, `allow_ipv6` (флаг `interval`: допускаются подсети, например mgmt-net);
- цепочка `input` на хуке с приоритетом -10, то есть раньше `inet filter`: сначала accept для allowlist, затем drop для blocked.

Важные детали:
- `accept` в этой таблице не пропускает пакет в обход `inet filter`: allowlist означает только «этот адрес эта таблица не блокирует».
- Применять базовые правила нужно через `systemctl reload nftables`. `restart` выполняет `flush ruleset` и стирает таблицу агента.
- Блокировки не переживают перезагрузку хоста сами по себе: при старте агент заново запрашивает активные карантины у ядра.

## Эндпоинты (план, префикс `/v1`)
- `POST /events`, `GET /events`, `GET /events/{id}`
- `GET /hosts`, `GET /quarantine`
- `GET /agents/me/actions`, `POST /agents/me/actions/{id}/result`
- `POST /actions/{id}/approve`, `POST /actions/{id}/reject`
- `POST /auth/login`, `POST /auth/refresh`, `POST /pair`, `POST /devices/fcm-token`
- `GET /policies`, `PUT /policies`
- `GET /health` (без авторизации)
