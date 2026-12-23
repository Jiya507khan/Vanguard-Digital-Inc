#!/usr/bin/env bash
set -euo pipefail
: "${DB_CONTAINER:=vanguard-digital-sis-rfp-db-1}"
: "${DB_NAME:=vanguard_sis}"
: "${DB_USER:=sis_app}"
: "${BACKUP_DIR:=./backups}"
mkdir -p "$BACKUP_DIR"
stamp="$(date -u +%Y%m%dT%H%M%SZ)"
docker exec "$DB_CONTAINER" sh -c 'exec mysqldump -u"$MYSQL_USER" -p"$MYSQL_PASSWORD" "$MYSQL_DATABASE"' > "$BACKUP_DIR/${DB_NAME}-${stamp}.sql"
echo "Created $BACKUP_DIR/${DB_NAME}-${stamp}.sql"
