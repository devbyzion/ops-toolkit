#!/usr/bin/env bash
# One-time provisioning for a fresh Ubuntu server (DigitalOcean / AWS).
# Run ONCE on a new box as root, before the first deploy.
#
# It creates a deploy user, turns on a basic firewall, installs Python, and
# registers a systemd service that serves the app with gunicorn on port 8000.
set -euo pipefail

DEPLOY_USER="${DEPLOY_USER:-deploy}"
APP_DIR="/opt/ops-toolkit"

echo "==> Updating packages"
apt-get update -y
apt-get install -y python3 python3-venv python3-pip rsync ufw curl

echo "==> Creating ${DEPLOY_USER} user"
id -u "${DEPLOY_USER}" >/dev/null 2>&1 || adduser --disabled-password --gecos "" "${DEPLOY_USER}"
mkdir -p "${APP_DIR}"
chown -R "${DEPLOY_USER}:${DEPLOY_USER}" "${APP_DIR}"

echo "==> Firewall: allow SSH and the app port, then enable"
ufw allow OpenSSH
ufw allow 8000/tcp
ufw --force enable

echo "==> Installing systemd service"
cat >/etc/systemd/system/ops-toolkit.service <<UNIT
[Unit]
Description=ops-toolkit health service
After=network.target

[Service]
User=${DEPLOY_USER}
WorkingDirectory=${APP_DIR}
ExecStart=${APP_DIR}/.venv/bin/gunicorn --bind 0.0.0.0:8000 app.healthcheck:app
Restart=always

[Install]
WantedBy=multi-user.target
UNIT

systemctl daemon-reload
systemctl enable ops-toolkit

echo "==> Provisioned. Now run ./scripts/deploy.sh from your machine to ship the code."
