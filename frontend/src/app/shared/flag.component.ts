import { Component, Input } from '@angular/core';
import { CommonModule } from '@angular/common';
import { flagUrl } from '../core/flags';

/**
 * Affiche le drapeau d'une équipe sous forme d'image (flagcdn). En cas d'échec de
 * chargement ou de code inconnu, se rabat sur l'emoji fourni.
 */
@Component({
  selector: 'app-flag',
  standalone: true,
  imports: [CommonModule],
  template: `
    <img *ngIf="src && !failed" class="flag-img" [src]="src" [alt]="code || ''"
         loading="lazy" (error)="failed = true" />
    <span *ngIf="!src || failed" class="flag-emoji">{{ fallback }}</span>
  `,
  styles: [`
    :host { display: inline-flex; align-items: center; }
    .flag-img {
      width: 1.5em; height: 1.05em; object-fit: cover;
      border-radius: 3px; box-shadow: 0 0 0 1px rgba(0,0,0,.12);
      vertical-align: middle;
    }
    .flag-emoji { font-size: 1.1em; line-height: 1; }
  `]
})
export class FlagComponent {
  @Input() code?: string;
  @Input() fallback = '';
  failed = false;

  get src(): string {
    return flagUrl(this.code, 40);
  }
}
