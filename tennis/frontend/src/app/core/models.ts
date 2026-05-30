export type Categorie = 'MESSIEURS' | 'DAMES';
export type Phase =
  | 'PREMIER_TOUR'
  | 'DEUXIEME_TOUR'
  | 'TROISIEME_TOUR'
  | 'HUITIEME'
  | 'QUART'
  | 'DEMI'
  | 'FINALE';

export interface Joueur {
  id: number;
  prenom: string;
  nom: string;
  nationalite: string;
  code: string;
  drapeau: string;
  classement: number;
  teteDeSerie: number | null;
  categorie: Categorie;
}

export interface Match {
  numero: number;
  phase: Phase;
  categorie: Categorie;
  joueur1: Joueur | null;
  joueur2: Joueur | null;
  terrain: string | null;
  dateMatch: string | null;
  score: string | null;
  vainqueur: Joueur | null;
  joue: boolean;
}

export interface Tour {
  phase: Phase;
  phaseLibelle: string;
  matches: Match[];
}

export interface SimulationRequest {
  winnersOverrides: Record<number, number>; // matchNumero -> joueurId
}

export interface ResultatRequest {
  score: string;
  vainqueurId: number;
}
