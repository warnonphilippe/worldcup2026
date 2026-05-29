/**
 * Correspondance code FIFA (3 lettres) -> code drapeau flagcdn (ISO 3166-1 alpha-2,
 * + sous-codes UK pour Angleterre/Écosse). Couvre les 48 équipes du tournoi.
 */
const FIFA_TO_ISO: Record<string, string> = {
  MEX: 'mx', KOR: 'kr', RSA: 'za', CZE: 'cz',
  CAN: 'ca', SUI: 'ch', QAT: 'qa', BIH: 'ba',
  BRA: 'br', MAR: 'ma', SCO: 'gb-sct', HAI: 'ht',
  USA: 'us', PAR: 'py', AUS: 'au', TUR: 'tr',
  GER: 'de', ECU: 'ec', CIV: 'ci', CUW: 'cw',
  NED: 'nl', JPN: 'jp', TUN: 'tn', SWE: 'se',
  BEL: 'be', IRN: 'ir', EGY: 'eg', NZL: 'nz',
  ESP: 'es', URU: 'uy', KSA: 'sa', CPV: 'cv',
  FRA: 'fr', SEN: 'sn', NOR: 'no', IRQ: 'iq',
  ARG: 'ar', AUT: 'at', ALG: 'dz', JOR: 'jo',
  POR: 'pt', COL: 'co', UZB: 'uz', COD: 'cd',
  ENG: 'gb-eng', CRO: 'hr', PAN: 'pa', GHA: 'gh'
};

/** URL d'un drapeau (largeur en px : 20/40/80...), ou '' si code inconnu. */
export function flagUrl(code?: string, width = 40): string {
  if (!code) return '';
  const iso = FIFA_TO_ISO[code];
  return iso ? `https://flagcdn.com/w${width}/${iso}.png` : '';
}
