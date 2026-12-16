#!/bin/bash

URL="http://localhost:8000"
ATTEMPT=1

while [ "$ATTEMPT" -le 5 ]; do

    echo "Checking application: Attempt $ATTEMPT"

    if curl -fsS --max-time 3 "$URL" > /dev/null; then
        echo "Application is healthy"
        exit 0
    fi

    ATTEMPT=$((ATTEMPT+1))

    if [ "$ATTEMPT" -le 5 ]; then
        sleep 2
    fi

done

echo "ERROR: Application unavailable"
exit 1
