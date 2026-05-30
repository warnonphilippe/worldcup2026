#!/usr/bin/env bash
#
# Arrête TOUT, quel que soit le mode de lancement :
#   - start.sh        : backend Maven (port 8080) + frontend ng serve (port 4200)
#                       en process hôte, MySQL/Keycloak en conteneurs (docker-compose.yml)
#   - deploy/worldcup.yml : backend + frontend + MySQL + Keycloak, tous en conteneurs
#
# Par défaut les volumes (données MySQL) sont conservés.
#   ./stop.sh --volumes   efface aussi les volumes (DB remise à zéro).
#
set -uo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# --- couleurs ---------------------------------------------------------------
c()  { printf "\033[1;36m%s\033[0m\n" "$*"; }
ok() { printf "\033[1;32m%s\033[0m\n" "$*"; }

DOWN_ARGS=""
if [ "${1:-}" = "--volumes" ] || [ "${1:-}" = "-v" ]; then
  DOWN_ARGS="-v"
  c "Mode --volumes : les données MySQL seront effacées."
fi

DOCKER_COMPOSE="docker compose"
$DOCKER_COMPOSE version >/dev/null 2>&1 || DOCKER_COMPOSE="docker-compose"

# --- 1. Conteneurs des deux fichiers compose --------------------------------
if command -v docker >/dev/null 2>&1; then
  c "==> Arrêt des conteneurs (deploy/worldcup.yml)..."
  $DOCKER_COMPOSE -f "$ROOT_DIR/deploy/worldcup.yml" down $DOWN_ARGS 2>/dev/null || true

  c "==> Arrêt des conteneurs (docker-compose.yml)..."
  $DOCKER_COMPOSE -f "$ROOT_DIR/docker-compose.yml" down $DOWN_ARGS 2>/dev/null || true
fi

# --- 2. Process hôte résiduels sur les ports applicatifs --------------------
# (backend Maven/Java sur 8080, frontend ng serve/Node sur 4200, laissés par
#  un start.sh interrompu mais dont les JVM/Node ont survécu)
kill_port() {
  local port="$1" name="$2"
  local pids
  pids="$(lsof -nP -tiTCP:"$port" -sTCP:LISTEN 2>/dev/null)"
  if [ -n "$pids" ]; then
    c "==> Process hôte encore sur le port $port ($name) : $pids → arrêt."
    kill $pids 2>/dev/null || true
    sleep 2
    pids="$(lsof -nP -tiTCP:"$port" -sTCP:LISTEN 2>/dev/null)"
    [ -n "$pids" ] && { kill -9 $pids 2>/dev/null || true; }
  fi
}

kill_port 8080 "backend"
kill_port 4200 "frontend"

# --- bilan ------------------------------------------------------------------
echo
busy=""
for p in 8080 4200 8081 3306; do
  if lsof -nP -iTCP:"$p" -sTCP:LISTEN >/dev/null 2>&1; then
    busy="$busy $p"
  fi
done

if [ -n "$busy" ]; then
  printf "\033[1;33mPorts encore occupés :%s\033[0m\n" "$busy"
  echo "  (vérifiez avec : lsof -nP -iTCP:8080,4200,8081,3306 -sTCP:LISTEN)"
else
  ok "Tout est arrêté — ports 8080 / 4200 / 8081 / 3306 libres."
fi
