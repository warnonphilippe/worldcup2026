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
  production: false,
  apiUrl: env.apiUrl ?? 'http://localhost:8080/api',
  keycloakUrl: env.keycloakUrl ?? 'http://localhost:8081',
  keycloakRealm: env.keycloakRealm ?? 'tennis',
  keycloakClientId: env.keycloakClientId ?? 'tennis-app',
};
