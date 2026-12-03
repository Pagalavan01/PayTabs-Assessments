
#!/bin/bash

echo "===================================="
echo "       SERVER HEALTH REPORT"
echo "===================================="

# 1. Hostname
HOST=$(hostname)

# 2. System Uptime
UPTIME=$(uptime -p)

# 3. CPU Usage
CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}' | cut -d'.' -f1)

# 4. Memory Usage
MEMORY=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')

# 5. Disk Usage
DISK=$(df -h / | awk 'NR==2 {print $5}')

echo ""
echo "Hostname       : $HOST"
echo "Uptime         : $UPTIME"
echo "CPU Usage      : ${CPU}%"
echo "Memory Usage   : ${MEMORY}%"
echo "Disk Usage     : $DISK"

# 6. Nginx Status
echo ""
echo "Services"
echo "------------------------------------"

NGINX=$(systemctl is-active nginx)

if [ "$NGINX" = "active" ]; then
    echo "Nginx          : Running"
else
    echo "Nginx          : Not Running"
fi

# 7. Top 5 Memory Consuming Processes
echo ""
echo "Top 5 Memory Consuming Processes"
echo "------------------------------------"

ps aux --sort=-%mem | awk 'NR>1 {print $11}' | head -n 5

echo ""
echo "===================================="
echo "       HEALTH CHECK COMPLETED"
echo "===================================="
