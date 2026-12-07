#!/bin/bash
CONTAINER_NAME="pixel-gamer-postgres"
DB_NAME="pixel_gamer_db"
DB_USER="pixel_admin"
BACKUP_DIR="./backups"
DATE=$(date +%Y%m%d_%H%M%S)
FILE="$BACKUP_DIR/respaldo_${DB_NAME}_${DATE}.sql"

mkdir -p "$BACKUP_DIR"
echo "[$(date)] Iniciando respaldo de '$DB_NAME'..."
docker exec "$CONTAINER_NAME" pg_dump -U "$DB_USER" "$DB_NAME" > "$FILE"

if [ $? -eq 0 ] && [ -s "$FILE" ]; then
    echo "[$(date)] Respaldo completado: $FILE"
else
    echo "[$(date)] Error al respaldar '$DB_NAME'"
    rm -f "$FILE"
    exit 1
fi
