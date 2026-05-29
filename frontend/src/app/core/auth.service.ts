import { Injectable } from '@angular/core';
import { KeycloakService } from 'keycloak-angular';

/**
 * Thin wrapper around KeycloakService for the views.
 */
@Injectable({ providedIn: 'root' })
export class AuthService {
  constructor(private keycloak: KeycloakService) {}

  get authenticated(): boolean {
    return this.keycloak.isLoggedIn();
  }

  get username(): string | undefined {
    return this.keycloak.getKeycloakInstance()?.tokenParsed?.['preferred_username'];
  }

  get isAdmin(): boolean {
    return this.keycloak.isUserInRole('ADMIN');
  }

  login(): void {
    this.keycloak.login();
  }

  logout(): void {
    this.keycloak.logout(window.location.origin);
  }
}
