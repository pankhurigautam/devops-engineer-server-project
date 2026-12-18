#!/bin/bash

LOG="/opt/devops-app/logs/monitor.log"
DATE=$(date)

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}')
MEMORY=$(free | awk '/Mem:/ {printf "%.2f", $3/$2 * 100}')
DISK=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

echo "----- $DATE -----" >> "$LOG"
echo "CPU Usage: $CPU%" >> "$LOG"
echo "Memory Usage: $MEMORY%" >> "$LOG"
echo "Disk Usage: $DISK%" >> "$LOG"

if [ "$(echo "$CPU >= 80" | bc -l)" -eq 1 ]; then
    echo "WARNING: High CPU usage!" >> "$LOG"
fi

if [ "$(echo "$MEMORY >= 80" | bc -l)" -eq 1 ]; then
    echo "WARNING: High memory usage!" >> "$LOG"
fi

if [ "$DISK" -ge 80 ]; then
    echo "WARNING: High disk usage!" >> "$LOG"
fi

if curl -fsS http://127.0.0.1:5000/health > /dev/null; then
    echo "Application: HEALTHY" >> "$LOG"
else
    echo "WARNING: Application is DOWN" >> "$LOG"
fi

echo "Monitoring completed!"
