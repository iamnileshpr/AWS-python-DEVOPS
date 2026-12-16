
#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

if systemctl is-active --quiet "$SERVICE"; then
    log INFO "$SERVICE is already running"
    exit 0
fi

log WARN "$SERVICE is inactive"

log INFO "Validating Nginx configuration"

if ! sudo nginx -t; then
    log ERROR "Invalid configuration"
    exit 1
fi

log INFO "Attempting service restart"

if sudo systemctl restart "$SERVICE" &&
   systemctl is-active --quiet "$SERVICE"; then

    if curl -fsS --max-time 5 "$HEALTH_URL" > /dev/null; then
        log INFO "Service recovered successfully"
        exit 0
    fi

fi

log ERROR "Automatic recovery failed"

exit 1

