#!/bin/bash
LOGDIR="$HOME/bash-suite/logs"
TARGET="$HOME/Downloads"

echo "Cleanup started at $(date)" >> "$LOGDIR/cleanup.log"
find "$TARGET" -type f -name "*.tmp" -delete
find "$LOGDIR" -type f -mtime +30 -delete
echo "Cleanup finished at $(date)" >> "$LOGDIR/cleanup.log"
