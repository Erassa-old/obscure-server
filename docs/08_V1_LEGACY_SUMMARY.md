# 08 — V1 LEGACY SUMMARY (что было в первой версии)

## Что было
- VirtualBox, 3 VM Ubuntu Server, две сети (клиентская 192.168.100.0/24 и защищённая 192.168.200.0/24).
- Server1: vsftpd, Flask-портал с регистрацией и ролями (admin/moderator/user/guest, 7 прав), SQLite, синхронизация на Server2.
- Server2: резервная БД и бэкапы.
- SecurityServer: Flask API (порт 5001), карантин через iptables, изоляция интерфейса, очистка и восстановление данных по SSH.
- Защита: iptables, защита от OWASP Top 10 в портале, honeypot (SSH 2222, FTP 2121, web-ловушки), fail2ban, port knocking, Snort, AIDE, sysctl, health check и отчёты.
- Android: Kotlin + Compose, Dashboard и Events, управление карантином, FCM.
- Результат: работало end-to-end, документация на русском.

## Что переносим в v2
- Топология двух сетей и принцип сегментации.
- iptables/fail2ban/hardening как Ansible-роли.
- Идея honeypot и типы ловушек.
- Модель ролей и прав.
- Структура Android-экранов и MVVM.
- Документация как основа для `docs/`.

## Что НЕ переносим
- Flask API без аутентификации, захардкоженные токены и IP.
- Legacy FCM Server Key.
- SHA-256 без соли.
- Автокарантин без allowlist.
- Очистка через `DELETE FROM users`.
- Ручную настройку серверов.
- SSH-управление хостами с ядра.
- Snort 2.
