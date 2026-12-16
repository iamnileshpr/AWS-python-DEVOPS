
#!/bin/bash

SERVER=$(hostname)
TODAY=$(date +%F)
REPORT="health-report-$TODAY.txt"

{
    echo "===== SERVER HEALTH REPORT ====="
    echo "Server: $SERVER"
    echo "Date: $(date)"
    echo "User: $(whoami)"

    echo
    echo "===== SYSTEM UPTIME ====="
    uptime

    echo
    echo "===== DISK USAGE ====="
    df -h

    echo
    echo "===== MEMORY USAGE ====="
    free -h

    echo
    echo "===== TOP CPU PROCESSES ====="
    ps -eo pid,cmd,%cpu --sort=-%cpu | head -n 6

    echo
    echo "===== LISTENING TCP PORTS ====="
    ss -tln

} > "$REPORT"

echo "Report saved to $REPORT"

