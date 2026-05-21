#!/bin/bash

THRESHOLD=-1

IDLE=$(mpstat 1 1 | awk '/Average:/ {print $12}')

CPU_USAGE=$(echo "100 - $IDLE" | bc)

CPU_USAGE=$(printf "%.0f" "$CPU_USAGE")

echo "CPU Usage: $CPU_USAGE%"

if [ "$CPU_USAGE" -gt "$THRESHOLD" ]; then
    echo "$(date) CPU usage is high: $CPU_USAGE%" >> alert.log
fi
