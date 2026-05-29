import { Injectable, computed, signal } from '@angular/core';
import { forkJoin } from 'rxjs';
import { ApiService } from './api.service';
import { Bracket, GroupeClassement, SimulationRequest } from './models';

/**
 * Holds the current simulation state (group ordering overrides + manual winner picks) and
 * keeps the standings and bracket in sync by re-querying the backend. Nothing is persisted
 * server-side: as soon as any override exists, the views switch to "simulation" mode.
 */
@Injectable({ providedIn: 'root' })
export class SimulationStore {
  private readonly _groupes = signal<GroupeClassement[]>([]);
  private readonly _bracket = signal<Bracket | null>(null);
  private readonly _loading = signal<boolean>(false);

  private ordresGroupes: { [lettre: string]: number[] } = {};
  private vainqueurs: { [numero: number]: number } = {};

  readonly groupes = this._groupes.asReadonly();
  readonly bracket = this._bracket.asReadonly();
  readonly loading = this._loading.asReadonly();
  readonly simulation = computed(() =>
    Object.keys(this.ordresGroupes).length > 0 || Object.keys(this.vainqueurs).length > 0
  );

  constructor(private api: ApiService) {}

  /** Load the real, persisted state. */
  loadReal(): void {
    this.ordresGroupes = {};
    this.vainqueurs = {};
    this._loading.set(true);
    forkJoin({ groupes: this.api.classements(), bracket: this.api.bracket() }).subscribe({
      next: ({ groupes, bracket }) => {
        this._groupes.set(groupes);
        this._bracket.set(bracket);
        this._loading.set(false);
      },
      error: () => this._loading.set(false)
    });
  }

  /** Override the ordering of one group (drag & drop) then re-simulate. */
  reorderGroupe(lettre: string, idsOrdered: number[]): void {
    this.ordresGroupes = { ...this.ordresGroupes, [lettre]: idsOrdered };
    this.resimuler();
  }

  /** Pick the winner of a knockout match whose result is unknown. */
  pickWinner(numero: number, equipeId: number): void {
    this.vainqueurs = { ...this.vainqueurs, [numero]: equipeId };
    this.resimuler();
  }

  /** Drop a manual winner pick (e.g. user changed their mind upstream). */
  clearWinner(numero: number): void {
    const next = { ...this.vainqueurs };
    delete next[numero];
    this.vainqueurs = next;
    this.resimuler();
  }

  /** Discard all overrides and reload the real state. */
  reset(): void {
    this.loadReal();
  }

  private resimuler(): void {
    const request: SimulationRequest = {
      ordresGroupes: this.ordresGroupes,
      vainqueurs: this.vainqueurs
    };
    this._loading.set(true);
    this.api.simuler(request).subscribe({
      next: (res) => {
        this._groupes.set(res.groupes);
        this._bracket.set(res.bracket);
        this._loading.set(false);
      },
      error: () => this._loading.set(false)
    });
  }
}
