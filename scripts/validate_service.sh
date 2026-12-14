#!/usr/bin/env bash
set -euo pipefail
URL="http://127.0.0.1/"
ATTEMPTS=10
DELAY=3
for ((i=1; i<=ATTEMPTS; i++)); do
  if curl --fail --silent --show-error "$URL" >/dev/null; then
    echo "[validate_service] Application responded successfully at $URL"
    exit 0
  fi
  echo "[validate_service] Attempt $i/$ATTEMPTS failed; waiting ${DELAY}s..."
  sleep "$DELAY"
done
echo "[validate_service] Application did not return a successful HTTP response." >&2
if systemctl cat apache2.service >/dev/null 2>&1; then
  systemctl status apache2 --no-pager || true
elif systemctl cat httpd.service >/dev/null 2>&1; then
  systemctl status httpd --no-pager || true
fi
exit 1
