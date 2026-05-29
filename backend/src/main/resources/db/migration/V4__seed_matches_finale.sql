-- ===========================================================================
-- Structure du tableau à élimination directe (48 équipes -> Round of 32).
--
-- Les participants ne sont pas connus à l'avance : chaque côté est décrit par
-- une référence de slot résolue à l'exécution (voir Match.java / BracketService) :
--   1X / 2X  : 1er / 2e du groupe X
--   3....    : meilleur 3e parmi les groupes candidats listés (cf. Annexe C FIFA)
--   Wnn      : vainqueur du match nn          Lnn : perdant du match nn
--
-- /!\ L'appariement exact des 1ers/2es/3es suit l'Annexe C officielle de la FIFA
--     (495 combinaisons). La structure ci-dessous est cohérente et fonctionnelle
--     mais ILLUSTRATIVE ; remplacer les refs pour coller à l'officiel si besoin.
-- ===========================================================================

INSERT INTO matche (numero, phase, slot1_ref, slot2_ref, joue) VALUES
-- Round of 32 (73-88)
 (73,'R32','1A','3CDFGH',0),
 (74,'R32','1B','3ACDEF',0),
 (75,'R32','1C','3ABFGH',0),
 (76,'R32','1D','3BEFIJ',0),
 (77,'R32','1E','3GHIJK',0),
 (78,'R32','1F','3DEHKL',0),
 (79,'R32','1G','3AEFKL',0),
 (80,'R32','1H','3CDGIL',0),
 (81,'R32','1I','2J',0),
 (82,'R32','1J','2I',0),
 (83,'R32','1K','2L',0),
 (84,'R32','1L','2K',0),
 (85,'R32','2A','2B',0),
 (86,'R32','2C','2D',0),
 (87,'R32','2E','2F',0),
 (88,'R32','2G','2H',0),
-- Round of 16 (89-96)
 (89,'R16','W73','W74',0),
 (90,'R16','W75','W76',0),
 (91,'R16','W77','W78',0),
 (92,'R16','W79','W80',0),
 (93,'R16','W81','W82',0),
 (94,'R16','W83','W84',0),
 (95,'R16','W85','W86',0),
 (96,'R16','W87','W88',0),
-- Quarts de finale (97-100)
 (97,'QF','W89','W90',0),
 (98,'QF','W91','W92',0),
 (99,'QF','W93','W94',0),
 (100,'QF','W95','W96',0),
-- Demi-finales (101-102)
 (101,'SF','W97','W98',0),
 (102,'SF','W99','W100',0),
-- Match pour la 3e place (103)
 (103,'THIRD_PLACE','L101','L102',0),
-- Finale (104)
 (104,'FINALE','W101','W102',0);
