#!/usr/bin/env bash
set -euo pipefail

# Bonus: print usage message if no log file argument is provided
if [ "$#" -lt 1 ]; then
    echo "Usage: $0 <path-to-log-file>" >&2
    exit 1
fi

LOG_FILE="$1"

if [ ! -f "$LOG_FILE" ] || [ ! -r "$LOG_FILE" ]; then
    echo "Error: Log file '$LOG_FILE' does not exist or is not readable." >&2
    exit 1
fi

TOTAL_REQUESTS=$(awk 'NF {count++} END {print count + 0}' "$LOG_FILE")

# Parse status code after the quoted HTTP request in standard access logs (e.g. "GET / HTTP/1.1" 404 ...)
ERRORS_404=$(awk -F'"' '
    NF >= 3 {
        split($3, fields, " ")
        if (fields[1] == "404") count++
    }
    END {print count + 0}
' "$LOG_FILE")

echo "========================================"
echo "Log Analysis Report: $LOG_FILE"
echo "========================================"
echo "Total Requests : $TOTAL_REQUESTS"
echo "404 Errors     : $ERRORS_404"
echo ""
echo "Top 3 IP Addresses:"
awk 'NF {print $1}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -n 3 | awk '{printf "  %-18s %s requests\n", $2, $1}'
echo "========================================"
