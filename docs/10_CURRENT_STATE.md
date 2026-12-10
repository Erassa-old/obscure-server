# 10 — CURRENT STATE

**Дата:** 2026-12-10
**Фаза:** 1 (воспроизводимый стенд), шаг 2: firewall.

## Решено
- Имена интерфейсов в гостях: `eth0` (NAT), `eth1`, `eth2` (образ bento использует классические имена, не `enp0sN`). Выяснено на практике: правила с `enp0s3` отрезали Vagrant SSH. Роль firewall теперь проверяет наличие интерфейсов до применения правил.
- Проект начат заново как продукт, ядро на FastAPI, изменения идут на GitHub через PR.
- Решения D1-D8 и N1 (VirtualBox), N4 (см. 06).
- Firewall: nftables. Системные правила (`inet filter`) ведёт Ansible, агент управляет только таблицей `inet security_monitor` (наборы `blocked_ipv4`, `blocked_ipv6`, плюс allowlist) через Firewall Manager.
- Ansible запускается внутри гостей (`ansible_local`), потому что хост на Windows.

## Сделано
- Фаза 0 завершена.
- Шаг 1 Фазы 1 проверен: 4 VM (core, server1, server2, attacker), две сети, роль `base`.
- Подготовлен шаг 2: роль `firewall` (таблица `inet filter`) и схема таблицы агента `agent/firewall/security_monitor.nft`.

## Не сделано
- Шаг 2 не проверен на стенде: `vagrant provision` и ручные проверки блокировок.
- Роли fail2ban, hardening, ssh.
- Открытые вопросы N2, N3, N5-N9 из 06.

## Известные неизвестные
- Нет.

## Следующие шаги
1. Применить шаг 2, выполнить проверки из `infra/README.md`.
2. PR `feat/lab-firewall-nftables`, merge в main.
3. Шаг 3: роль hardening (sysctl, limits, unattended-upgrades).
