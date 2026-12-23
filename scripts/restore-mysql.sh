#!/usr/bin/env bash
set -euo pipefail
if [[ $# -ne 1 || ! -f "$1" ]]; then echo "Usage: $0 backup.sql" >&2; exit 2; fi
: "${DB_CONTAINER:=vanguard-digital-sis-rfp-db-1}"
: "${DB_NAME:=vanguard_sis}"
: "${DB_USER:=sis_app}"
echo "WARNING: restore overwrites database contents. Use a disposable staging database."
read -r -p "Type RESTORE to continue: " confirm
[[ "$confirm" == RESTORE ]] || exit 1
docker exec -i "$DB_CONTAINER" sh -c 'exec mysql -u"$MYSQL_USER" -p"$MYSQL_PASSWORD" "$MYSQL_DATABASE"' < "$1"
echo "Restore command completed. Validate row counts and application behavior."
