#!/bin/bash
echo "Starting backup..."
BACKUP_DIR="./backups"
mkdir -p $BACKUP_DIR
cp *.py $BACKUP_DIR 2>/dev/null
echo "Backup completed"
syntax error here
#This script creates backups of Pythin files
