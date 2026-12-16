#!/bin/bash

set -euo pipefail

log() {
    echo "[$(date '+%T')] $1"
}

log "Downloading source code"
sleep 1

log "Installing dependencies"
sleep 1

log "Building application"

if [ "${1:-success}" = "fail" ]; then
    log "Build failed"
    exit 1
fi

log "Restarting application"
sleep 1

log "Deployment successful"
exit 0
