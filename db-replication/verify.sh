#!/usr/bin/env bash
set -euo pipefail

echo "=== Primary replication status ==="
docker exec pg-primary psql -U postgres -d app_db -c \
  "SELECT application_name, state, sync_state FROM pg_stat_replication;"

echo "=== Replica subscription status ==="
docker exec pg-replica psql -U postgres -d app_db -c \
  "SELECT subname, pid, latest_end_lsn, last_msg_receipt_time FROM pg_stat_subscription;"

TEST_NAME="sync-test-$(date +%s)"
echo "=== Inserting row on pg-primary: ${TEST_NAME} ==="
docker exec pg-primary psql -U postgres -d app_db -c \
  "INSERT INTO items (name) VALUES ('${TEST_NAME}') RETURNING id, name, created_at;"

sleep 2

echo "=== Reading rows from pg-replica ==="
docker exec pg-replica psql -U postgres -d app_db -c \
  "SELECT id, name, created_at FROM items ORDER BY id;"
