
#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

STATUS=0

check_disk() {
    local usage

    usage=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')

    if [ "$usage" -ge "$DISK_LIMIT" ]; then
        log WARN "High disk usage: $usage%"
        STATUS=1
    else
        log INFO "Disk usage: $usage%"
    fi
}

check_memory() {
    local available

    available=$(free -m | awk '/^Mem:/ {print $7}')

    if [ "$available" -lt "$MEMORY_LIMIT" ]; then
        log WARN "Low memory: ${available} MiB"
        STATUS=1
    else
        log INFO "Available memory: ${available} MiB"
    fi
}

check_service() {
    if systemctl is-active --quiet "$SERVICE"; then
        log INFO "$SERVICE is running"
    else
        log ERROR "$SERVICE is not active"
        STATUS=1
    fi
}

check_application() {
    if curl -fsS --max-time 5 "$HEALTH_URL" > /dev/null; then
        log INFO "Application is healthy"
    else
        log ERROR "Application is unavailable"
        STATUS=1
    fi
}

generate_report() {
    echo "Hostname: $(hostname)"
    echo "Uptime: $(uptime)"
    echo
    echo "Top CPU processes:"
    ps -eo pid,comm,%cpu --sort=-%cpu | sed -n '1,6p'
    echo
    echo "Listening TCP ports:"
    ss -tln
}

{
    log INFO "Monitoring started"

    check_disk
    check_memory
    check_service
    check_application
    generate_report

    log INFO "Monitoring completed"

} | tee "$REPORT_DIR/latest-health.txt"

exit "$STATUS"

