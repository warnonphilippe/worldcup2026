import { Routes } from '@angular/router';

export const routes: Routes = [
  { path: '', redirectTo: '/tableau', pathMatch: 'full' },
  {
    path: 'tableau',
    loadComponent: () =>
      import('./features/tableau/tableau.component').then(
        (m) => m.TableauComponent
      ),
  },
  {
    path: 'programme',
    loadComponent: () =>
      import('./features/programme/programme.component').then(
        (m) => m.ProgrammeComponent
      ),
  },
  {
    path: 'joueurs',
    loadComponent: () =>
      import('./features/joueurs/joueurs.component').then(
        (m) => m.JoueursComponent
      ),
  },
];
