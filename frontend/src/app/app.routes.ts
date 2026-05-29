import { Routes } from '@angular/router';
import { GroupesComponent } from './features/groupes/groupes.component';
import { BracketComponent } from './features/bracket/bracket.component';
import { MatchesJourComponent } from './features/jour/matches-jour.component';

export const routes: Routes = [
  { path: '', pathMatch: 'full', redirectTo: 'groupes' },
  { path: 'groupes', component: GroupesComponent },
  { path: 'jour', component: MatchesJourComponent },
  { path: 'tableau', component: BracketComponent },
  { path: '**', redirectTo: 'groupes' }
];
