
#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

log INFO "Deployment started"

if [ ! -f "$PROJECT_DIR/application/index.html" ]; then
    log ERROR "Application file missing"
    exit 1
fi

log INFO "Creating pre-deployment backup"

bash "$PROJECT_DIR/scripts/backup.sh"

log INFO "Validating Nginx configuration"

sudo nginx -t

log INFO "Deploying application"

sudo install -d -m 755 "$WEB_ROOT"

sudo install -m 644 \
    "$PROJECT_DIR/application/index.html" \
    "$WEB_ROOT/index.html"

sudo systemctl reload "$SERVICE"

log INFO "Checking application health"

if curl -fsS --max-time 5 "$HEALTH_URL" > /dev/null; then
    log INFO "Deployment successful"
    exit 0
else
    log ERROR "Deployment health check failed"
    exit 1
fi

