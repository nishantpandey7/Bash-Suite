#!/bin/bash
THRESHOLD=80
LOGFILE="$HOME/bash-suite/logs/disk_monitor.log"

df -h | awk -v t=$THRESHOLD 'NR>1 && $5+0>t {print $0}' >> "$LOGFILE"

