#!/usr/bin/env bash
set -euo pipefail
log() { echo "[install_dependencies] $*"; }
if command -v apt-get >/dev/null 2>&1; then
  export DEBIAN_FRONTEND=noninteractive
  apt-get update
  apt-get install -y apache2 php libapache2-mod-php curl
  systemctl enable apache2
elif command -v dnf >/dev/null 2>&1; then
  dnf install -y httpd php curl
  systemctl enable httpd
elif command -v yum >/dev/null 2>&1; then
  yum install -y httpd php curl
  systemctl enable httpd
else
  log "Unsupported Linux distribution: no apt-get, dnf or yum found."
  exit 1
fi
log "Apache, PHP and curl installation completed."
