import { HttpClient } from '@angular/common/http';
import { Injectable } from '@angular/core';
import { Observable } from 'rxjs';
import { environment } from '../../environments/environment';
import {
  Bracket, GroupeClassement, Jour, MatchDto, MatchJour, SimulationRequest, SimulationResult
} from './models';

@Injectable({ providedIn: 'root' })
export class ApiService {
  private readonly base = environment.apiUrl;

  constructor(private http: HttpClient) {}

  classements(): Observable<GroupeClassement[]> {
    return this.http.get<GroupeClassement[]>(`${this.base}/groupes/classements`);
  }

  matchesGroupe(lettre: string): Observable<MatchDto[]> {
    return this.http.get<MatchDto[]>(`${this.base}/groupes/${lettre}/matches`);
  }

  bracket(): Observable<Bracket> {
    return this.http.get<Bracket>(`${this.base}/bracket`);
  }

  simuler(request: SimulationRequest): Observable<SimulationResult> {
    return this.http.post<SimulationResult>(`${this.base}/simulation`, request);
  }

  importerResultats(resultats: { matchNumero: number; score1: number; score2: number }[]): Observable<MatchDto[]> {
    return this.http.post<MatchDto[]>(`${this.base}/matches/import`, resultats);
  }

  jours(): Observable<Jour[]> {
    return this.http.get<Jour[]>(`${this.base}/matches/jours`);
  }

  matchesParJour(date: string): Observable<MatchJour> {
    return this.http.get<MatchJour>(`${this.base}/matches/jour`, { params: { date } });
  }

  encoderResultat(numero: number, score1: number, score2: number): Observable<MatchDto> {
    return this.http.put<MatchDto>(`${this.base}/matches/${numero}/resultat`, { score1, score2 });
  }

  rechercherResultats(date: string): Observable<{ matchNumero: number; score1: number; score2: number }[]> {
    return this.http.get<{ matchNumero: number; score1: number; score2: number }[]>(
      `${this.base}/matches/resultats-auto`, { params: { date } }
    );
  }
}
