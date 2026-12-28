#!/usr/bin/env bash

# Create a backup of the user's home directory.

set -Eeuo pipefail

BACKUP_DIR="$HOME/backups"
SOURCE_DIR="$HOME"
BACKUP_FILE="$BACKUP_DIR/home-backup-$(date +%Y%m%d-%H%M%S).tar.gz"

mkdir -p "$BACKUP_DIR"

tar -czf "$BACKUP_FILE" \
    --exclude="$BACKUP_DIR" \
    "$SOURCE_DIR"

printf 'Backup created: %s\n' "$BACKUP_FILE"
