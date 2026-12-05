#!/bin/bash

BACKUP_DIR="/var/www/html/mediawiki" #Что бэкапим
DEST_DIR="/mnt/Backup" #Куда сохраняем
DATE_FORMAT=$(date +"%Y-%m-%d_%H-%M-%S") #Формат даты в имени файла
BACKUP_NAME="backup_Mediawiki_${DATE_FORMAT}.tar.gz" #Имя архива

#Создаём сжатый архив (игнорируем ошибки, если файл уже существует)
tar -czf "$DEST_DIR/$BACKUP_NAME" -C "$(dirname "$BACKUP_DIR")" "$(basename "$BACKUP_DIR")" 2>/dev/null

#Проверяем, успешно ли создан архив
if [ $? -eq 0 ]; then
    echo "Бэкап успешно создан: $BACKUP_NAME"
else
    echo "Ошибка при создании бэкапа!"
    exit 1
fi
