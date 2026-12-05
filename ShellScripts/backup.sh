
#!/bin/bash

# Check if folder argument is provided
if [ -z "$1" ]; then
    echo "Error: Please provide a folder path."
    echo "Usage: ./ShellScripts/backup.sh <folder>"
    exit 1
fi

# Check if folder exists
if [ ! -d "$1" ]; then
    echo "Error: Directory does not exist."
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Backup filename
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

# Create compressed backup
if tar -czf "$BACKUP_FILE" -C "$(dirname "$1")" "$(basename "$1")"; then
    echo "Backup created successfully!"
    echo "Backup file: $BACKUP_FILE"
    echo "Backup size: $(du -h "$BACKUP_FILE" | cut -f1)"
else
    echo "Error: Backup failed."
    exit 1
fi
