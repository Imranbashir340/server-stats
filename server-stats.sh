#!/bin/bash
# server-stats.sh
# A script to analyze basic server performance stats

echo "======================================="
echo "        Server Performance Stats       "
echo "======================================="

# 1. OS Information (Stretch goal)
echo -e "\nOS Information:"
if [ -f /etc/os-release ]; then
    . /etc/os-release
    echo "OS: $PRETTY_NAME"
else
    uname -a
fi

# 2. Uptime & Load Average
echo -e "\nUptime & Load Average:"
uptime

# 3. CPU Usage
echo -e "\nTotal CPU Usage:"
# Using top command to get total CPU usage percentage
cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8 "% used"}')
echo "$cpu_usage"

# 4. Memory Usage
echo -e "\nMemory Usage:"
free -h | awk 'NR==2{printf "Used: %s / Total: %s (%.2f%%)\n", $3, $2, $3*100/$2 }'

# 5. Disk Usage
echo -e "\nDisk Usage:"
df -h --total | grep "total" | awk '{print "Used: "$3" / Total: "$2" ("$5" used)"}'

# 6. Top 5 Processes by CPU usage
echo -e "\nTop 5 Processes by CPU Usage:"
ps -eo pid,ppid,cmd,%cpu --sort=-%cpu | head -n 6

# 7. Top 5 Processes by Memory usage
echo -e "\nTop 5 Processes by Memory Usage:"
ps -eo pid,ppid,cmd,%mem --sort=-%mem | head -n 6

# 8. Logged in users (Stretch goal)
echo -e "\nCurrently Logged-in Users:"
who

# 9. Failed login attempts (Stretch goal)
echo -e "\nFailed Login Attempts (last 10 entries):"
sudo grep "Failed password" /var/log/auth.log | tail -n 10 2>/dev/null || echo "No failed login attempts or insufficient permission."

echo "======================================="
echo "             End of Report             "
echo "======================================="