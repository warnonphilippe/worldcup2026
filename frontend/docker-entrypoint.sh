#!/bin/sh
set -e

cat > /usr/share/nginx/html/assets/env.js << ENVEOF
window.__env = {
  apiUrl: '${API_URL:-http://localhost:8080/api}',
  keycloakUrl: '${KEYCLOAK_URL:-http://localhost:8081}',
  keycloakRealm: '${KEYCLOAK_REALM:-worldcup}',
  keycloakClientId: '${KEYCLOAK_CLIENT_ID:-worldcup-app}'
};
ENVEOF

exec "$@"
