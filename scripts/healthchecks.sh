#!/bin/bash

REPORT_DIR="/project/reports"
mkdir -p "$REPORT_DIR"

REPORT_FILE="$REPORT_DIR/healthcheck_$(date +%Y%m%d).txt"

{
    echo "=================================="
    echo "       LINUX HEALTH CHECK"
    echo "=================================="

    echo "Date: $(date)"
    echo "Hostname: $(hostname)"
    echo "Operating System: $(. /etc/os-release && echo "$PRETTY_NAME")"

    echo ""
    echo "========== CPU INFORMATION =========="
    echo "CPU Cores: $(nproc)"
    echo "CPU Load Average: $(cat /proc/loadavg | awk '{print $1, $2, $3}')"

    echo ""
    echo "========== MEMORY INFORMATION =========="
    free -h

    echo ""
    echo "========== DISK INFORMATION =========="
    df -h

    echo ""
    echo "========== SYSTEM UPTIME =========="
    uptime -p

    echo ""
    echo "=================================="
    echo "       HEALTH CHECK COMPLETE"
    echo "=================================="

} | tee "$REPORT_FILE"

echo ""
echo "Report saved at: $REPORT_FILE"
