import { Component, OnInit, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../core/api.service';
import { AuthService } from '../../core/auth.service';
import { SimulationStore } from '../../core/simulation.store';
import { ALL_PHASES, Jour, MatchDto, MatchJour, PHASE_LABELS, Phase } from '../../core/models';
import { FlagComponent } from '../../shared/flag.component';

interface EditRow {
  score1: number | null;
  score2: number | null;
}

@Component({
  selector: 'app-matches-jour',
  standalone: true,
  imports: [CommonModule, FormsModule, FlagComponent],
  templateUrl: './matches-jour.component.html',
  styleUrls: ['./matches-jour.component.css']
})
export class MatchesJourComponent implements OnInit {
  private api = inject(ApiService);
  auth = inject(AuthService);
  private store = inject(SimulationStore);

  jours: Jour[] = [];
  index = -1;
  jour: MatchJour | null = null;
  loading = false;
  loadError = '';

  /** Édition locale des scores, indexée par numéro de match. */
  edit: { [numero: number]: EditRow } = {};

  // état de l'enregistrement global
  saving = false;
  resultMsg = '';
  resultError = false;

  // état de la recherche automatique IA
  searching = false;
  searchMsg = '';
  searchError = false;

  readonly phaseLabels = PHASE_LABELS;

  ngOnInit(): void {
    this.api.jours().subscribe({
      next: (raw) => {
        // Tolère l'ancien format (tableau de chaînes) comme le nouveau ({date, phase}).
        const jours: Jour[] = (raw as unknown[]).map((j) =>
          typeof j === 'string' ? { date: j, phase: 'GROUPE' as Phase } : (j as Jour)
        );
        this.jours = jours;
        if (!jours.length) {
          this.loadError = 'Aucun jour programmé (les matches n\'ont pas de date ?).';
          return;
        }
        this.index = this.defaultIndex(jours);
        this.loadDay();
      },
      error: () => (this.loadError = 'Impossible de charger la liste des jours.')
    });
  }

  /** Aujourd'hui si un match y est programmé ; sinon le 1er jour à venir ; sinon le dernier. */
  private defaultIndex(jours: Jour[]): number {
    const today = new Date().toISOString().slice(0, 10); // comparaison ISO lexicographique
    let i = jours.findIndex((j) => j.date === today);
    if (i < 0) i = jours.findIndex((j) => j.date > today);
    if (i < 0) i = jours.length - 1;
    return i;
  }

  // ----- accès courant -----
  get current(): Jour | null {
    return this.index >= 0 ? this.jours[this.index] : null;
  }

  get currentPhaseLabel(): string {
    return this.current ? this.phaseLabels[this.current.phase] : '';
  }

  /** Libellé date FR (ex. « mardi 16 juin 2026 »). */
  get currentDateLabel(): string {
    if (!this.current?.date) return '';
    const d = new Date(this.current.date + 'T00:00:00');
    if (isNaN(d.getTime())) return this.current.date; // garde-fou : affiche la valeur brute
    return d.toLocaleDateString('fr-FR', {
      weekday: 'long', day: 'numeric', month: 'long', year: 'numeric'
    });
  }

  // ----- navigation jour à jour -----
  get hasPrevDay(): boolean { return this.index > 0; }
  get hasNextDay(): boolean { return this.index >= 0 && this.index < this.jours.length - 1; }

  prevDay(): void { if (this.hasPrevDay) { this.index--; this.loadDay(); } }
  nextDay(): void { if (this.hasNextDay) { this.index++; this.loadDay(); } }

  // ----- navigation par tour (phase) -----
  private order(p: Phase): number { return ALL_PHASES.indexOf(p); }

  /** Phase existante immédiatement supérieure / inférieure à la phase courante. */
  private targetPhase(direction: 1 | -1): Phase | null {
    if (!this.current) return null;
    const cur = this.order(this.current.phase);
    const candidates = this.jours
      .map((j) => this.order(j.phase))
      .filter((o) => direction > 0 ? o > cur : o < cur);
    if (!candidates.length) return null;
    const target = direction > 0 ? Math.min(...candidates) : Math.max(...candidates);
    return ALL_PHASES[target];
  }

  get hasNextTour(): boolean { return this.targetPhase(1) !== null; }
  get hasPrevTour(): boolean { return this.targetPhase(-1) !== null; }

  /** Saute au 1er jour de la phase suivante / précédente. */
  jumpTour(direction: 1 | -1): void {
    const phase = this.targetPhase(direction);
    if (!phase) return;
    const i = this.jours.findIndex((j) => j.phase === phase);
    if (i >= 0) { this.index = i; this.loadDay(); }
  }

  // ----- chargement / édition -----
  private loadDay(): void {
    if (!this.current) return;
    this.loading = true;
    this.resultMsg = '';
    this.searchMsg = '';
    this.api.matchesParJour(this.current.date).subscribe({
      next: (j) => {
        this.jour = j;
        this.edit = {};
        this.allMatches(j).forEach((m) => this.initRow(m));
        this.loading = false;
      },
      error: () => (this.loading = false)
    });
  }

  private initRow(m: MatchDto): void {
    this.edit[m.numero] = { score1: m.score1 ?? null, score2: m.score2 ?? null };
  }

  private allMatches(j: MatchJour): MatchDto[] {
    return [...j.groupes.flatMap((g) => g.matches), ...j.phaseFinale];
  }

  /** Un match peut être encodé si les 2 équipes sont connues. */
  encodable(m: MatchDto): boolean {
    return !!m.equipe1 && !!m.equipe2;
  }

  /**
   * Interroge l'IA (backend) pour trouver les scores du jour et pré-remplit le formulaire.
   * Les scores trouvés ne sont PAS sauvegardés automatiquement.
   */
  rechercher(): void {
    if (!this.current) return;
    this.searching = true;
    this.searchMsg = '';
    this.searchError = false;

    this.api.rechercherResultats(this.current.date).subscribe({
      next: (suggestions) => {
        this.searching = false;
        if (!suggestions.length) {
          this.searchError = false;
          this.searchMsg = 'Aucun résultat trouvé pour ce jour.';
          return;
        }
        let remplis = 0;
        for (const s of suggestions) {
          if (this.edit[s.matchNumero] !== undefined) {
            this.edit[s.matchNumero].score1 = s.score1;
            this.edit[s.matchNumero].score2 = s.score2;
            remplis++;
          }
        }
        this.searchMsg = `${remplis} score(s) pré-rempli(s) — vérifiez et enregistrez.`;
      },
      error: (err) => {
        this.searching = false;
        this.searchError = true;
        this.searchMsg = err?.status === 403
          ? 'Réservé aux ADMIN.'
          : (err?.error?.message || 'Impossible de contacter ESPN.');
      }
    });
  }

  /** Enregistre en bloc tous les matches du jour dont les 2 scores sont renseignés. */
  saveAll(): void {
    if (!this.jour) return;
    this.resultMsg = '';
    this.resultError = false;

    const payload: { matchNumero: number; score1: number; score2: number }[] = [];
    let incomplets = 0;
    for (const m of this.allMatches(this.jour)) {
      if (!this.encodable(m)) continue;
      const row = this.edit[m.numero];
      const s1 = row.score1, s2 = row.score2;
      if (s1 != null && s2 != null && s1 >= 0 && s2 >= 0) {
        payload.push({ matchNumero: m.numero, score1: s1, score2: s2 });
      } else if (s1 != null || s2 != null) {
        incomplets++;
      }
    }

    if (!payload.length) {
      this.resultError = true;
      this.resultMsg = 'Aucun score complet à enregistrer.';
      return;
    }

    this.saving = true;
    this.api.importerResultats(payload).subscribe({
      next: (updated) => {
        this.saving = false;
        this.resultError = false;
        this.resultMsg = `${updated.length} résultat(s) enregistré(s)`
          + (incomplets ? ` — ${incomplets} match(s) ignoré(s) (score incomplet).` : '.');
        this.store.reset();
        this.loadDay();
      },
      error: (err) => {
        this.saving = false;
        this.resultError = true;
        this.resultMsg = err?.status === 403
          ? 'Réservé aux ADMIN.'
          : (err?.error?.message || 'Échec de l\'enregistrement.');
      }
    });
  }
}
