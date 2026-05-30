import { Injectable, signal, computed } from '@angular/core';

@Injectable({ providedIn: 'root' })
export class SimulationStore {
  private _winnersOverrides = signal<Map<number, number>>(new Map());

  readonly winnersOverrides = computed(() => this._winnersOverrides());

  pickWinner(matchNumero: number, joueurId: number): void {
    const current = new Map(this._winnersOverrides());
    current.set(matchNumero, joueurId);
    this._winnersOverrides.set(current);
  }

  clearOverrides(): void {
    this._winnersOverrides.set(new Map());
  }

  getOverridesAsObject(): Record<number, number> {
    const obj: Record<number, number> = {};
    this._winnersOverrides().forEach((joueurId, matchNumero) => {
      obj[matchNumero] = joueurId;
    });
    return obj;
  }

  hasOverrides(): boolean {
    return this._winnersOverrides().size > 0;
  }
}
