#!/bin/bash

# Author: Your Name
# Purpose: Create a timestamped backup of a folder

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <source_folder>"
    exit 1
fi

SOURCE="$1"

if [ ! -d "$SOURCE" ]; then
    echo "Error: Source folder does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
FOLDER_NAME=$(basename "$SOURCE")
BACKUP_FILE="$BACKUP_DIR/${FOLDER_NAME}_${TIMESTAMP}.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

if tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE")" "$FOLDER_NAME"; then
    SIZE=$(du -h "$BACKUP_FILE" | cut -f1)
    echo "Backup created successfully!"
    echo "File: $BACKUP_FILE"
    echo "Size: $SIZE"
    echo "$(date): SUCCESS - $BACKUP_FILE ($SIZE)" >> "$LOG_FILE"
else
    echo "Backup failed."
    echo "$(date): FAILED - $SOURCE" >> "$LOG_FILE"
    exit 1
fi
