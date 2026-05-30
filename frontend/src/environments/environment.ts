declare global {
  interface Window {
    __env?: {
      apiUrl?: string;
      keycloakUrl?: string;
      keycloakRealm?: string;
      keycloakClientId?: string;
    };
  }
}

const env = window.__env ?? {};

export const environment = {
  apiUrl: env.apiUrl ?? 'http://localhost:8080/api',
  keycloak: {
    url: env.keycloakUrl ?? 'http://localhost:8081',
    realm: env.keycloakRealm ?? 'worldcup',
    clientId: env.keycloakClientId ?? 'worldcup-app'
  }
};
