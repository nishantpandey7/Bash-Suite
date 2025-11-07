#!/bin/bash
set -e

SRC="$HOME/Documents"
DEST="$HOME/backups"
mkdir -p "$DEST"

DATE=$(date +%F_%H-%M-%S)
tar -czf "$DEST/backup_$DATE.tar.gz" "$SRC"

echo "Backup completed on $(date)" >> "$HOME/bash-suite/logs/backup.log"
