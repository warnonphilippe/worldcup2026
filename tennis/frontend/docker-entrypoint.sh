#!/bin/sh
set -e

# Inject runtime environment variables into env.js
cat > /usr/share/nginx/html/assets/env.js << ENVEOF
window.__env = {
  apiUrl: '${TENNIS_API_URL:-http://localhost:8080/api}',
  keycloakUrl: '${TENNIS_KEYCLOAK_URL:-http://localhost:8081}',
  keycloakRealm: '${TENNIS_KEYCLOAK_REALM:-tennis}',
  keycloakClientId: '${TENNIS_KEYCLOAK_CLIENT_ID:-tennis-app}'
};
ENVEOF

exec "$@"
