
#!/bin/bash

set -euo pipefail

DISK_LIMIT=80
MEM_LIMIT=200
STATUS=0

log() {
    echo "[$(date '+%F %T')] $1"
}

check_disk() {
    local DISK
    DISK=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')

    if [ "$DISK" -ge "$DISK_LIMIT" ]; then
        log "WARNING: Disk usage is $DISK%"
        STATUS=1
    else
        log "Disk healthy: $DISK%"
    fi
}

check_memory() {
    local AVAILABLE
    AVAILABLE=$(free -m | awk '/^Mem:/ {print $7}')

    if [ "$AVAILABLE" -lt "$MEM_LIMIT" ]; then
        log "WARNING: Low available memory"
        STATUS=1
    else
        log "Available memory: ${AVAILABLE}MB"
    fi
}

check_service() {
    local SERVICE="$1"

    if systemctl is-active --quiet "$SERVICE"; then
        log "$SERVICE is running"
    else
        log "WARNING: $SERVICE is not active"
        STATUS=1
    fi
}

log "Server monitoring started"

check_disk
check_memory
check_service nginx

log "Server monitoring completed"

exit "$STATUS"

