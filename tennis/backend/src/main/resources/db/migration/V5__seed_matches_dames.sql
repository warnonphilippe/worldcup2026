-- ============================================================
-- PREMIER TOUR (M101-M132) : joueur1_id / joueur2_id directs
-- ============================================================
INSERT INTO match_tennis (numero, phase, categorie, joueur1_id, joueur2_id, slot1_ref, slot2_ref, terrain, date_match, score, vainqueur_id, joue) VALUES
(101, 'PREMIER_TOUR', 'DAMES', 101, 163, NULL, NULL, 'Suzanne-Lenglen',   '2026-05-25 11:00:00', NULL, NULL, FALSE),
(102, 'PREMIER_TOUR', 'DAMES', 133, 121, NULL, NULL, 'Simonne-Mathieu',   '2026-05-25 12:00:00', NULL, NULL, FALSE),
(103, 'PREMIER_TOUR', 'DAMES', 139, 122, NULL, NULL, 'Court 14',          '2026-05-25 13:00:00', NULL, NULL, FALSE),
(104, 'PREMIER_TOUR', 'DAMES', 148, 115, NULL, NULL, 'Suzanne-Lenglen',   '2026-05-25 14:00:00', NULL, NULL, FALSE),
(105, 'PREMIER_TOUR', 'DAMES', 109, 143, NULL, NULL, 'Simonne-Mathieu',   '2026-05-25 15:00:00', NULL, NULL, FALSE),
(106, 'PREMIER_TOUR', 'DAMES', 120, 136, NULL, NULL, 'Court 14',          '2026-05-25 16:00:00', NULL, NULL, FALSE),
(107, 'PREMIER_TOUR', 'DAMES', 128, 150, NULL, NULL, 'Suzanne-Lenglen',   '2026-05-26 11:00:00', NULL, NULL, FALSE),
(108, 'PREMIER_TOUR', 'DAMES', 131, 108, NULL, NULL, 'Philippe-Chatrier', '2026-05-26 12:00:00', NULL, NULL, FALSE),
(109, 'PREMIER_TOUR', 'DAMES', 110, 160, NULL, NULL, 'Simonne-Mathieu',   '2026-05-26 13:00:00', NULL, NULL, FALSE),
(110, 'PREMIER_TOUR', 'DAMES', 145, 126, NULL, NULL, 'Court 14',          '2026-05-26 14:00:00', NULL, NULL, FALSE),
(111, 'PREMIER_TOUR', 'DAMES', 125, 158, NULL, NULL, 'Suzanne-Lenglen',   '2026-05-26 15:00:00', NULL, NULL, FALSE),
(112, 'PREMIER_TOUR', 'DAMES', 144, 112, NULL, NULL, 'Philippe-Chatrier', '2026-05-26 16:00:00', NULL, NULL, FALSE),
(113, 'PREMIER_TOUR', 'DAMES', 116, 152, NULL, NULL, 'Simonne-Mathieu',   '2026-05-27 11:00:00', NULL, NULL, FALSE),
(114, 'PREMIER_TOUR', 'DAMES', 142, 129, NULL, NULL, 'Court 14',          '2026-05-27 12:00:00', NULL, NULL, FALSE),
(115, 'PREMIER_TOUR', 'DAMES', 162, 111, NULL, NULL, 'Suzanne-Lenglen',   '2026-05-27 13:00:00', NULL, NULL, FALSE),
(116, 'PREMIER_TOUR', 'DAMES', 124, 104, NULL, NULL, 'Philippe-Chatrier', '2026-05-27 14:00:00', NULL, NULL, FALSE),
(117, 'PREMIER_TOUR', 'DAMES', 103, 164, NULL, NULL, 'Philippe-Chatrier', '2026-05-27 15:00:00', NULL, NULL, FALSE),
(118, 'PREMIER_TOUR', 'DAMES', 155, 135, NULL, NULL, 'Simonne-Mathieu',   '2026-05-27 16:00:00', NULL, NULL, FALSE),
(119, 'PREMIER_TOUR', 'DAMES', 130, 154, NULL, NULL, 'Suzanne-Lenglen',   '2026-05-28 11:00:00', NULL, NULL, FALSE),
(120, 'PREMIER_TOUR', 'DAMES', 138, 114, NULL, NULL, 'Court 14',          '2026-05-28 12:00:00', NULL, NULL, FALSE),
(121, 'PREMIER_TOUR', 'DAMES', 113, 153, NULL, NULL, 'Simonne-Mathieu',   '2026-05-28 13:00:00', NULL, NULL, FALSE),
(122, 'PREMIER_TOUR', 'DAMES', 147, 149, NULL, NULL, 'Suzanne-Lenglen',   '2026-05-28 14:00:00', NULL, NULL, FALSE),
(123, 'PREMIER_TOUR', 'DAMES', 119, 127, NULL, NULL, 'Court 14',          '2026-05-28 15:00:00', NULL, NULL, FALSE),
(124, 'PREMIER_TOUR', 'DAMES', 156, 106, NULL, NULL, 'Philippe-Chatrier', '2026-05-28 16:00:00', NULL, NULL, FALSE),
(125, 'PREMIER_TOUR', 'DAMES', 107, 161, NULL, NULL, 'Suzanne-Lenglen',   '2026-05-29 11:00:00', NULL, NULL, FALSE),
(126, 'PREMIER_TOUR', 'DAMES', 134, 157, NULL, NULL, 'Simonne-Mathieu',   '2026-05-29 12:00:00', NULL, NULL, FALSE),
(127, 'PREMIER_TOUR', 'DAMES', 151, 117, NULL, NULL, 'Court 14',          '2026-05-29 13:00:00', NULL, NULL, FALSE),
(128, 'PREMIER_TOUR', 'DAMES', 146, 105, NULL, NULL, 'Suzanne-Lenglen',   '2026-05-29 14:00:00', NULL, NULL, FALSE),
(129, 'PREMIER_TOUR', 'DAMES', 132, 159, NULL, NULL, 'Philippe-Chatrier', '2026-05-29 15:00:00', NULL, NULL, FALSE),
(130, 'PREMIER_TOUR', 'DAMES', 123, 141, NULL, NULL, 'Simonne-Mathieu',   '2026-05-29 16:00:00', NULL, NULL, FALSE),
(131, 'PREMIER_TOUR', 'DAMES', 137, 118, NULL, NULL, 'Court 14',          '2026-05-30 11:00:00', NULL, NULL, FALSE),
(132, 'PREMIER_TOUR', 'DAMES', 140, 102, NULL, NULL, 'Suzanne-Lenglen',   '2026-05-30 12:00:00', NULL, NULL, FALSE);

-- ============================================================
-- DEUXIEME TOUR (M133-M148) : slot refs
-- ============================================================
INSERT INTO match_tennis (numero, phase, categorie, joueur1_id, joueur2_id, slot1_ref, slot2_ref, terrain, date_match, score, vainqueur_id, joue) VALUES
(133, 'DEUXIEME_TOUR', 'DAMES', NULL, NULL, 'W101', 'W102', NULL, '2026-05-30 14:00:00', NULL, NULL, FALSE),
(134, 'DEUXIEME_TOUR', 'DAMES', NULL, NULL, 'W103', 'W104', NULL, '2026-05-30 15:00:00', NULL, NULL, FALSE),
(135, 'DEUXIEME_TOUR', 'DAMES', NULL, NULL, 'W105', 'W106', NULL, '2026-05-31 11:00:00', NULL, NULL, FALSE),
(136, 'DEUXIEME_TOUR', 'DAMES', NULL, NULL, 'W107', 'W108', NULL, '2026-05-31 12:00:00', NULL, NULL, FALSE),
(137, 'DEUXIEME_TOUR', 'DAMES', NULL, NULL, 'W109', 'W110', NULL, '2026-05-31 13:00:00', NULL, NULL, FALSE),
(138, 'DEUXIEME_TOUR', 'DAMES', NULL, NULL, 'W111', 'W112', NULL, '2026-05-31 14:00:00', NULL, NULL, FALSE),
(139, 'DEUXIEME_TOUR', 'DAMES', NULL, NULL, 'W113', 'W114', NULL, '2026-06-01 11:00:00', NULL, NULL, FALSE),
(140, 'DEUXIEME_TOUR', 'DAMES', NULL, NULL, 'W115', 'W116', NULL, '2026-06-01 12:00:00', NULL, NULL, FALSE),
(141, 'DEUXIEME_TOUR', 'DAMES', NULL, NULL, 'W117', 'W118', NULL, '2026-06-01 13:00:00', NULL, NULL, FALSE),
(142, 'DEUXIEME_TOUR', 'DAMES', NULL, NULL, 'W119', 'W120', NULL, '2026-06-01 14:00:00', NULL, NULL, FALSE),
(143, 'DEUXIEME_TOUR', 'DAMES', NULL, NULL, 'W121', 'W122', NULL, '2026-06-02 11:00:00', NULL, NULL, FALSE),
(144, 'DEUXIEME_TOUR', 'DAMES', NULL, NULL, 'W123', 'W124', NULL, '2026-06-02 12:00:00', NULL, NULL, FALSE),
(145, 'DEUXIEME_TOUR', 'DAMES', NULL, NULL, 'W125', 'W126', NULL, '2026-06-02 13:00:00', NULL, NULL, FALSE),
(146, 'DEUXIEME_TOUR', 'DAMES', NULL, NULL, 'W127', 'W128', NULL, '2026-06-02 14:00:00', NULL, NULL, FALSE),
(147, 'DEUXIEME_TOUR', 'DAMES', NULL, NULL, 'W129', 'W130', NULL, '2026-06-03 11:00:00', NULL, NULL, FALSE),
(148, 'DEUXIEME_TOUR', 'DAMES', NULL, NULL, 'W131', 'W132', NULL, '2026-06-03 12:00:00', NULL, NULL, FALSE);

-- ============================================================
-- TROISIEME TOUR (M149-M156)
-- ============================================================
INSERT INTO match_tennis (numero, phase, categorie, joueur1_id, joueur2_id, slot1_ref, slot2_ref, terrain, date_match, score, vainqueur_id, joue) VALUES
(149, 'TROISIEME_TOUR', 'DAMES', NULL, NULL, 'W133', 'W134', 'Suzanne-Lenglen', '2026-06-03 13:00:00', NULL, NULL, FALSE),
(150, 'TROISIEME_TOUR', 'DAMES', NULL, NULL, 'W135', 'W136', NULL,              '2026-06-03 14:00:00', NULL, NULL, FALSE),
(151, 'TROISIEME_TOUR', 'DAMES', NULL, NULL, 'W137', 'W138', NULL,              '2026-06-04 11:00:00', NULL, NULL, FALSE),
(152, 'TROISIEME_TOUR', 'DAMES', NULL, NULL, 'W139', 'W140', NULL,              '2026-06-04 12:00:00', NULL, NULL, FALSE),
(153, 'TROISIEME_TOUR', 'DAMES', NULL, NULL, 'W141', 'W142', NULL,              '2026-06-04 13:00:00', NULL, NULL, FALSE),
(154, 'TROISIEME_TOUR', 'DAMES', NULL, NULL, 'W143', 'W144', NULL,              '2026-06-04 14:00:00', NULL, NULL, FALSE),
(155, 'TROISIEME_TOUR', 'DAMES', NULL, NULL, 'W145', 'W146', NULL,              '2026-06-05 11:00:00', NULL, NULL, FALSE),
(156, 'TROISIEME_TOUR', 'DAMES', NULL, NULL, 'W147', 'W148', NULL,              '2026-06-05 12:00:00', NULL, NULL, FALSE);

-- ============================================================
-- QUART DE FINALE (M157-M160)
-- ============================================================
INSERT INTO match_tennis (numero, phase, categorie, joueur1_id, joueur2_id, slot1_ref, slot2_ref, terrain, date_match, score, vainqueur_id, joue) VALUES
(157, 'QUART', 'DAMES', NULL, NULL, 'W149', 'W150', 'Suzanne-Lenglen', '2026-06-05 13:00:00', NULL, NULL, FALSE),
(158, 'QUART', 'DAMES', NULL, NULL, 'W151', 'W152', NULL,              '2026-06-05 15:00:00', NULL, NULL, FALSE),
(159, 'QUART', 'DAMES', NULL, NULL, 'W153', 'W154', 'Suzanne-Lenglen', '2026-06-06 13:00:00', NULL, NULL, FALSE),
(160, 'QUART', 'DAMES', NULL, NULL, 'W155', 'W156', NULL,              '2026-06-06 15:00:00', NULL, NULL, FALSE);

-- ============================================================
-- DEMI-FINALE (M161-M162)
-- ============================================================
INSERT INTO match_tennis (numero, phase, categorie, joueur1_id, joueur2_id, slot1_ref, slot2_ref, terrain, date_match, score, vainqueur_id, joue) VALUES
(161, 'DEMI', 'DAMES', NULL, NULL, 'W157', 'W158', 'Suzanne-Lenglen', '2026-06-08 11:00:00', NULL, NULL, FALSE),
(162, 'DEMI', 'DAMES', NULL, NULL, 'W159', 'W160', NULL,              '2026-06-09 11:00:00', NULL, NULL, FALSE);

-- ============================================================
-- FINALE (M163)
-- ============================================================
INSERT INTO match_tennis (numero, phase, categorie, joueur1_id, joueur2_id, slot1_ref, slot2_ref, terrain, date_match, score, vainqueur_id, joue) VALUES
(163, 'FINALE', 'DAMES', NULL, NULL, 'W161', 'W162', 'Philippe-Chatrier', '2026-06-11 15:00:00', NULL, NULL, FALSE);
