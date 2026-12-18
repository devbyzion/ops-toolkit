#!/usr/bin/env bash
# Deploy ops-toolkit to a remote server over SSH.
# Practise target: a cheap DigitalOcean droplet or AWS EC2 instance.
#
# Usage:
#   DEPLOY_HOST=203.0.113.10 DEPLOY_USER=deploy ./scripts/deploy.sh
#
# Run scripts/provision.sh on the server ONCE before the first deploy.
set -euo pipefail

: "${DEPLOY_HOST:?Set DEPLOY_HOST to your server IP, e.g. DEPLOY_HOST=203.0.113.10}"
DEPLOY_USER="${DEPLOY_USER:-deploy}"
APP_DIR="/opt/ops-toolkit"

echo "==> Deploying to ${DEPLOY_USER}@${DEPLOY_HOST}:${APP_DIR}"

# 1. Copy the code up (skip local junk).
rsync -az --delete \
    --exclude '.git' --exclude '.venv' --exclude '__pycache__' --exclude '.pytest_cache' \
    ./ "${DEPLOY_USER}@${DEPLOY_HOST}:${APP_DIR}/"

# 2. Install deps and restart the service on the server.
ssh "${DEPLOY_USER}@${DEPLOY_HOST}" bash -s <<'REMOTE'
set -euo pipefail
cd /opt/ops-toolkit
python3 -m venv .venv
. .venv/bin/activate
pip install --upgrade pip >/dev/null
pip install -r requirements.txt >/dev/null
sudo systemctl restart ops-toolkit
sleep 1
echo "==> Health check on the server:"
curl -fsS http://127.0.0.1:8000/health && echo
REMOTE

echo "==> Done. Visit http://${DEPLOY_HOST}:8000/health"
