import { Injectable } from '@angular/core';
import { KeycloakService } from 'keycloak-angular';

@Injectable({ providedIn: 'root' })
export class AuthService {
  constructor(private keycloak: KeycloakService) {}

  isLoggedIn(): boolean {
    return this.keycloak.isLoggedIn();
  }

  hasRole(role: string): boolean {
    return this.keycloak.isUserInRole(role);
  }

  isAdmin(): boolean {
    return this.hasRole('ADMIN');
  }

  get username(): string | undefined {
    return this.keycloak.getKeycloakInstance()?.tokenParsed?.[
      'preferred_username'
    ];
  }

  login(): void {
    this.keycloak.login();
  }

  logout(): void {
    this.keycloak.logout(window.location.origin);
  }
}
