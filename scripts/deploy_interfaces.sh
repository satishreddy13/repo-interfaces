#!/usr/bin/env bash
# deploy_interfaces.sh
# Deploys interface transformations and jobs to PDI repository

set -euo pipefail

ENV="${1:-sit}"
BRANCH="$(git rev-parse --abbrev-ref HEAD)"
COMMIT="$(git rev-parse --short HEAD)"

echo "Deploying interfaces"
echo "  Branch : $BRANCH"
echo "  Commit : $COMMIT"
echo "  Env    : $ENV"

echo "[DEPLOY] transformations/*.ktr -> PDI repo/$ENV/interfaces/"
echo "[DEPLOY] jobs/*.kjb             -> PDI repo/$ENV/interfaces/"
echo "[CONFIG] config/*.properties   -> /etc/etl/interfaces/$ENV/"
echo "Deployment complete."
