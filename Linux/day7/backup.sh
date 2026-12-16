
#!/bin/bash

set -euo pipefail
umask 077

SOURCE="$HOME/devops-labs/day7/application"
DEST="$HOME/devops-labs/day7/backups"
TODAY=$(date +%F_%H-%M-%S)
BACKUP="$DEST/app-$TODAY.tar.gz"

log() {
    echo "[$(date '+%F %T')] $1"
}

if [ ! -d "$SOURCE" ]; then
    log "ERROR: Source directory missing"
    exit 1
fi

mkdir -p "$DEST"

log "Backup started"

if tar -czf "$BACKUP" -C "$SOURCE" .; then
    if tar -tzf "$BACKUP" > /dev/null; then
        log "Backup completed and verified"
        log "Location: $BACKUP"
    else
        log "ERROR: Backup verification failed"
        exit 1
    fi
else
    log "ERROR: Backup failed"
    exit 1
fi

