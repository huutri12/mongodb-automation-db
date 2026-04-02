#!/bin/bash

BACKUP_PATH="/mnt/nfs_share/mongodb_backups"
DATE=$(date +%Y-%m-%d_%H%M)

mkdir -p $BACKUP_PATH

echo "--- Bắt đầu backup MongoDB lúc $(date) ---"

mongodump --host="127.0.0.1" --port=27017 --out=$BACKUP_PATH/backup_$DATE --gzip

if [ $? -eq 0 ]; then
    echo "[SUCCESS] Backup hoàn tất: backup_$DATE" >> $BACKUP_PATH/backup_history.log
else
    echo "[ERROR] Backup thất bại lúc $DATE" >> $BACKUP_PATH/backup_history.log
fi
