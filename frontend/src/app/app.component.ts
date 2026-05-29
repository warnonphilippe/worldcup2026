import { Component, OnInit, inject } from '@angular/core';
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
        <span class="cup">🏆</span>
        <div>
          <h1>Coupe du Monde 2026</h1>
          <p>Simulateur de groupes &amp; tableau final</p>
        </div>
      </div>

      <nav class="tabs">
        <a routerLink="/groupes" routerLinkActive="active">Groupes</a>
        <a routerLink="/jour" routerLinkActive="active">Matchs du jour</a>
        <a routerLink="/tableau" routerLinkActive="active">Tableau final</a>
      </nav>

      <div class="actions">
        <span class="sim-badge" *ngIf="store.simulation()">● Simulation en cours</span>
        <button class="btn ghost" *ngIf="store.simulation()" (click)="store.reset()">
          Réinitialiser
        </button>
        <button class="icon-btn" (click)="toggleTheme()" [title]="dark ? 'Mode clair' : 'Mode sombre'">
          {{ dark ? '☀️' : '🌙' }}
        </button>
        <ng-container *ngIf="auth.authenticated; else loginTpl">
          <span class="user">{{ auth.username }}<small *ngIf="auth.isAdmin"> · ADMIN</small></span>
          <button class="btn" (click)="auth.logout()">Déconnexion</button>
        </ng-container>
        <ng-template #loginTpl>
          <button class="btn" (click)="auth.login()">Connexion</button>
        </ng-template>
      </div>
    </header>

    <main class="content">
      <router-outlet></router-outlet>
    </main>

    <footer class="app-footer">
      <span>Données réelles vs simulation locale — rien n'est enregistré lors d'une simulation.</span>
    </footer>
  `
})
export class AppComponent implements OnInit {
  auth = inject(AuthService);
  store = inject(SimulationStore);

  dark = false;

  ngOnInit(): void {
    this.store.loadReal();
    const saved = localStorage.getItem('theme');
    const prefersDark = window.matchMedia?.('(prefers-color-scheme: dark)').matches;
    this.dark = saved ? saved === 'dark' : !!prefersDark;
    this.applyTheme();
  }

  toggleTheme(): void {
    this.dark = !this.dark;
    localStorage.setItem('theme', this.dark ? 'dark' : 'light');
    this.applyTheme();
  }

  private applyTheme(): void {
    document.documentElement.setAttribute('data-theme', this.dark ? 'dark' : 'light');
  }
}
