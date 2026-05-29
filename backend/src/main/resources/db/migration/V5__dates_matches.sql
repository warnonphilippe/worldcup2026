-- ===========================================================================
-- Affecte une date/heure à chaque match.
--
-- /!\ Calendrier ILLUSTRATIF (le calendrier officiel FIFA peut être réinjecté ici).
--   - Phase de groupes : étalée du 11 au 25 juin 2026, plusieurs groupes par jour.
--     Pour un match : journée = (index local dans le groupe)/2 ; les 3 journées sont
--     décalées de 5 jours, et les groupes décalés entre eux pour mélanger les jours.
--   - Phase finale : à partir du 28 juin 2026, 2 matches par jour.
-- ===========================================================================

UPDATE matche
SET date_match = DATE_ADD(
        '2026-06-11 18:00:00',
        INTERVAL (FLOOR(((numero - 1) MOD 6) / 2) * 5 + (FLOOR((numero - 1) / 6) MOD 5)) DAY)
WHERE phase = 'GROUPE';

UPDATE matche
SET date_match = DATE_ADD('2026-06-28 20:00:00', INTERVAL FLOOR((numero - 73) / 2) DAY)
WHERE phase <> 'GROUPE';
