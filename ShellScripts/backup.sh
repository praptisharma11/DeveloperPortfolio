#!/bin/bash
# Author: Prapti Sharma
# Folder Backup Script

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Directory does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR" || exit 1

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

if tar -czf "$BACKUP_FILE" -C "$(dirname "$1")" "$(basename "$1")"; then
    echo "Backup created successfully!"
    echo "Backup file: $BACKUP_FILE"
    echo "Backup size: $(du -h "$BACKUP_FILE" | cut -f1)"
    echo "$TIMESTAMP - SUCCESS - $BACKUP_FILE" >> "$LOG_FILE"
else
    echo "Error: Backup failed."
    echo "$TIMESTAMP - FAILED" >> "$LOG_FILE"
    exit 1
fi
