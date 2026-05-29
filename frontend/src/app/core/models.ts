export interface Equipe {
  id: number;
  code: string;
  nom: string;
  confederation?: string;
  drapeau?: string;
}

export interface ClassementLigne {
  position: number;
  equipe: Equipe;
  joues: number;
  gagnes: number;
  nuls: number;
  perdus: number;
  butsPour: number;
  butsContre: number;
  difference: number;
  points: number;
}

export interface GroupeClassement {
  groupeId: number;
  lettre: string;
  simule: boolean;
  classement: ClassementLigne[];
}

export type Phase = 'GROUPE' | 'R32' | 'R16' | 'QF' | 'SF' | 'THIRD_PLACE' | 'FINALE';

export interface MatchDto {
  id: number;
  numero: number;
  phase: Phase;
  groupeLettre?: string;
  equipe1?: Equipe;
  equipe2?: Equipe;
  label1?: string;
  label2?: string;
  stade?: string;
  ville?: string;
  dateMatch?: string;
  score1?: number;
  score2?: number;
  joue: boolean;
}

export interface Bracket {
  simule: boolean;
  phases: { [phase: string]: MatchDto[] };
}

export interface SimulationRequest {
  ordresGroupes: { [lettre: string]: number[] };
  vainqueurs: { [numero: number]: number };
}

export interface SimulationResult {
  groupes: GroupeClassement[];
  bracket: Bracket;
}

export interface Jour {
  date: string;
  phase: Phase;
}

export interface GroupeMatches {
  lettre: string;
  matches: MatchDto[];
}

export interface MatchJour {
  date: string;
  groupes: GroupeMatches[];
  phaseFinale: MatchDto[];
}

export const PHASE_LABELS: { [k in Phase]: string } = {
  GROUPE: 'Phase de groupes',
  R32: '16es de finale (Round of 32)',
  R16: '8es de finale',
  QF: 'Quarts de finale',
  SF: 'Demi-finales',
  THIRD_PLACE: 'Match 3e place',
  FINALE: 'Finale'
};

export const PHASE_ORDER: Phase[] = ['R32', 'R16', 'QF', 'SF', 'THIRD_PLACE', 'FINALE'];

/** Ordre complet des phases (groupes inclus), pour la navigation par tour. */
export const ALL_PHASES: Phase[] = ['GROUPE', 'R32', 'R16', 'QF', 'SF', 'THIRD_PLACE', 'FINALE'];
