#!/bin/bash
BACKUP_PATH="/mnt/nfs_share/mongodb_backups"
# Lấy bản backup mới nhất
LATEST=$(ls -td $BACKUP_PATH/backup_* | head -1)

echo "--- Đang chạy test Restore từ bản: $LATEST ---"

# Khôi phục vào một DB tên là 'restore_test' để không đè lên dữ liệu thật
mongorestore --host="127.0.0.1" --port=27017 --dir=$LATEST --nsFrom="test.*" --nsTo="restore_test.*"

if [ $? -eq 0 ]; then
    echo "[RESTORE TEST] OK - $(date)" >> $BACKUP_PATH/backup_history.log
else
    echo "[RESTORE TEST] FAILED - $(date)" >> $BACKUP_PATH/backup_history.log
fi
