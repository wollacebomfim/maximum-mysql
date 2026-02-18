#!/usr/bin/env bash
set -euo pipefail

CONTAINER="${MYSQL_CONTAINER:-msql}"
USER="${MYSQL_USER:-root}"
PASS="${MYSQL_PASSWORD:-root}"
DB="${MYSQL_DATABASE:-l2jdb}"
OUT="${MYSQL_BACKUP_PATH:-./backups/mysql/backup.sql}"

mkdir -p "$(dirname "$OUT")"

echo "Gerando dump do banco $DB a partir do container $CONTAINER..."

docker exec -i "$CONTAINER" \
  mysqldump -u"$USER" -p"$PASS" --databases "$DB" \
  --add-drop-database --single-transaction --routines --triggers \
  > "$OUT"

echo "Dump salvo em $OUT"
