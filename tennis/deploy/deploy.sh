#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

echo "=== Roland Garros 2026 - Docker Build & Push ==="
echo ""

# Build images
echo "Building backend image..."
docker build -t pwarnon/tennis:latest "$PROJECT_DIR/backend"

echo "Building frontend image..."
docker build -t pwarnon/tennis-ui:latest "$PROJECT_DIR/frontend"

echo "Building keycloak image..."
docker build -t pwarnon/tennis-keycloak:latest "$PROJECT_DIR/docker/keycloak"

echo ""
echo "Pushing images to Docker Hub..."
docker push pwarnon/tennis:latest
docker push pwarnon/tennis-ui:latest
docker push pwarnon/tennis-keycloak:latest

echo ""
echo "==================================="
echo "All images pushed successfully!"
echo "  pwarnon/tennis:latest"
echo "  pwarnon/tennis-ui:latest"
echo "  pwarnon/tennis-keycloak:latest"
echo "==================================="
echo ""
echo "To deploy, run:"
echo "  docker compose -f deploy/tennis.yml up -d"
