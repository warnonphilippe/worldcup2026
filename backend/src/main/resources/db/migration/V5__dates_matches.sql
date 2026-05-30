-- ===========================================================================
-- Dates de la PHASE FINALE (les dates de groupe sont désormais dans V3).
-- Fenêtres officielles FIFA 2026 :
--   Round of 32 : 28 juin – 3 juillet
--   Round of 16 : 4 – 7 juillet
--   Quarts      : 9 – 11 juillet
--   Demi-finales: 14 – 15 juillet
--   3e place    : 18 juillet
--   Finale      : 19 juillet
-- La répartition exacte par match à l'intérieur d'une fenêtre est indicative.
-- ===========================================================================

UPDATE matche SET date_match = DATE_ADD('2026-06-28 18:00:00', INTERVAL FLOOR((numero - 73) / 3) DAY)
WHERE phase = 'R32';

UPDATE matche SET date_match = DATE_ADD('2026-07-04 18:00:00', INTERVAL FLOOR((numero - 89) / 2) DAY)
WHERE phase = 'R16';

UPDATE matche SET date_match = DATE_ADD('2026-07-09 18:00:00', INTERVAL FLOOR((numero - 97) / 2) DAY)
WHERE phase = 'QF';

UPDATE matche SET date_match = DATE_ADD('2026-07-14 18:00:00', INTERVAL (numero - 101) DAY)
WHERE phase = 'SF';

UPDATE matche SET date_match = '2026-07-18 18:00:00' WHERE phase = 'THIRD_PLACE';
UPDATE matche SET date_match = '2026-07-19 18:00:00' WHERE phase = 'FINALE';
