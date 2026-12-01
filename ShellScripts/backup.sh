#!/usr/bin/env bash
# Author: Somendra Mishra | 2601060088
# backup.sh - create a timestamped compressed backup of a folder.
# Usage: ./backup.sh <source-folder>

set -u

if [ "$#" -ne 1 ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SOURCE="$1"

if [ ! -d "$SOURCE" ]; then
  echo "Error: folder '$SOURCE' does not exist."
  exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
ARCHIVE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"
SOURCE_PARENT="$(dirname "$SOURCE")"
SOURCE_NAME="$(basename "$SOURCE")"

if tar -czf "$ARCHIVE" -C "$SOURCE_PARENT" "$SOURCE_NAME" 2>/dev/null; then
  SIZE="$(du -h "$ARCHIVE" | cut -f1)"
  echo "Backup created successfully: $ARCHIVE ($SIZE)"
  echo "$(date '+%Y-%m-%d %H:%M:%S') | SUCCESS | $ARCHIVE | $SIZE" >> "$BACKUP_DIR/backup.log"
else
  echo "Error: backup failed for '$SOURCE'."
  echo "$(date '+%Y-%m-%d %H:%M:%S') | FAILED | $SOURCE" >> "$BACKUP_DIR/backup.log"
  exit 1
fi
