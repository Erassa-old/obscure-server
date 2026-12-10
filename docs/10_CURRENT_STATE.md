# 10 — CURRENT STATE

**Дата:** 2026-12-06
**Фаза:** 1 (воспроизводимый стенд), шаг 1.

## Решено
- Проект начинается заново как продукт, ядро на FastAPI, изменения идут на GitHub по мере готовности.
- Решения D1-D8 (см. 06): PostgreSQL (после SQLite), Vagrant+Ansible, свой детектор + Suricata, REST+polling, nftables, MIT, `obscure-server`.
- N1: VirtualBox как провайдер (по умолчанию).
- Ansible запускается внутри гостей (`ansible_local`), потому что хост на Windows.

## Сделано
- Фаза 0 завершена: репозиторий на GitHub, CI, pre-commit, Milestones и Issues.
- Конфиги v1 в архиве `v1-archive` вне репозитория, старые VM удалены.
- Подготовлен шаг 1 Фазы 1: `infra/vagrant/Vagrantfile`, `infra/ansible/` с ролью `base`, Makefile-цели.

## Не сделано
- Шаг 1 не проверен на машине: нужен `vagrant up` и проверка сетей.
- Роли firewall (nftables), fail2ban, hardening, ssh.
- Открытые вопросы N2-N7 из 06.

## Известные неизвестные
- Реальные имена интерфейсов в гостях (ожидается enp0s8 / enp0s9, проверяется командой `ip -br a`).
- Хватает ли оперативной памяти хоста на 3-4 VM по 1 ГБ.

## Следующие шаги
1. Установить Vagrant и VirtualBox, выполнить проверки шага 1 (см. `infra/README.md`).
2. Исправить `host_vars`, если имена интерфейсов отличаются.
3. PR `feat/lab-vagrant-base`, merge в main.
4. Шаг 2: роль firewall на nftables.
