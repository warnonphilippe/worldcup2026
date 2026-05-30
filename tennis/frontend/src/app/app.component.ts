import { Component, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink, RouterLinkActive, RouterOutlet } from '@angular/router';
import { AuthService } from './core/auth.service';
import { SimulationStore } from './core/simulation.store';

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [CommonModule, RouterOutlet, RouterLink, RouterLinkActive],
  template: `
    <header class="app-header">
      <div class="brand">
        <span class="brand-icon">🎾</span>
        <div class="brand-text">
          <h1>Roland Garros 2026</h1>
          <p class="brand-sub">Tournoi de Tennis — Suivi en direct</p>
        </div>
      </div>

      <nav class="nav-links">
        <a routerLink="/tableau" routerLinkActive="active">
          <i class="bi bi-diagram-3"></i>
          Tableau
        </a>
        <a routerLink="/programme" routerLinkActive="active">
          <i class="bi bi-calendar3"></i>
          Programme
        </a>
        <a routerLink="/joueurs" routerLinkActive="active">
          <i class="bi bi-people"></i>
          Joueurs
        </a>
      </nav>

      <div class="header-actions">
        <span class="sim-badge" *ngIf="store.hasOverrides()">
          <i class="bi bi-lightning-fill"></i> Simulation active
        </span>
        <button class="btn-ghost" *ngIf="store.hasOverrides()" (click)="store.clearOverrides()">
          Réinitialiser
        </button>
        <ng-container *ngIf="auth.isLoggedIn(); else loginTpl">
          <span class="user-chip">
            <i class="bi bi-person-circle"></i>
            {{ auth.username }}
            <span class="admin-badge" *ngIf="auth.isAdmin()">Admin</span>
          </span>
          <button class="btn-outline" (click)="auth.logout()">Déconnexion</button>
        </ng-container>
        <ng-template #loginTpl>
          <button class="btn-primary" (click)="auth.login()">Connexion</button>
        </ng-template>
      </div>
    </header>

    <main class="app-main">
      <router-outlet></router-outlet>
    </main>

    <footer class="app-footer">
      <span>Roland Garros 2026 — Simulations locales, aucune donnée enregistrée.</span>
    </footer>
  `,
  styles: [`
    :host { display: flex; flex-direction: column; min-height: 100vh; }

    .app-header {
      background: linear-gradient(135deg, #C84B31 0%, #A33B24 100%);
      color: white;
      display: flex;
      align-items: center;
      gap: 2rem;
      padding: 0 2rem;
      height: 72px;
      box-shadow: 0 3px 12px rgba(0,0,0,0.25);
      position: sticky;
      top: 0;
      z-index: 100;
    }

    .brand {
      display: flex;
      align-items: center;
      gap: 0.75rem;
      text-decoration: none;
      flex-shrink: 0;
    }

    .brand-icon { font-size: 2rem; }

    .brand-text h1 {
      font-size: 1.2rem;
      font-weight: 700;
      margin: 0;
      line-height: 1.2;
      letter-spacing: 0.5px;
    }

    .brand-sub {
      font-size: 0.7rem;
      margin: 0;
      opacity: 0.8;
      letter-spacing: 0.3px;
    }

    .nav-links {
      display: flex;
      align-items: center;
      gap: 0.25rem;
      flex: 1;
      justify-content: center;
    }

    .nav-links a {
      color: rgba(255,255,255,0.85);
      text-decoration: none;
      font-weight: 500;
      font-size: 0.9rem;
      padding: 0.5rem 1rem;
      border-radius: 6px;
      transition: all 0.2s;
      display: flex;
      align-items: center;
      gap: 0.4rem;
    }

    .nav-links a:hover { background: rgba(255,255,255,0.15); color: white; }
    .nav-links a.active {
      background: rgba(255,255,255,0.2);
      color: white;
      font-weight: 600;
    }

    .header-actions {
      display: flex;
      align-items: center;
      gap: 0.75rem;
      flex-shrink: 0;
    }

    .sim-badge {
      background: #F5A623;
      color: #7B3800;
      font-size: 0.75rem;
      font-weight: 600;
      padding: 0.3rem 0.7rem;
      border-radius: 20px;
      display: flex;
      align-items: center;
      gap: 0.3rem;
    }

    .btn-ghost {
      background: transparent;
      border: 1px solid rgba(255,255,255,0.5);
      color: white;
      font-size: 0.8rem;
      padding: 0.35rem 0.8rem;
      border-radius: 6px;
      cursor: pointer;
      transition: all 0.2s;
    }
    .btn-ghost:hover { background: rgba(255,255,255,0.15); }

    .user-chip {
      display: flex;
      align-items: center;
      gap: 0.35rem;
      font-size: 0.85rem;
      opacity: 0.9;
    }

    .admin-badge {
      background: #F5A623;
      color: #7B3800;
      font-size: 0.65rem;
      font-weight: 700;
      padding: 0.1rem 0.4rem;
      border-radius: 10px;
      text-transform: uppercase;
    }

    .btn-outline {
      background: transparent;
      border: 1.5px solid rgba(255,255,255,0.7);
      color: white;
      font-size: 0.85rem;
      font-weight: 500;
      padding: 0.4rem 1rem;
      border-radius: 6px;
      cursor: pointer;
      transition: all 0.2s;
    }
    .btn-outline:hover { background: rgba(255,255,255,0.15); }

    .btn-primary {
      background: white;
      color: #C84B31;
      border: none;
      font-size: 0.85rem;
      font-weight: 600;
      padding: 0.4rem 1.2rem;
      border-radius: 6px;
      cursor: pointer;
      transition: all 0.2s;
    }
    .btn-primary:hover { background: #FFF0EC; }

    .app-main { flex: 1; }

    .app-footer {
      background: #2C2C2C;
      color: rgba(255,255,255,0.5);
      text-align: center;
      padding: 1rem;
      font-size: 0.75rem;
    }
  `],
})
export class AppComponent {
  auth = inject(AuthService);
  store = inject(SimulationStore);
}
