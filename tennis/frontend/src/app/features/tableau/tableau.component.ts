import {
  Component,
  OnInit,
  inject,
  signal,
  computed,
  effect,
} from '@angular/core';
import { CommonModule } from '@angular/common';
import { ApiService } from '../../core/api.service';
import { SimulationStore } from '../../core/simulation.store';
import { Categorie, Joueur, Match, Phase, Tour } from '../../core/models';

@Component({
  selector: 'app-tableau',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './tableau.component.html',
  styleUrls: ['./tableau.component.css'],
})
export class TableauComponent implements OnInit {
  private api = inject(ApiService);
  private store = inject(SimulationStore);

  activeCategorie = signal<Categorie>('MESSIEURS');
  tours = signal<Tour[]>([]);
  loading = signal(false);
  error = signal<string | null>(null);

  premierTour = computed<Tour | null>(() => {
    return this.tours().find((t) => t.phase === 'PREMIER_TOUR') ?? null;
  });

  bracketTours = computed<Tour[]>(() => {
    return this.tours().filter((t) => t.phase !== 'PREMIER_TOUR');
  });

  ngOnInit(): void {
    this.loadTableau();
    effect(
      () => {
        this.activeCategorie();
        this.loadTableau();
      },
      { injector: (this as any)['_injector'] ?? undefined, allowSignalWrites: true }
    );
  }

  setCategorie(cat: Categorie): void {
    this.activeCategorie.set(cat);
    this.store.clearOverrides();
    this.loadTableau();
  }

  loadTableau(): void {
    this.loading.set(true);
    this.error.set(null);

    const overrides = this.store.getOverridesAsObject();
    const hasOverrides = Object.keys(overrides).length > 0;

    if (hasOverrides) {
      this.api
        .simulerTableau(this.activeCategorie(), { winnersOverrides: overrides })
        .subscribe({
          next: (tours) => {
            this.tours.set(tours);
            this.loading.set(false);
          },
          error: (err) => {
            this.error.set('Erreur lors du chargement du tableau');
            this.loading.set(false);
            console.error(err);
          },
        });
    } else {
      this.api.getTableau(this.activeCategorie()).subscribe({
        next: (tours) => {
          this.tours.set(tours);
          this.loading.set(false);
        },
        error: (err) => {
          this.error.set('Erreur lors du chargement du tableau');
          this.loading.set(false);
          console.error(err);
        },
      });
    }
  }

  pickWinner(matchNumero: number, joueur: Joueur): void {
    this.store.pickWinner(matchNumero, joueur.id);
    this.simuler();
  }

  private simuler(): void {
    this.loading.set(true);
    const overrides = this.store.getOverridesAsObject();
    this.api
      .simulerTableau(this.activeCategorie(), { winnersOverrides: overrides })
      .subscribe({
        next: (tours) => {
          this.tours.set(tours);
          this.loading.set(false);
        },
        error: (err) => {
          this.error.set('Erreur lors de la simulation');
          this.loading.set(false);
          console.error(err);
        },
      });
  }

  isPickedWinner(match: Match, joueur: Joueur): boolean {
    const overrides = this.store.getOverridesAsObject();
    return overrides[match.numero] === joueur.id;
  }

  isActualWinner(match: Match, joueur: Joueur): boolean {
    return match.joue && match.vainqueur?.id === joueur.id;
  }

  formatSeed(teteDeSerie: number | null): string {
    return teteDeSerie ? `(${teteDeSerie})` : '';
  }

  joueurDisplay(joueur: Joueur | null): string {
    if (!joueur) return 'À déterminer';
    const seed = joueur.teteDeSerie ? ` (${joueur.teteDeSerie})` : '';
    return `${joueur.drapeau} ${joueur.prenom} ${joueur.nom}${seed}`;
  }

  formatDate(dateStr: string | null): string {
    if (!dateStr) return '';
    const d = new Date(dateStr);
    return d.toLocaleDateString('fr-FR', {
      day: '2-digit',
      month: '2-digit',
    });
  }

  trackByPhase(_: number, tour: Tour): string {
    return tour.phase;
  }

  trackByMatch(_: number, match: Match): number {
    return match.numero;
  }
}
