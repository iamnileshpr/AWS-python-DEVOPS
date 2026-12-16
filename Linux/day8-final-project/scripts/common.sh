
#!/bin/bash

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$PROJECT_DIR/config/settings.conf"

LOG_DIR="$PROJECT_DIR/logs"
BACKUP_DIR="$PROJECT_DIR/backups"
REPORT_DIR="$PROJECT_DIR/reports"

mkdir -p "$LOG_DIR" "$BACKUP_DIR" "$REPORT_DIR"

log() {
    echo "[$(date '+%F %T')] [$1] $2"
}

