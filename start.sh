#!/usr/bin/env bash
#
# Démarre toute l'application World Cup 2026 :
#   1. Conteneurs Docker (MySQL + Keycloak)
#   2. Backend Spring Boot
#   3. Frontend Angular
#
# Ctrl+C arrête le backend et le frontend. Les conteneurs Docker restent actifs
# (utilisez « docker compose down » pour les arrêter, « -v » pour effacer la DB).
#
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

LOG_DIR="$ROOT_DIR/logs"
mkdir -p "$LOG_DIR"

BACKEND_PID=""
FRONTEND_PID=""

# --- couleurs ---------------------------------------------------------------
c()  { printf "\033[1;36m%s\033[0m\n" "$*"; }   # info
ok() { printf "\033[1;32m%s\033[0m\n" "$*"; }   # success
err(){ printf "\033[1;31m%s\033[0m\n" "$*"; }   # error

# --- arrêt propre -----------------------------------------------------------
cleanup() {
  echo
  c "Arrêt des processus applicatifs..."
  [ -n "$FRONTEND_PID" ] && kill "$FRONTEND_PID" 2>/dev/null || true
  [ -n "$BACKEND_PID" ]  && kill "$BACKEND_PID"  2>/dev/null || true
  wait 2>/dev/null || true
  ok "Backend et frontend arrêtés."
  echo "   Les conteneurs Docker tournent toujours → 'docker compose down' pour les stopper."
}
trap cleanup INT TERM

# --- prérequis --------------------------------------------------------------
command -v docker >/dev/null  || { err "Docker est requis."; exit 1; }
command -v java   >/dev/null  || { err "Java 21 est requis."; exit 1; }
command -v npm    >/dev/null  || { err "Node.js / npm est requis."; exit 1; }

DOCKER_COMPOSE="docker compose"
$DOCKER_COMPOSE version >/dev/null 2>&1 || DOCKER_COMPOSE="docker-compose"

# --- résolution d'un Maven >= 3.6.3 ----------------------------------------
# Le plugin compiler de Spring Boot 3.3 exige Maven 3.6.3+. Si le mvn du système
# est trop ancien (ou absent), on installe localement Maven 3.9.9 dans .tools/.
MVN_MIN="3.6.3"
TOOLS_DIR="$ROOT_DIR/.tools"
MAVEN_VERSION="3.9.9"
MAVEN_HOME="$TOOLS_DIR/apache-maven-$MAVEN_VERSION"

version_ge() { [ "$(printf '%s\n%s' "$1" "$2" | sort -V | head -1)" = "$2" ]; }

resolve_maven() {
  if command -v mvn >/dev/null 2>&1; then
    local v
    v="$(mvn -version 2>/dev/null | sed -n 's/Apache Maven \([0-9.]*\).*/\1/p' | head -1)"
    if [ -n "$v" ] && version_ge "$v" "$MVN_MIN"; then
      MVN="mvn"; return
    fi
    c "Maven $v détecté (< $MVN_MIN) → installation locale de Maven $MAVEN_VERSION."
  else
    c "Maven absent → installation locale de Maven $MAVEN_VERSION."
  fi
  if [ ! -x "$MAVEN_HOME/bin/mvn" ]; then
    mkdir -p "$TOOLS_DIR"
    local url="https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/$MAVEN_VERSION/apache-maven-$MAVEN_VERSION-bin.tar.gz"
    c "Téléchargement de Maven $MAVEN_VERSION..."
    curl -fsSL -o "$TOOLS_DIR/maven.tar.gz" "$url"
    tar xzf "$TOOLS_DIR/maven.tar.gz" -C "$TOOLS_DIR"
    rm -f "$TOOLS_DIR/maven.tar.gz"
  fi
  MVN="$MAVEN_HOME/bin/mvn"
}

# --- attente de disponibilité d'une URL ------------------------------------
wait_for_url() {
  local url="$1" name="$2" tries="${3:-60}" i=1
  c "Attente de $name ($url)..."
  while [ "$i" -le "$tries" ]; do
    if curl -fsS -o /dev/null "$url" 2>/dev/null; then
      ok "$name est prêt."
      return 0
    fi
    sleep 3; i=$((i+1))
  done
  err "$name n'a pas répondu après $((tries*3))s. Voir les logs."
  return 1
}

# ============================================================================
# 1. Docker : MySQL + Keycloak
# ============================================================================
c "==> Démarrage des conteneurs (MySQL + Keycloak)..."
$DOCKER_COMPOSE up -d mysql keycloak

# Keycloak doit être prêt avant le backend (issuer-uri résolu au démarrage).
wait_for_url "http://localhost:8081/realms/worldcup" "Keycloak (realm worldcup)" 80

# ============================================================================
# 2. Backend Spring Boot
# ============================================================================
resolve_maven
c "==> Démarrage du backend (Maven : $MVN)..."
(
  cd "$ROOT_DIR/backend"
  "$MVN" -q spring-boot:run
) > "$LOG_DIR/backend.log" 2>&1 &
BACKEND_PID=$!
echo "   Logs backend  : $LOG_DIR/backend.log"

wait_for_url "http://localhost:8080/actuator/health" "Backend Spring Boot" 80

# ============================================================================
# 3. Frontend Angular
# ============================================================================
c "==> Préparation du frontend..."
(
  cd "$ROOT_DIR/frontend"
  [ -d node_modules ] || npm install --no-audit --no-fund
  npm start
) > "$LOG_DIR/frontend.log" 2>&1 &
FRONTEND_PID=$!
echo "   Logs frontend : $LOG_DIR/frontend.log"

wait_for_url "http://localhost:4200" "Frontend Angular" 80 || true

# ============================================================================
echo
ok "========================================================"
ok " World Cup 2026 — tout est lancé !"
ok "========================================================"
echo "  Frontend   : http://localhost:4200"
echo "  API        : http://localhost:8080/api"
echo "  Swagger    : http://localhost:8080/swagger-ui.html"
echo "  Keycloak   : http://localhost:8081  (admin / admin)"
echo
echo "  Ctrl+C pour arrêter le backend et le frontend."
echo

# Garde le script vivant tant que les processus tournent.
wait
