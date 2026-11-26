#!/usr/bin/env bash
set -euo pipefail

# Save output to a daily log file alongside the script (bonus requirement)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="${SCRIPT_DIR}/sysinfo_$(date +%F).log"

collect_sysinfo() {
    echo "========================================"
    echo "System Information Report"
    echo "========================================"
    echo "Hostname       : $(hostname)"
    echo "Date & Time    : $(date '+%Y-%m-%d %H:%M:%S %Z')"
    echo "Logged-in User : $(whoami)"

    ACTIVE_SESSIONS="$(who || true)"
    if [ -n "$ACTIVE_SESSIONS" ]; then
        echo "Active Sessions:"
        echo "$ACTIVE_SESSIONS"
    fi

    echo ""
    echo "--- Disk Usage of / ---"
    df -h /

    echo ""
    echo "--- Memory Usage ---"
    free -h

    echo ""
    echo "--- Top 5 Processes by Memory ---"
    ps aux --sort=-%mem | head -n 6
    echo ""
}

collect_sysinfo | tee -a "$LOG_FILE"
echo "Saved report to: $LOG_FILE"
