#!/bin/bash
BACKUP_PATH="/mnt/nfs_share/mongodb_backups"

echo "--- Đang dọn dẹp các bản backup cũ hơn 7 ngày ---"
# Tìm các thư mục bắt đầu bằng 'backup_' đã tồn tại hơn 7 ngày và xóa
find $BACKUP_PATH -type d -name "backup_*" -mtime +7 -exec rm -rf {} \;

echo "[CLEANUP] Đã dọn dẹp xong lúc $(date)" >> $BACKUP_PATH/backup_history.log
