-- ============================================================
-- PREMIER TOUR (M1-M32) : joueur1_id / joueur2_id directs
-- ============================================================
INSERT INTO match_tennis (numero, phase, categorie, joueur1_id, joueur2_id, slot1_ref, slot2_ref, terrain, date_match, score, vainqueur_id, joue) VALUES
(1,  'PREMIER_TOUR', 'MESSIEURS', 1,  63, NULL, NULL, 'Philippe-Chatrier',  '2026-05-25 11:00:00', NULL, NULL, FALSE),
(2,  'PREMIER_TOUR', 'MESSIEURS', 41, 22, NULL, NULL, 'Simonne-Mathieu',    '2026-05-25 12:00:00', NULL, NULL, FALSE),
(3,  'PREMIER_TOUR', 'MESSIEURS', 37, 46, NULL, NULL, 'Suzanne-Lenglen',    '2026-05-25 13:00:00', NULL, NULL, FALSE),
(4,  'PREMIER_TOUR', 'MESSIEURS', 36, 15, NULL, NULL, 'Court 14',           '2026-05-25 14:00:00', NULL, NULL, FALSE),
(5,  'PREMIER_TOUR', 'MESSIEURS', 9,  55, NULL, NULL, 'Suzanne-Lenglen',    '2026-05-25 15:00:00', NULL, NULL, FALSE),
(6,  'PREMIER_TOUR', 'MESSIEURS', 25, 58, NULL, NULL, 'Simonne-Mathieu',    '2026-05-25 16:00:00', NULL, NULL, FALSE),
(7,  'PREMIER_TOUR', 'MESSIEURS', 29, 54, NULL, NULL, 'Philippe-Chatrier',  '2026-05-26 11:00:00', NULL, NULL, FALSE),
(8,  'PREMIER_TOUR', 'MESSIEURS', 30, 8,  NULL, NULL, 'Suzanne-Lenglen',    '2026-05-26 12:00:00', NULL, NULL, FALSE),
(9,  'PREMIER_TOUR', 'MESSIEURS', 5,  64, NULL, NULL, 'Philippe-Chatrier',  '2026-05-26 13:00:00', NULL, NULL, FALSE),
(10, 'PREMIER_TOUR', 'MESSIEURS', 60, 40, NULL, NULL, 'Simonne-Mathieu',    '2026-05-26 14:00:00', NULL, NULL, FALSE),
(11, 'PREMIER_TOUR', 'MESSIEURS', 34, 47, NULL, NULL, 'Court 14',           '2026-05-26 15:00:00', NULL, NULL, FALSE),
(12, 'PREMIER_TOUR', 'MESSIEURS', 27, 11, NULL, NULL, 'Suzanne-Lenglen',    '2026-05-26 16:00:00', NULL, NULL, FALSE),
(13, 'PREMIER_TOUR', 'MESSIEURS', 16, 50, NULL, NULL, 'Philippe-Chatrier',  '2026-05-27 11:00:00', NULL, NULL, FALSE),
(14, 'PREMIER_TOUR', 'MESSIEURS', 52, 26, NULL, NULL, 'Simonne-Mathieu',    '2026-05-27 12:00:00', NULL, NULL, FALSE),
(15, 'PREMIER_TOUR', 'MESSIEURS', 38, 19, NULL, NULL, 'Suzanne-Lenglen',    '2026-05-27 13:00:00', NULL, NULL, FALSE),
(16, 'PREMIER_TOUR', 'MESSIEURS', 33, 4,  NULL, NULL, 'Philippe-Chatrier',  '2026-05-27 14:00:00', NULL, NULL, FALSE),
(17, 'PREMIER_TOUR', 'MESSIEURS', 3,  61, NULL, NULL, 'Philippe-Chatrier',  '2026-05-27 15:00:00', NULL, NULL, FALSE),
(18, 'PREMIER_TOUR', 'MESSIEURS', 56, 23, NULL, NULL, 'Simonne-Mathieu',    '2026-05-27 16:00:00', NULL, NULL, FALSE),
(19, 'PREMIER_TOUR', 'MESSIEURS', 39, 28, NULL, NULL, 'Court 14',           '2026-05-28 11:00:00', NULL, NULL, FALSE),
(20, 'PREMIER_TOUR', 'MESSIEURS', 48, 13, NULL, NULL, 'Suzanne-Lenglen',    '2026-05-28 12:00:00', NULL, NULL, FALSE),
(21, 'PREMIER_TOUR', 'MESSIEURS', 12, 43, NULL, NULL, 'Philippe-Chatrier',  '2026-05-28 13:00:00', NULL, NULL, FALSE),
(22, 'PREMIER_TOUR', 'MESSIEURS', 21, 45, NULL, NULL, 'Simonne-Mathieu',    '2026-05-28 14:00:00', NULL, NULL, FALSE),
(23, 'PREMIER_TOUR', 'MESSIEURS', 31, 57, NULL, NULL, 'Suzanne-Lenglen',    '2026-05-28 15:00:00', NULL, NULL, FALSE),
(24, 'PREMIER_TOUR', 'MESSIEURS', 35, 6,  NULL, NULL, 'Philippe-Chatrier',  '2026-05-28 16:00:00', NULL, NULL, FALSE),
(25, 'PREMIER_TOUR', 'MESSIEURS', 7,  62, NULL, NULL, 'Philippe-Chatrier',  '2026-05-29 11:00:00', NULL, NULL, FALSE),
(26, 'PREMIER_TOUR', 'MESSIEURS', 44, 20, NULL, NULL, 'Simonne-Mathieu',    '2026-05-29 12:00:00', NULL, NULL, FALSE),
(27, 'PREMIER_TOUR', 'MESSIEURS', 51, 24, NULL, NULL, 'Suzanne-Lenglen',    '2026-05-29 13:00:00', NULL, NULL, FALSE),
(28, 'PREMIER_TOUR', 'MESSIEURS', 17, 10, NULL, NULL, 'Court 14',           '2026-05-29 14:00:00', NULL, NULL, FALSE),
(29, 'PREMIER_TOUR', 'MESSIEURS', 14, 42, NULL, NULL, 'Philippe-Chatrier',  '2026-05-29 15:00:00', NULL, NULL, FALSE),
(30, 'PREMIER_TOUR', 'MESSIEURS', 59, 53, NULL, NULL, 'Simonne-Mathieu',    '2026-05-29 16:00:00', NULL, NULL, FALSE),
(31, 'PREMIER_TOUR', 'MESSIEURS', 18, 32, NULL, NULL, 'Suzanne-Lenglen',    '2026-05-30 11:00:00', NULL, NULL, FALSE),
(32, 'PREMIER_TOUR', 'MESSIEURS', 49, 2,  NULL, NULL, 'Philippe-Chatrier',  '2026-05-30 12:00:00', NULL, NULL, FALSE);

-- ============================================================
-- DEUXIEME TOUR (M33-M48) : slot refs
-- ============================================================
INSERT INTO match_tennis (numero, phase, categorie, joueur1_id, joueur2_id, slot1_ref, slot2_ref, terrain, date_match, score, vainqueur_id, joue) VALUES
(33, 'DEUXIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W1',  'W2',  NULL, '2026-05-30 14:00:00', NULL, NULL, FALSE),
(34, 'DEUXIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W3',  'W4',  NULL, '2026-05-30 15:00:00', NULL, NULL, FALSE),
(35, 'DEUXIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W5',  'W6',  NULL, '2026-05-31 11:00:00', NULL, NULL, FALSE),
(36, 'DEUXIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W7',  'W8',  NULL, '2026-05-31 12:00:00', NULL, NULL, FALSE),
(37, 'DEUXIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W9',  'W10', NULL, '2026-05-31 13:00:00', NULL, NULL, FALSE),
(38, 'DEUXIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W11', 'W12', NULL, '2026-05-31 14:00:00', NULL, NULL, FALSE),
(39, 'DEUXIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W13', 'W14', NULL, '2026-06-01 11:00:00', NULL, NULL, FALSE),
(40, 'DEUXIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W15', 'W16', NULL, '2026-06-01 12:00:00', NULL, NULL, FALSE),
(41, 'DEUXIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W17', 'W18', NULL, '2026-06-01 13:00:00', NULL, NULL, FALSE),
(42, 'DEUXIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W19', 'W20', NULL, '2026-06-01 14:00:00', NULL, NULL, FALSE),
(43, 'DEUXIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W21', 'W22', NULL, '2026-06-02 11:00:00', NULL, NULL, FALSE),
(44, 'DEUXIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W23', 'W24', NULL, '2026-06-02 12:00:00', NULL, NULL, FALSE),
(45, 'DEUXIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W25', 'W26', NULL, '2026-06-02 13:00:00', NULL, NULL, FALSE),
(46, 'DEUXIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W27', 'W28', NULL, '2026-06-02 14:00:00', NULL, NULL, FALSE),
(47, 'DEUXIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W29', 'W30', NULL, '2026-06-03 11:00:00', NULL, NULL, FALSE),
(48, 'DEUXIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W31', 'W32', NULL, '2026-06-03 12:00:00', NULL, NULL, FALSE);

-- ============================================================
-- TROISIEME TOUR (M49-M56)
-- ============================================================
INSERT INTO match_tennis (numero, phase, categorie, joueur1_id, joueur2_id, slot1_ref, slot2_ref, terrain, date_match, score, vainqueur_id, joue) VALUES
(49, 'TROISIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W33', 'W34', 'Philippe-Chatrier', '2026-06-03 13:00:00', NULL, NULL, FALSE),
(50, 'TROISIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W35', 'W36', NULL,                '2026-06-03 14:00:00', NULL, NULL, FALSE),
(51, 'TROISIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W37', 'W38', NULL,                '2026-06-04 11:00:00', NULL, NULL, FALSE),
(52, 'TROISIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W39', 'W40', NULL,                '2026-06-04 12:00:00', NULL, NULL, FALSE),
(53, 'TROISIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W41', 'W42', NULL,                '2026-06-04 13:00:00', NULL, NULL, FALSE),
(54, 'TROISIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W43', 'W44', NULL,                '2026-06-04 14:00:00', NULL, NULL, FALSE),
(55, 'TROISIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W45', 'W46', NULL,                '2026-06-05 11:00:00', NULL, NULL, FALSE),
(56, 'TROISIEME_TOUR', 'MESSIEURS', NULL, NULL, 'W47', 'W48', NULL,                '2026-06-05 12:00:00', NULL, NULL, FALSE);

-- ============================================================
-- QUART DE FINALE (M57-M60)
-- ============================================================
INSERT INTO match_tennis (numero, phase, categorie, joueur1_id, joueur2_id, slot1_ref, slot2_ref, terrain, date_match, score, vainqueur_id, joue) VALUES
(57, 'QUART', 'MESSIEURS', NULL, NULL, 'W49', 'W50', 'Philippe-Chatrier', '2026-06-05 13:00:00', NULL, NULL, FALSE),
(58, 'QUART', 'MESSIEURS', NULL, NULL, 'W51', 'W52', NULL,                '2026-06-05 14:00:00', NULL, NULL, FALSE),
(59, 'QUART', 'MESSIEURS', NULL, NULL, 'W53', 'W54', NULL,                '2026-06-06 11:00:00', NULL, NULL, FALSE),
(60, 'QUART', 'MESSIEURS', NULL, NULL, 'W55', 'W56', NULL,                '2026-06-06 12:00:00', NULL, NULL, FALSE);

-- ============================================================
-- DEMI-FINALE (M61-M62)
-- ============================================================
INSERT INTO match_tennis (numero, phase, categorie, joueur1_id, joueur2_id, slot1_ref, slot2_ref, terrain, date_match, score, vainqueur_id, joue) VALUES
(61, 'DEMI', 'MESSIEURS', NULL, NULL, 'W57', 'W58', 'Philippe-Chatrier', '2026-06-08 13:00:00', NULL, NULL, FALSE),
(62, 'DEMI', 'MESSIEURS', NULL, NULL, 'W59', 'W60', 'Philippe-Chatrier', '2026-06-09 13:00:00', NULL, NULL, FALSE);

-- ============================================================
-- FINALE (M63)
-- ============================================================
INSERT INTO match_tennis (numero, phase, categorie, joueur1_id, joueur2_id, slot1_ref, slot2_ref, terrain, date_match, score, vainqueur_id, joue) VALUES
(63, 'FINALE', 'MESSIEURS', NULL, NULL, 'W61', 'W62', 'Philippe-Chatrier', '2026-06-12 15:00:00', NULL, NULL, FALSE);
