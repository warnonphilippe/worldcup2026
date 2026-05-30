import { Injectable, inject } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable, map } from 'rxjs';
import { environment } from '../../environments/environment';
import {
  Categorie,
  Joueur,
  Match,
  ResultatRequest,
  SimulationRequest,
  Tour,
} from './models';

@Injectable({ providedIn: 'root' })
export class ApiService {
  private http = inject(HttpClient);
  private base = environment.apiUrl;

  getJoueurs(categorie: Categorie): Observable<Joueur[]> {
    return this.http.get<Joueur[]>(`${this.base}/joueurs`, {
      params: { categorie },
    });
  }

  getTableau(categorie: Categorie): Observable<Tour[]> {
    return this.http.get<Tour[]>(`${this.base}/tableau`, {
      params: { categorie },
    });
  }

  simulerTableau(
    categorie: Categorie,
    req: SimulationRequest
  ): Observable<Tour[]> {
    return this.http.post<Tour[]>(`${this.base}/tableau/simulation`, req, {
      params: { categorie },
    });
  }

  getJours(): Observable<string[]> {
    return this.http
      .get<{ dates: string[] }>(`${this.base}/matches/jours`)
      .pipe(map((res) => res.dates));
  }

  getMatchesJour(date: string): Observable<Match[]> {
    return this.http.get<Match[]>(`${this.base}/matches/jour`, {
      params: { date },
    });
  }

  enregistrerResultat(
    numero: number,
    req: ResultatRequest
  ): Observable<Match> {
    return this.http.put<Match>(
      `${this.base}/matches/${numero}/resultat`,
      req
    );
  }
}
