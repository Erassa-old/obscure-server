# 09 — REPO AND FILE INDEX

Обновляется по мере появления файлов. Колонка «статус»: план / есть.

```
obscure-server/
├─ core/                      план
│  ├─ app/{api,models,schemas,services,policies,db}/
│  ├─ alembic/
│  ├─ tests/
│  ├─ pyproject.toml
│  └─ Dockerfile
├─ agent/                     план
│  ├─ firewall/security_monitor.nft   есть (схема таблицы агента)
│  ├─ agent/{detectors,honeypot,executor}/
│  └─ tests/
├─ android/                   план
├─ infra/                     план
│  ├─ vagrant/Vagrantfile    есть
│  └─ ansible/               playbook.yml, group_vars, host_vars, roles/base, roles/firewall: есть;
│                            roles/{fail2ban,hardening,ssh,honeypot}: план
├─ attacks/                   план
│  ├─ port_scan.sh
│  ├─ ssh_bruteforce.sh
│  └─ web_probe.sh
├─ docs/                      файлы 00-10
├─ .github/workflows/ci.yml   план
├─ .pre-commit-config.yaml    план
├─ .env.example               план
├─ .gitignore                 план
├─ Makefile                   план
├─ CHANGELOG.md               план
├─ LICENSE                    план
└─ README.md                  план
```

## Индекс эндпоинтов
См. `04_ARCHITECTURE_AND_FLOWS.md`. После реализации сюда добавляются фактические пути и файлы-обработчики.

## Индекс тест-сценариев атак
| Сценарий | Скрипт | Ожидаемое событие |
|---|---|---|
| Сканирование портов | `attacks/port_scan.sh` | PORT_SCAN |
| Брутфорс SSH | `attacks/ssh_bruteforce.sh` | BRUTE_FORCE |
| Обращение к honeypot | `attacks/web_probe.sh` | HONEYPOT_HTTP |
