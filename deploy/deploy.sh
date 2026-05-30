#!/usr/bin/env bash
set -euo pipefail

REGISTRY="pwarnon"
BACKEND_IMAGE="${REGISTRY}/worldcup"
FRONTEND_IMAGE="${REGISTRY}/worldcup-ui"
KEYCLOAK_IMAGE="${REGISTRY}/worldcup-keycloak"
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

echo "==> Building keycloak image..."
docker build \
  --platform linux/amd64 \
  -t "${KEYCLOAK_IMAGE}:${TAG}" \
  "${ROOT}/docker/keycloak"

echo "==> Pushing images..."
docker push "${BACKEND_IMAGE}:${TAG}"
docker push "${FRONTEND_IMAGE}:${TAG}"
docker push "${KEYCLOAK_IMAGE}:${TAG}"

if [ "${TAG}" != "latest" ]; then
  docker tag "${BACKEND_IMAGE}:${TAG}" "${BACKEND_IMAGE}:latest"
  docker tag "${FRONTEND_IMAGE}:${TAG}" "${FRONTEND_IMAGE}:latest"
  docker tag "${KEYCLOAK_IMAGE}:${TAG}" "${KEYCLOAK_IMAGE}:latest"
  docker push "${BACKEND_IMAGE}:latest"
  docker push "${FRONTEND_IMAGE}:latest"
  docker push "${KEYCLOAK_IMAGE}:latest"
fi

echo ""
echo "Images disponibles :"
echo "  ${BACKEND_IMAGE}:${TAG}"
echo "  ${FRONTEND_IMAGE}:${TAG}"
echo "  ${KEYCLOAK_IMAGE}:${TAG}"
echo ""
echo "Pour déployer sur n'importe quel PC :"
echo "  docker compose -f worldcup.yml up"
