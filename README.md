# PostgreSQL Logical Replication Demo

Две базы данных PostgreSQL 16 в Docker Compose с настроенной логической репликацией (`PUBLICATION` / `SUBSCRIPTION`), готовые к запуску в GitHub Codespaces.

## Структура

- `.devcontainer/devcontainer.json` — конфигурация Codespaces (`docker-in-docker`, порты `5432` и `5433`)
- `db-replication/docker-compose.yml` — контейнеры `pg-primary` (порт `5432`) и `pg-replica` (порт `5433`)
- `db-replication/init/primary/01-schema-and-pub.sql` — роль `replicator`, таблица `items`, начальные данные и публикация `app_pub`
- `db-replication/init/replica/01-schema-and-sub.sql` — таблица `items` и подписка `app_sub`
- `db-replication/verify.sh` — скрипт проверки репликации

## Запуск

```bash
cd db-replication
docker compose up -d
./verify.sh
```
