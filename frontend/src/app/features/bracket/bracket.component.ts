import { Component, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { SimulationStore } from '../../core/simulation.store';
import { MatchDto, Phase, PHASE_LABELS, PHASE_ORDER } from '../../core/models';
import { FlagComponent } from '../../shared/flag.component';

@Component({
  selector: 'app-bracket',
  standalone: true,
  imports: [CommonModule, FlagComponent],
  templateUrl: './bracket.component.html',
  styleUrls: ['./bracket.component.css']
})
export class BracketComponent {
  store = inject(SimulationStore);

  readonly phaseOrder = PHASE_ORDER;
  readonly phaseLabels = PHASE_LABELS;

  /** Local mirror of the user's winner picks, for highlighting. */
  picks: { [numero: number]: number } = {};

  phases(): Phase[] {
    const b = this.store.bracket();
    if (!b) return [];
    return this.phaseOrder.filter((p) => b.phases[p]?.length);
  }

  matches(phase: Phase): MatchDto[] {
    return this.store.bracket()?.phases[phase] ?? [];
  }

  /** A side can be picked when both participants are known and the match isn't played. */
  canPick(m: MatchDto): boolean {
    return !m.joue && !!m.equipe1 && !!m.equipe2;
  }

  pick(m: MatchDto, equipeId: number): void {
    this.picks = { ...this.picks, [m.numero]: equipeId };
    this.store.pickWinner(m.numero, equipeId);
  }

  isWinner(m: MatchDto, side: 1 | 2): boolean {
    const team = side === 1 ? m.equipe1 : m.equipe2;
    if (!team) return false;
    if (m.joue && m.score1 != null && m.score2 != null) {
      return side === 1 ? m.score1 > m.score2 : m.score2 > m.score1;
    }
    return this.picks[m.numero] === team.id;
  }
}
