#!/bin/bash

#=============================================|
# Server Health Check Script                  |
#=============================================|
# Author: Hitesh Bocphe                       |
# Date: 04-August-2025                        |
# Description: Logs CPU, memory, disk usage   |
#=============================================|

# Create logs directory
LOGS_DIR="./logs"
mkdir -p "$LOGS_DIR"

# Create log file with timestamp
LOG_FILE="$LOGS_DIR/health-$(date '+%Y-%m-%d_%H-%M').log"

# CPU Usage
CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8"%"}')
echo "CPU Usage: $CPU" | tee -a "$LOG_FILE"

# Memory Usage
MEM=$(free -m | awk 'NR==2{printf "%.2f%%", $3*100/$2}')
echo "Memory Usage: $MEM" | tee -a "$LOG_FILE"

# Disk Usage
DISK=$(df -h / | awk 'NR==2{print $5}')
echo "Disk Usage: $DISK" | tee -a "$LOG_FILE"

# Uptime
UPTIME=$(uptime -p)
echo "Uptime: $UPTIME" | tee -a "$LOG_FILE"

