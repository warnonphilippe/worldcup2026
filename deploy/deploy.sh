#!/usr/bin/env bash
set -euo pipefail

REGISTRY="pwarnon"
BACKEND_IMAGE="${REGISTRY}/worldcup"
FRONTEND_IMAGE="${REGISTRY}/worldcup-ui"
OIDC_IMAGE="${REGISTRY}/worldcup-oidc"
TAG="${1:-latest}"

ROOT="$(cd "$(dirname "$0")/.." && pwd)"

echo "==> Building backend image..."
docker build \
  --platform linux/amd64 \
  -t "${BACKEND_IMAGE}:${TAG}" \
  "${ROOT}/backend"

echo "==> Building frontend image..."
docker build \
  --platform linux/amd64 \
  -t "${FRONTEND_IMAGE}:${TAG}" \
  "${ROOT}/frontend"

echo "==> Building OIDC (lightweight Keycloak emulator) image..."
docker build \
  --platform linux/amd64 \
  -t "${OIDC_IMAGE}:${TAG}" \
  "${ROOT}/deploy/oidc"

echo "==> Pushing images..."
docker push "${BACKEND_IMAGE}:${TAG}"
docker push "${FRONTEND_IMAGE}:${TAG}"
docker push "${OIDC_IMAGE}:${TAG}"

if [ "${TAG}" != "latest" ]; then
  docker tag "${BACKEND_IMAGE}:${TAG}" "${BACKEND_IMAGE}:latest"
  docker tag "${FRONTEND_IMAGE}:${TAG}" "${FRONTEND_IMAGE}:latest"
  docker tag "${OIDC_IMAGE}:${TAG}" "${OIDC_IMAGE}:latest"
  docker push "${BACKEND_IMAGE}:latest"
  docker push "${FRONTEND_IMAGE}:latest"
  docker push "${OIDC_IMAGE}:latest"
fi

echo ""
echo "Images disponibles :"
echo "  ${BACKEND_IMAGE}:${TAG}"
echo "  ${FRONTEND_IMAGE}:${TAG}"
echo "  ${OIDC_IMAGE}:${TAG}"
echo ""
echo "Pour déployer sur n'importe quel PC/Mac :"
echo "  docker compose -f worldcup.yml up"
