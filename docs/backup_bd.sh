#!/bin/bash

# Переменные
PGPASSWORD="${PGPASSWORD}"
export PGPASSWORD
BACKUP_DIR="/mnt/Backup"
DB_NAME="my_wiki"
DB_USER="wikiuser"
HOST="localhost"
PORT="5432"
DATE=$(date +"%Y-%m-%d_%H-%M")
KEEP_DAYS=7 # Храним бэкапы за 7 дней

# Делаем дамп
pg_dump -U $DB_USER -h $HOST -p $PORT -Fc -b -v \
    -f "$BACKUP_DIR/${DB_NAME}_${DATE}.dump" $DB_NAME

# Проверяем результат
if [ $? -eq 0 ]; then
    echo "Бэкап успешен: $BACKUP_DIR/${DB_NAME}_${DATE}.dump"

else
    echo "ОШИБКА бэкапа!"
    exit 1
fi

unset PGPASSWORD