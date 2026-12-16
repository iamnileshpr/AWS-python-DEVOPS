
#!/bin/bash

set -euo pipefail
umask 077

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

TIMESTAMP=$(date +%F_%H-%M-%S)
ARCHIVE="$BACKUP_DIR/app-$TIMESTAMP.tar.gz"

log INFO "Backup started"

if [ ! -d "$PROJECT_DIR/application" ]; then
    log ERROR "Application directory missing"
    exit 1
fi

if tar -czf "$ARCHIVE" -C "$PROJECT_DIR" application config &&
   tar -tzf "$ARCHIVE" > /dev/null; then

    log INFO "Backup verified: $ARCHIVE"

else
    log ERROR "Backup failed"
    rm -f -- "$ARCHIVE"
    exit 1
fi

log INFO "Removing expired project backups"

find "$BACKUP_DIR" -maxdepth 1 \
    -type f -name 'app-*.tar.gz' \
    -mtime +"$BACKUP_RETENTION" -print -delete

log INFO "Backup completed"

