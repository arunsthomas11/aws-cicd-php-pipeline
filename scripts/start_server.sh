#!/usr/bin/env bash
set -euo pipefail
if systemctl cat apache2.service >/dev/null 2>&1; then
  systemctl enable apache2
  systemctl restart apache2
elif systemctl cat httpd.service >/dev/null 2>&1; then
  systemctl enable httpd
  systemctl restart httpd
else
  echo "[start_server] Apache service (apache2/httpd) was not found." >&2
  exit 1
fi
echo "[start_server] Apache is running."
