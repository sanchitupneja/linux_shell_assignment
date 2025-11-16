#!/bin/bash
# -------------------------------------------------------------
# Script Name : monitor.sh
# Purpose     : Log CPU and memory usage at intervals.
# Author      : Sanchit
# Date        : 15 Nov 2025
# -------------------------------------------------------------

LOG_FILE="$HOME/system_usage.log"

echo "System Usage Log Started at: $(date)" >> "$LOG_FILE"
echo "-----------------------------------------------" >> "$LOG_FILE"

for i in {1..10}; do
    echo "Timestamp: $(date)" >> "$LOG_FILE"
    echo "CPU Usage:" >> "$LOG_FILE"
    top -bn1 | grep "Cpu(s)" >> "$LOG_FILE"

    echo "Memory Usage:" >> "$LOG_FILE"
    free -h >> "$LOG_FILE"

    echo "-----------------------------------------------" >> "$LOG_FILE"

    sleep 5
done

echo "Logging completed! Log saved at $LOG_FILE"
 
