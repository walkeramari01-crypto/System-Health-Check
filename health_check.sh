#!/usr/bin/env bash
set -euo pipefail

LOG_DIR="logs"
mkdir -p "$LOG_DIR"

DATE="$(date +%Y-%m-%d)"
LOG_FILE="$LOG_DIR/health_report_$DATE.txt"

{
  echo "=== System Health Check ==="
  echo "Date: $DATE"
  echo "Hostname: $(hostname)"
  echo

  echo "== Disk Usage =="
  df -h
  echo

  echo "== Memory Usage =="
  vm_stat
  echo

  echo "== CPU Load =="
  uptime
  echo
} | tee "$LOG_FILE"

