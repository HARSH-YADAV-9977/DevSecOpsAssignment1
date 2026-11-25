#!/usr/bin/env bash
set -euo pipefail

OUTPUT_FILE="sysinfo_$(date +%Y-%m-%d).log"

collect_sysinfo() {
  echo "========================================"
  echo "System Information Report"
  echo "========================================"
  echo "Hostname       : $(hostname)"
  echo "Date & Time    : $(date '+%Y-%m-%d %H:%M:%S %Z')"
  echo "Logged-in User : $(whoami)"
  echo ""
  echo "--- Disk Usage of / ---"
  df -h /
  echo ""
  echo "--- Memory Usage ---"
  free -h
  echo ""
  echo "--- Top 5 Processes by Memory ---"
  ps -eo pid,user,%mem,%cpu,comm --sort=-%mem | head -n 6
  echo "========================================"
}

collect_sysinfo | tee "$OUTPUT_FILE"
echo "Report saved to: $OUTPUT_FILE"
