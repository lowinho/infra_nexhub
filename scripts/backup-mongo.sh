#!/bin/bash
set -e

CONTAINER=${1:-prod_mongo}
BACKUP_DIR="./backups"
DATE=$(date +%Y%m%d_%H%M%S)
FILENAME="${BACKUP_DIR}/mongo_backup_${DATE}.gz"

mkdir -p "$BACKUP_DIR"

echo "🗄️  Iniciando backup do MongoDB (${CONTAINER})..."

docker exec "$CONTAINER" mongodump \
  --username root \
  --password "$MONGO_PASSWORD" \
  --authenticationDatabase admin \
  --archive \
  --gzip | cat > "$FILENAME"

echo "✅ Backup salvo em: ${FILENAME}"