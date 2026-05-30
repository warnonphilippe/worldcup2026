import { Component, OnInit, inject, signal, computed } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../core/api.service';
import { AuthService } from '../../core/auth.service';
import { Match, ResultatRequest } from '../../core/models';

interface MatchParTerrain {
  terrain: string;
  matches: Match[];
}

interface ResultatForm {
  matchNumero: number;
  score: string;
  vainqueurId: number | null;
  saving: boolean;
  error: string | null;
}

@Component({
  selector: 'app-programme',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './programme.component.html',
  styleUrls: ['./programme.component.css'],
})
export class ProgrammeComponent implements OnInit {
  private api = inject(ApiService);
  auth = inject(AuthService);

  dates = signal<string[]>([]);
  selectedDate = signal<string | null>(null);
  matches = signal<Match[]>([]);
  loading = signal(false);
  loadingDates = signal(false);
  error = signal<string | null>(null);

  // Inline resultat forms per match
  openForms = signal<Map<number, ResultatForm>>(new Map());

  matchesParTerrain = computed<MatchParTerrain[]>(() => {
    const map = new Map<string, Match[]>();
    for (const m of this.matches()) {
      const terrain = m.terrain ?? 'Court non défini';
      const existing = map.get(terrain) ?? [];
      map.set(terrain, [...existing, m]);
    }
    const result: MatchParTerrain[] = [];
    map.forEach((mts, terrain) => result.push({ terrain, matches: mts }));
    return result;
  });

  ngOnInit(): void {
    this.loadDates();
  }

  private loadDates(): void {
    this.loadingDates.set(true);
    this.api.getJours().subscribe({
      next: (dates) => {
        this.dates.set(dates);
        if (dates.length > 0) {
          this.selectedDate.set(dates[0]);
          this.loadMatches(dates[0]);
        }
        this.loadingDates.set(false);
      },
      error: (err) => {
        this.error.set('Erreur lors du chargement des dates');
        this.loadingDates.set(false);
        console.error(err);
      },
    });
  }

  selectDate(date: string): void {
    this.selectedDate.set(date);
    this.openForms.set(new Map());
    this.loadMatches(date);
  }

  private loadMatches(date: string): void {
    this.loading.set(true);
    this.error.set(null);
    this.api.getMatchesJour(date).subscribe({
      next: (matches) => {
        this.matches.set(matches);
        this.loading.set(false);
      },
      error: (err) => {
        this.error.set('Erreur lors du chargement des matches');
        this.loading.set(false);
        console.error(err);
      },
    });
  }

  formatDateChip(dateStr: string): string {
    // Expects ISO date string like "2026-05-25"
    const d = new Date(dateStr + 'T00:00:00');
    return d.toLocaleDateString('fr-FR', { day: '2-digit', month: '2-digit' });
  }

  formatDateFull(dateStr: string): string {
    const d = new Date(dateStr + 'T00:00:00');
    return d.toLocaleDateString('fr-FR', {
      weekday: 'long',
      day: '2-digit',
      month: 'long',
      year: 'numeric',
    });
  }

  formatTime(dateStr: string | null): string {
    if (!dateStr) return '';
    const d = new Date(dateStr);
    return d.toLocaleTimeString('fr-FR', {
      hour: '2-digit',
      minute: '2-digit',
    });
  }

  toggleResultatForm(match: Match): void {
    const forms = new Map(this.openForms());
    if (forms.has(match.numero)) {
      forms.delete(match.numero);
    } else {
      forms.set(match.numero, {
        matchNumero: match.numero,
        score: '',
        vainqueurId: null,
        saving: false,
        error: null,
      });
    }
    this.openForms.set(forms);
  }

  getForm(matchNumero: number): ResultatForm | null {
    return this.openForms().get(matchNumero) ?? null;
  }

  updateFormScore(matchNumero: number, score: string): void {
    const forms = new Map(this.openForms());
    const form = forms.get(matchNumero);
    if (form) {
      forms.set(matchNumero, { ...form, score });
      this.openForms.set(forms);
    }
  }

  updateFormVainqueur(matchNumero: number, id: number): void {
    const forms = new Map(this.openForms());
    const form = forms.get(matchNumero);
    if (form) {
      forms.set(matchNumero, { ...form, vainqueurId: id });
      this.openForms.set(forms);
    }
  }

  saveResultat(match: Match): void {
    const form = this.getForm(match.numero);
    if (!form || !form.score || form.vainqueurId === null) return;

    const req: ResultatRequest = {
      score: form.score,
      vainqueurId: form.vainqueurId,
    };

    const forms = new Map(this.openForms());
    forms.set(match.numero, { ...form, saving: true, error: null });
    this.openForms.set(forms);

    this.api.enregistrerResultat(match.numero, req).subscribe({
      next: (updatedMatch) => {
        // Update match in list
        this.matches.update((list) =>
          list.map((m) => (m.numero === updatedMatch.numero ? updatedMatch : m))
        );
        const newForms = new Map(this.openForms());
        newForms.delete(match.numero);
        this.openForms.set(newForms);
      },
      error: (err) => {
        const newForms = new Map(this.openForms());
        const current = newForms.get(match.numero);
        if (current) {
          newForms.set(match.numero, {
            ...current,
            saving: false,
            error: 'Erreur lors de l\'enregistrement',
          });
          this.openForms.set(newForms);
        }
        console.error(err);
      },
    });
  }

  phaseLabel(phase: string): string {
    const labels: Record<string, string> = {
      PREMIER_TOUR: '1er Tour',
      DEUXIEME_TOUR: '2e Tour',
      TROISIEME_TOUR: '3e Tour',
      HUITIEME: 'Huitième de finale',
      QUART: 'Quart de finale',
      DEMI: 'Demi-finale',
      FINALE: 'Finale',
    };
    return labels[phase] ?? phase;
  }
}
