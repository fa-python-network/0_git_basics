#!/bin/bash
echo "Starting backup..."
BACKUP_DIR="./backups"
mkdir -p $BACKUP_DIR
cp *.py $BACKUP_DIR 2>/dev/null
echo "Backup completed"
#This script creates backups of Pythin files
# Improved backup script
function create_backup() {
    echo "Creating backup..."
}
