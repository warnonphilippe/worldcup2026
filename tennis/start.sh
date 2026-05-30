#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="$SCRIPT_DIR/logs"
mkdir -p "$LOG_DIR"

echo "=== Roland Garros 2026 Tracker ==="
echo ""

# Start infrastructure (MySQL + Keycloak)
echo "Starting infrastructure (MySQL + Keycloak)..."
docker compose up -d mysql keycloak

echo "Waiting for MySQL to be ready..."
until docker compose exec mysql mysqladmin ping -h localhost -u root -proot --silent 2>/dev/null; do
  echo -n "."
  sleep 2
done
echo " MySQL ready!"

echo "Waiting for Keycloak to be ready..."
until curl -sf http://localhost:8082/realms/tennis > /dev/null 2>&1; do
  echo -n "."
  sleep 3
done
echo " Keycloak ready!"

echo ""
echo "Starting backend..."
cd "$SCRIPT_DIR/backend"
nohup mvn spring-boot:run -Dspring-boot.run.jvmArguments="-Xmx512m" \
  -Dspring-boot.run.arguments="--DB_HOST=localhost --DB_PORT=3307 --DB_NAME=tennis --DB_USER=tennis --DB_PASSWORD=tennis --KEYCLOAK_ISSUER_URI=http://localhost:8082/realms/tennis --CORS_ORIGINS=http://localhost:4201" \
  > "$LOG_DIR/backend.log" 2>&1 &
BACKEND_PID=$!
echo "Backend started (PID: $BACKEND_PID)"

echo "Waiting for backend to be ready..."
until curl -sf http://localhost:8083/api/joueurs?categorie=MESSIEURS > /dev/null 2>&1; do
  echo -n "."
  sleep 3
done
echo " Backend ready!"

echo ""
echo "Starting frontend..."
cd "$SCRIPT_DIR/frontend"
TENNIS_API_URL=http://localhost:8083/api \
TENNIS_KEYCLOAK_URL=http://localhost:8082 \
TENNIS_KEYCLOAK_REALM=tennis \
TENNIS_KEYCLOAK_CLIENT_ID=tennis-app \
nohup ng serve --port 4201 > "$LOG_DIR/frontend.log" 2>&1 &
FRONTEND_PID=$!
echo "Frontend started (PID: $FRONTEND_PID)"

echo ""
echo "==================================="
echo "Roland Garros Tracker is running!"
echo "Frontend: http://localhost:4201"
echo "Backend:  http://localhost:8083"
echo "Keycloak: http://localhost:8082"
echo "Admin credentials: admin / admin"
echo "==================================="
echo ""
echo "Press Ctrl+C to stop all services"

# Save PIDs for cleanup
echo "$BACKEND_PID" > "$LOG_DIR/backend.pid"
echo "$FRONTEND_PID" > "$LOG_DIR/frontend.pid"

# Wait and show logs
trap 'echo "Stopping..."; kill $BACKEND_PID $FRONTEND_PID 2>/dev/null; docker compose stop; exit 0' INT TERM
wait
