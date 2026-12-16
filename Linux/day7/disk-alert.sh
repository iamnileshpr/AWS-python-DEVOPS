
#!/bin/bash

DISK=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')

if ! [[ "$DISK" =~ ^[0-9]+$ ]]; then
    echo "ERROR: Unable to read disk usage"
    exit 2
fi

echo "Server: $(hostname)"
echo "Time: $(date)"
echo "Disk usage: $DISK%"

if [ "$DISK" -ge 90 ]; then
    echo "CRITICAL: Disk almost full"
    exit 1
elif [ "$DISK" -ge 80 ]; then
    echo "WARNING: High disk usage"
else
    echo "Disk usage is normal"
fi

exit 0

