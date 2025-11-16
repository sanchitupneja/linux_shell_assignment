#!/bin/bash
# -------------------------------------------------------------
# Script Name : backup.sh
# Purpose     : Create a backup of a directory with timestamp.
# Author      : Sanchit
# Date        : 15 Nov 2025
# -------------------------------------------------------------

SOURCE_DIR="$HOME/Documents"
BACKUP_DIR="$HOME/Backups"

mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_NAME="backup_$TIMESTAMP.tar.gz"

tar -czf "$BACKUP_DIR/$BACKUP_NAME" "$SOURCE_DIR"

echo "Backup completed!"
echo "Backup file created: $BACKUP_DIR/$BACKUP_NAME"
