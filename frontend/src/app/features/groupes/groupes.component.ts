import { Component, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../core/api.service';
import { AuthService } from '../../core/auth.service';
import { SimulationStore } from '../../core/simulation.store';
import { ClassementLigne, GroupeClassement, MatchDto } from '../../core/models';
import { FlagComponent } from '../../shared/flag.component';

@Component({
  selector: 'app-groupes',
  standalone: true,
  imports: [CommonModule, FormsModule, FlagComponent],
  templateUrl: './groupes.component.html',
  styleUrls: ['./groupes.component.css']
})
export class GroupesComponent {
  store = inject(SimulationStore);
  auth = inject(AuthService);
  private api = inject(ApiService);

  // drag & drop state
  private dragGroupe: string | null = null;
  private dragIndex: number | null = null;

  // expanded matches per group
  matchesByGroupe: { [lettre: string]: MatchDto[] } = {};
  expanded: { [lettre: string]: boolean } = {};

  // admin import
  importText = '';
  importMessage = '';
  importError = false;

  trackGroupe = (_: number, g: GroupeClassement) => g.lettre;
  trackLigne = (_: number, l: ClassementLigne) => l.equipe.id;

  // ----- drag & drop -----

  onDragStart(lettre: string, index: number): void {
    this.dragGroupe = lettre;
    this.dragIndex = index;
  }

  onDragOver(event: DragEvent): void {
    event.preventDefault();
  }

  onDrop(groupe: GroupeClassement, targetIndex: number): void {
    if (this.dragGroupe !== groupe.lettre || this.dragIndex === null) {
      return;
    }
    const ids = groupe.classement.map((l) => l.equipe.id);
    const [moved] = ids.splice(this.dragIndex, 1);
    ids.splice(targetIndex, 0, moved);
    this.dragGroupe = null;
    this.dragIndex = null;
    this.store.reorderGroupe(groupe.lettre, ids);
  }

  // ----- group matches -----

  toggleMatches(lettre: string): void {
    this.expanded[lettre] = !this.expanded[lettre];
    if (this.expanded[lettre] && !this.matchesByGroupe[lettre]) {
      this.api.matchesGroupe(lettre).subscribe((m) => (this.matchesByGroupe[lettre] = m));
    }
  }

  // ----- admin import -----

  importer(): void {
    this.importMessage = '';
    this.importError = false;
    let payload: { matchNumero: number; score1: number; score2: number }[];
    try {
      payload = JSON.parse(this.importText);
    } catch {
      this.importError = true;
      this.importMessage = 'JSON invalide.';
      return;
    }
    this.api.importerResultats(payload).subscribe({
      next: (res) => {
        this.importMessage = `${res.length} résultat(s) importé(s).`;
        this.importText = '';
        this.store.reset();
      },
      error: (err) => {
        this.importError = true;
        this.importMessage = err?.error?.message || 'Échec de l\'import (droits ADMIN requis ?).';
      }
    });
  }
}
