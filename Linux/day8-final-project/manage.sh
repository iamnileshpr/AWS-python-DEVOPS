
#!/bin/bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

case "${1:-help}" in

    monitor)
        bash "$PROJECT_DIR/scripts/monitor.sh"
        ;;

    backup)
        bash "$PROJECT_DIR/scripts/backup.sh"
        ;;

    deploy)
        bash "$PROJECT_DIR/scripts/deploy.sh"
        ;;

    recover)
        bash "$PROJECT_DIR/scripts/recovery.sh"
        ;;

    report)
        cat "$PROJECT_DIR/reports/latest-health.txt"
        ;;

    help)
        echo "Linux DevOps Management System"
        echo "Usage: ./manage.sh COMMAND"
        echo
        echo "monitor  - Check server health"
        echo "backup   - Create application backup"
        echo "deploy   - Deploy application"
        echo "recover  - Recover inactive service"
        echo "report   - View latest health report"
        ;;

    *)
        echo "Invalid command"
        exit 1
        ;;

esac

