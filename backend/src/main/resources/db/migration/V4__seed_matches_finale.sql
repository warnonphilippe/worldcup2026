-- ===========================================================================
-- Tableau à élimination directe — STRUCTURE OFFICIELLE FIFA 2026
-- (numéros de match 73 à 104, source : Wikipedia « 2026 FIFA World Cup
--  knockout stage », conforme au calendrier FIFA).
--
-- Références de slot résolues à l'exécution (voir BracketService) :
--   1X / 2X  : 1er / 2e du groupe X
--   3<lettres> : meilleur 3e parmi les groupes candidats (Annexe C FIFA)
--   Wnn / Lnn : vainqueur / perdant du match nn
--
-- NB : l'affectation précise de CHAQUE 3e à son slot dépend de la combinaison
-- des 8 meilleurs 3es (Annexe C, 495 combinaisons). Le BracketService applique
-- la TABLE OFFICIELLE FIFA (data/third_place_combinations.json, cf.
-- ThirdPlaceCombinations) une fois les 8 qualifiés connus ; il ne retombe sur une
-- affectation gloutonne que tant que moins de 8 groupes ont des résultats.
-- ===========================================================================

INSERT INTO matche (numero, phase, slot1_ref, slot2_ref, joue) VALUES
-- Round of 32 (73-88)
 (73,'R32','2A','2B',0),
 (74,'R32','1E','3ABCDF',0),
 (75,'R32','1F','2C',0),
 (76,'R32','1C','2F',0),
 (77,'R32','1I','3CDFGH',0),
 (78,'R32','2E','2I',0),
 (79,'R32','1A','3CEFHI',0),
 (80,'R32','1L','3EHIJK',0),
 (81,'R32','1D','3BEFIJ',0),
 (82,'R32','1G','3AEHIJ',0),
 (83,'R32','2K','2L',0),
 (84,'R32','1H','2J',0),
 (85,'R32','1B','3EFGIJ',0),
 (86,'R32','1J','2H',0),
 (87,'R32','1K','3DEIJL',0),
 (88,'R32','2D','2G',0),
-- Round of 16 (89-96)
 (89,'R16','W74','W77',0),
 (90,'R16','W73','W75',0),
 (91,'R16','W76','W78',0),
 (92,'R16','W79','W80',0),
 (93,'R16','W83','W84',0),
 (94,'R16','W81','W82',0),
 (95,'R16','W86','W88',0),
 (96,'R16','W85','W87',0),
-- Quarts de finale (97-100)
 (97,'QF','W89','W90',0),
 (98,'QF','W93','W94',0),
 (99,'QF','W91','W92',0),
 (100,'QF','W95','W96',0),
-- Demi-finales (101-102)
 (101,'SF','W97','W98',0),
 (102,'SF','W99','W100',0),
-- Match pour la 3e place (103)
 (103,'THIRD_PLACE','L101','L102',0),
-- Finale (104)
 (104,'FINALE','W101','W102',0);
