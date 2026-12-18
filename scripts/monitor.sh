LOG="/opt/devops-app/logs/monitor.log"
DATE=$(date)

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}')
MEMORY=$(free | awk '/Mem:/ {printf "%.2f", $3/$2 * 100}')
DISK=$(df / | awk 'NR==2 {print $5}')

echo "----- $DATE -----" >> "$LOG"
echo "CPU Usage: $CPU" >> "$LOG"
echo "Memory Usage: $MEMORY%" >> "$LOG"
echo "Disk Usage: $DISK" >> "$LOG"

if curl -fsS http://127.0.0.1:5000/health > /dev/null; then
    echo "Application: HEALTHY" >> "$LOG"
else
    echo "WARNING: Application is DOWN" >> "$LOG"
fi
