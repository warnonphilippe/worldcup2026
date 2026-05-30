import { Component, OnInit, inject, signal, computed } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../core/api.service';
import { Categorie, Joueur } from '../../core/models';

type SortKey = 'seed' | 'ranking';

@Component({
  selector: 'app-joueurs',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './joueurs.component.html',
  styleUrls: ['./joueurs.component.css'],
})
export class JoueursComponent implements OnInit {
  private api = inject(ApiService);

  activeCategorie = signal<Categorie>('MESSIEURS');
  allJoueurs = signal<Joueur[]>([]);
  loading = signal(false);
  error = signal<string | null>(null);
  seedsOnly = signal(false);
  sortKey = signal<SortKey>('seed');
  searchQuery = signal('');

  filteredJoueurs = computed<Joueur[]>(() => {
    let list = this.allJoueurs();

    // Filter seeds only
    if (this.seedsOnly()) {
      list = list.filter((j) => j.teteDeSerie !== null);
    }

    // Filter by search
    const q = this.searchQuery().toLowerCase().trim();
    if (q) {
      list = list.filter(
        (j) =>
          j.nom.toLowerCase().includes(q) ||
          j.prenom.toLowerCase().includes(q) ||
          j.nationalite.toLowerCase().includes(q)
      );
    }

    // Sort
    if (this.sortKey() === 'seed') {
      list = [...list].sort((a, b) => {
        if (a.teteDeSerie === null && b.teteDeSerie === null) return a.classement - b.classement;
        if (a.teteDeSerie === null) return 1;
        if (b.teteDeSerie === null) return -1;
        return a.teteDeSerie - b.teteDeSerie;
      });
    } else {
      list = [...list].sort((a, b) => a.classement - b.classement);
    }

    return list;
  });

  seedCount = computed(() => this.allJoueurs().filter((j) => j.teteDeSerie !== null).length);

  ngOnInit(): void {
    this.loadJoueurs();
  }

  setCategorie(cat: Categorie): void {
    this.activeCategorie.set(cat);
    this.loadJoueurs();
  }

  private loadJoueurs(): void {
    this.loading.set(true);
    this.error.set(null);
    this.api.getJoueurs(this.activeCategorie()).subscribe({
      next: (joueurs) => {
        this.allJoueurs.set(joueurs);
        this.loading.set(false);
      },
      error: (err) => {
        this.error.set('Erreur lors du chargement des joueurs');
        this.loading.set(false);
        console.error(err);
      },
    });
  }

  setSeedsOnly(value: boolean): void {
    this.seedsOnly.set(value);
  }

  setSortKey(key: SortKey): void {
    this.sortKey.set(key);
  }

  setSearch(q: string): void {
    this.searchQuery.set(q);
  }
}
