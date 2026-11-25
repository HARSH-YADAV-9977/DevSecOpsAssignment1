#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: $0 <log_file>"
  echo "Analyzes an HTTP access log file and prints request summary, 404 count, and top 3 IPs."
  exit 1
}

if [ $# -lt 1 ] || [ -z "${1:-}" ]; then
  echo "Error: No log file specified." >&2
  usage
fi

LOG_FILE="$1"

if [ ! -f "$LOG_FILE" ]; then
  echo "Error: File '$LOG_FILE' not found." >&2
  exit 1
fi

TOTAL_REQUESTS=$(awk 'NF { count++ } END { print count+0 }' "$LOG_FILE")
ERROR_404_COUNT=$(awk -F'"' 'NF { split($3, a, " "); if (a[1] == "404") count++ } END { print count+0 }' "$LOG_FILE")
TOP_IPS=$(awk 'NF { print $1 }' "$LOG_FILE" | sort | uniq -c | sort -rn | head -n 3)

echo "========================================"
echo "Log Report: $LOG_FILE"
echo "========================================"
echo "Total Requests : $TOTAL_REQUESTS"
echo "404 Errors     : $ERROR_404_COUNT"
echo ""
echo "--- Top 3 IP Addresses ---"
if [ -n "$TOP_IPS" ]; then
  echo "$TOP_IPS" | awk '{ printf "  %-18s (%s requests)\n", $2, $1 }'
else
  echo "  No IP addresses found."
fi
echo "========================================"
