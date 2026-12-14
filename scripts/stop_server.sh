#!/usr/bin/env bash
set -euo pipefail
if systemctl cat apache2.service >/dev/null 2>&1; then
  systemctl stop apache2 || true
elif systemctl cat httpd.service >/dev/null 2>&1; then
  systemctl stop httpd || true
fi
echo "[stop_server] Apache stop step completed."
