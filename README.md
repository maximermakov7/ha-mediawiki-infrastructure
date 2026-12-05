**Отказоустойчивый кластер корпоративного сервиса MediaWiki**

Цель проекта: Развертывание отказоустойчивой инфраструктуры для корпоративной wiki-системы с балансировкой нагрузки, репликацией баз данных, централизованным мониторингом и автоматическим резервным копированием.

**1. Архитектура**
<img width="954" height="664" alt="image" src="https://github.com/user-attachments/assets/06a2b47c-fac9-411c-aebb-24294315dd57" />

**2. Компоненты:**
- Балансировка: Два сервера Nginx + KeepAlived (VIP 192.168.0.100, режим Master/Backup).
- Приложение: Два сервера MediaWiki (PHP-FPM + Nginx).
- База данных: PostgreSQL 14 (Primary/Standby, потоковая репликация).
- Мониторинг: Zabbix Server + Agents.

Дашборд Zabbix-сервера

<img width="974" height="509" alt="image" src="https://github.com/user-attachments/assets/1d9c1715-9000-4643-a1eb-b0b0cc9a249f" />

Вкладка "Проблем"

<img width="974" height="469" alt="image" src="https://github.com/user-attachments/assets/95a0368e-42da-4772-82b1-284561ffc5ae" />

Подключенные узлы

<img width="974" height="508" alt="image" src="https://github.com/user-attachments/assets/200421be-8832-41d2-9208-158c87d35417" />

- Бэкапы: Выделенный NFS-сервер (/srv/Backup), авто-монтирование через autofs.

<img width="974" height="308" alt="image" src="https://github.com/user-attachments/assets/42376223-48d2-4184-86b7-c30d632d4295" />


**3. Реализованные сценарии отказоустойчивости:**

В проекте проработаны и проверены следующие сценарии:
- Отказ основного балансировщика/сервера приложений: KeepAlived переводит VIP на резервный узел, Nginx перенаправляет трафик.
- Отказ основного сервера БД: Ручной промоушен резервного сервера (pg_promote), переключение LocalSettings.php на новый Primary.
- Восстановление БД из бэкапа.

**4. Стек технологий**
Ubuntu 22.04 Nginx KeepAlived PostgreSQL 14 MediaWiki Zabbix NFS Bash Cron

**📂 Структура репозитория**

/configs — конфигурационные файлы (Nginx, KeepAlived).

/scripts — скрипты резервного копирования.

/docs — полная техническая документация и архитектурная схема.

