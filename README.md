# MongoDB Automated Backup & Disaster Recovery System

## 📌 Overview
This project demonstrates a production-ready automation suite for MongoDB management. [cite_start]It focuses on ensuring data integrity, high availability, and efficient storage management for Linux-based infrastructures[cite: 53, 73, 77].

## 🚀 Key Features
* [cite_start]**Automated Backup**: Scheduled daily backups using `mongodump` with Gzip compression to optimize storage[cite: 74, 77].
* [cite_start]**Disaster Recovery (DR) Testing**: Automated script to restore the latest backup into a test environment, verifying data consistency[cite: 11, 14, 53].
* [cite_start]**Retention Policy (Housekeeping)**: Intelligent cleanup script that automatically purges backups older than 7 days to prevent disk overflow[cite: 77, 78].
* **NFS Integration**: Configured to store backups on Remote Network Attached Storage (NAS/NFS) for off-site data safety.
* [cite_start]**Centralized Logging**: All operations are logged for monitoring and proactive troubleshooting[cite: 11, 76].

## 🛠 Tech Stack
* [cite_start]**OS**: Ubuntu Server[cite: 53, 74].
* [cite_start]**Database**: MongoDB (Replica Set configuration)[cite: 53].
* [cite_start]**Scripting**: Advanced Bash Scripting[cite: 16, 53].
* [cite_start]**Automation**: Crontab[cite: 53, 77].
* **Storage**: NFS (Network File System).

## 📂 Project Structure
* `mongo_backup.sh`: Handles the daily dump and compression logic.
* `mongo_test_restore.sh`: Validates backups by performing test restores.
* `mongo_cleanup.sh`: Manages the data retention policy.

## 🔧 Installation & Usage
1. Clone the repository:
   ```bash
   git clone [https://github.com/huutri12/mongodb-automation-db.git](https://github.com/huutri12/mongodb-automation-db.git)
2. Grant execution permissions:
Bash : chmod +x *.sh
3. Set up the automation via Crontab:
crontab -e
# Example: Run backup at 2 AM daily
0 2 * * * /home/tris/scripts/mongo_backup.sh
