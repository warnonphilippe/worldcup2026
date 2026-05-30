-- ===========================================================================
-- 72 matches de la phase de groupes — VRAI calendrier officiel FIFA 2026
-- (appariements et dates d'après le calendrier publié ; source : NBC Sports,
--  recoupé avec FIFA / Fox Sports). Heures fixées à 18:00 (indicatif).
--
-- La logique de classement ne dépend pas de l'ordre des rencontres : seules
-- comptent les équipes, la date et le résultat.
-- ===========================================================================

INSERT INTO matche (numero, phase, groupe_id, equipe1_id, equipe2_id, date_match, joue) VALUES
-- Groupe A
 (1,'GROUPE',(SELECT id FROM groupe WHERE lettre='A'),(SELECT id FROM equipe WHERE code='MEX'),(SELECT id FROM equipe WHERE code='RSA'),'2026-06-11 18:00:00',0),
 (2,'GROUPE',(SELECT id FROM groupe WHERE lettre='A'),(SELECT id FROM equipe WHERE code='KOR'),(SELECT id FROM equipe WHERE code='CZE'),'2026-06-11 18:00:00',0),
 (3,'GROUPE',(SELECT id FROM groupe WHERE lettre='A'),(SELECT id FROM equipe WHERE code='CZE'),(SELECT id FROM equipe WHERE code='RSA'),'2026-06-18 18:00:00',0),
 (4,'GROUPE',(SELECT id FROM groupe WHERE lettre='A'),(SELECT id FROM equipe WHERE code='MEX'),(SELECT id FROM equipe WHERE code='KOR'),'2026-06-18 18:00:00',0),
 (5,'GROUPE',(SELECT id FROM groupe WHERE lettre='A'),(SELECT id FROM equipe WHERE code='CZE'),(SELECT id FROM equipe WHERE code='MEX'),'2026-06-24 18:00:00',0),
 (6,'GROUPE',(SELECT id FROM groupe WHERE lettre='A'),(SELECT id FROM equipe WHERE code='RSA'),(SELECT id FROM equipe WHERE code='KOR'),'2026-06-24 18:00:00',0),
-- Groupe B
 (7,'GROUPE',(SELECT id FROM groupe WHERE lettre='B'),(SELECT id FROM equipe WHERE code='CAN'),(SELECT id FROM equipe WHERE code='BIH'),'2026-06-12 18:00:00',0),
 (8,'GROUPE',(SELECT id FROM groupe WHERE lettre='B'),(SELECT id FROM equipe WHERE code='QAT'),(SELECT id FROM equipe WHERE code='SUI'),'2026-06-13 18:00:00',0),
 (9,'GROUPE',(SELECT id FROM groupe WHERE lettre='B'),(SELECT id FROM equipe WHERE code='SUI'),(SELECT id FROM equipe WHERE code='BIH'),'2026-06-18 18:00:00',0),
 (10,'GROUPE',(SELECT id FROM groupe WHERE lettre='B'),(SELECT id FROM equipe WHERE code='CAN'),(SELECT id FROM equipe WHERE code='QAT'),'2026-06-18 18:00:00',0),
 (11,'GROUPE',(SELECT id FROM groupe WHERE lettre='B'),(SELECT id FROM equipe WHERE code='SUI'),(SELECT id FROM equipe WHERE code='CAN'),'2026-06-24 18:00:00',0),
 (12,'GROUPE',(SELECT id FROM groupe WHERE lettre='B'),(SELECT id FROM equipe WHERE code='BIH'),(SELECT id FROM equipe WHERE code='QAT'),'2026-06-24 18:00:00',0),
-- Groupe C
 (13,'GROUPE',(SELECT id FROM groupe WHERE lettre='C'),(SELECT id FROM equipe WHERE code='BRA'),(SELECT id FROM equipe WHERE code='MAR'),'2026-06-13 18:00:00',0),
 (14,'GROUPE',(SELECT id FROM groupe WHERE lettre='C'),(SELECT id FROM equipe WHERE code='HAI'),(SELECT id FROM equipe WHERE code='SCO'),'2026-06-13 18:00:00',0),
 (15,'GROUPE',(SELECT id FROM groupe WHERE lettre='C'),(SELECT id FROM equipe WHERE code='SCO'),(SELECT id FROM equipe WHERE code='MAR'),'2026-06-19 18:00:00',0),
 (16,'GROUPE',(SELECT id FROM groupe WHERE lettre='C'),(SELECT id FROM equipe WHERE code='BRA'),(SELECT id FROM equipe WHERE code='HAI'),'2026-06-19 18:00:00',0),
 (17,'GROUPE',(SELECT id FROM groupe WHERE lettre='C'),(SELECT id FROM equipe WHERE code='SCO'),(SELECT id FROM equipe WHERE code='BRA'),'2026-06-24 18:00:00',0),
 (18,'GROUPE',(SELECT id FROM groupe WHERE lettre='C'),(SELECT id FROM equipe WHERE code='MAR'),(SELECT id FROM equipe WHERE code='HAI'),'2026-06-24 18:00:00',0),
-- Groupe D
 (19,'GROUPE',(SELECT id FROM groupe WHERE lettre='D'),(SELECT id FROM equipe WHERE code='USA'),(SELECT id FROM equipe WHERE code='PAR'),'2026-06-12 18:00:00',0),
 (20,'GROUPE',(SELECT id FROM groupe WHERE lettre='D'),(SELECT id FROM equipe WHERE code='AUS'),(SELECT id FROM equipe WHERE code='TUR'),'2026-06-13 18:00:00',0),
 (21,'GROUPE',(SELECT id FROM groupe WHERE lettre='D'),(SELECT id FROM equipe WHERE code='USA'),(SELECT id FROM equipe WHERE code='AUS'),'2026-06-19 18:00:00',0),
 (22,'GROUPE',(SELECT id FROM groupe WHERE lettre='D'),(SELECT id FROM equipe WHERE code='TUR'),(SELECT id FROM equipe WHERE code='PAR'),'2026-06-19 18:00:00',0),
 (23,'GROUPE',(SELECT id FROM groupe WHERE lettre='D'),(SELECT id FROM equipe WHERE code='TUR'),(SELECT id FROM equipe WHERE code='USA'),'2026-06-25 18:00:00',0),
 (24,'GROUPE',(SELECT id FROM groupe WHERE lettre='D'),(SELECT id FROM equipe WHERE code='PAR'),(SELECT id FROM equipe WHERE code='AUS'),'2026-06-25 18:00:00',0),
-- Groupe E
 (25,'GROUPE',(SELECT id FROM groupe WHERE lettre='E'),(SELECT id FROM equipe WHERE code='GER'),(SELECT id FROM equipe WHERE code='CUW'),'2026-06-14 18:00:00',0),
 (26,'GROUPE',(SELECT id FROM groupe WHERE lettre='E'),(SELECT id FROM equipe WHERE code='CIV'),(SELECT id FROM equipe WHERE code='ECU'),'2026-06-14 18:00:00',0),
 (27,'GROUPE',(SELECT id FROM groupe WHERE lettre='E'),(SELECT id FROM equipe WHERE code='GER'),(SELECT id FROM equipe WHERE code='CIV'),'2026-06-20 18:00:00',0),
 (28,'GROUPE',(SELECT id FROM groupe WHERE lettre='E'),(SELECT id FROM equipe WHERE code='ECU'),(SELECT id FROM equipe WHERE code='CUW'),'2026-06-20 18:00:00',0),
 (29,'GROUPE',(SELECT id FROM groupe WHERE lettre='E'),(SELECT id FROM equipe WHERE code='ECU'),(SELECT id FROM equipe WHERE code='GER'),'2026-06-25 18:00:00',0),
 (30,'GROUPE',(SELECT id FROM groupe WHERE lettre='E'),(SELECT id FROM equipe WHERE code='CUW'),(SELECT id FROM equipe WHERE code='CIV'),'2026-06-25 18:00:00',0),
-- Groupe F
 (31,'GROUPE',(SELECT id FROM groupe WHERE lettre='F'),(SELECT id FROM equipe WHERE code='NED'),(SELECT id FROM equipe WHERE code='JPN'),'2026-06-14 18:00:00',0),
 (32,'GROUPE',(SELECT id FROM groupe WHERE lettre='F'),(SELECT id FROM equipe WHERE code='SWE'),(SELECT id FROM equipe WHERE code='TUN'),'2026-06-14 18:00:00',0),
 (33,'GROUPE',(SELECT id FROM groupe WHERE lettre='F'),(SELECT id FROM equipe WHERE code='NED'),(SELECT id FROM equipe WHERE code='SWE'),'2026-06-20 18:00:00',0),
 (34,'GROUPE',(SELECT id FROM groupe WHERE lettre='F'),(SELECT id FROM equipe WHERE code='TUN'),(SELECT id FROM equipe WHERE code='JPN'),'2026-06-20 18:00:00',0),
 (35,'GROUPE',(SELECT id FROM groupe WHERE lettre='F'),(SELECT id FROM equipe WHERE code='JPN'),(SELECT id FROM equipe WHERE code='SWE'),'2026-06-25 18:00:00',0),
 (36,'GROUPE',(SELECT id FROM groupe WHERE lettre='F'),(SELECT id FROM equipe WHERE code='TUN'),(SELECT id FROM equipe WHERE code='NED'),'2026-06-25 18:00:00',0),
-- Groupe G
 (37,'GROUPE',(SELECT id FROM groupe WHERE lettre='G'),(SELECT id FROM equipe WHERE code='BEL'),(SELECT id FROM equipe WHERE code='EGY'),'2026-06-15 18:00:00',0),
 (38,'GROUPE',(SELECT id FROM groupe WHERE lettre='G'),(SELECT id FROM equipe WHERE code='IRN'),(SELECT id FROM equipe WHERE code='NZL'),'2026-06-15 18:00:00',0),
 (39,'GROUPE',(SELECT id FROM groupe WHERE lettre='G'),(SELECT id FROM equipe WHERE code='BEL'),(SELECT id FROM equipe WHERE code='IRN'),'2026-06-21 18:00:00',0),
 (40,'GROUPE',(SELECT id FROM groupe WHERE lettre='G'),(SELECT id FROM equipe WHERE code='NZL'),(SELECT id FROM equipe WHERE code='EGY'),'2026-06-21 18:00:00',0),
 (41,'GROUPE',(SELECT id FROM groupe WHERE lettre='G'),(SELECT id FROM equipe WHERE code='NZL'),(SELECT id FROM equipe WHERE code='BEL'),'2026-06-26 18:00:00',0),
 (42,'GROUPE',(SELECT id FROM groupe WHERE lettre='G'),(SELECT id FROM equipe WHERE code='EGY'),(SELECT id FROM equipe WHERE code='IRN'),'2026-06-26 18:00:00',0),
-- Groupe H
 (43,'GROUPE',(SELECT id FROM groupe WHERE lettre='H'),(SELECT id FROM equipe WHERE code='ESP'),(SELECT id FROM equipe WHERE code='CPV'),'2026-06-15 18:00:00',0),
 (44,'GROUPE',(SELECT id FROM groupe WHERE lettre='H'),(SELECT id FROM equipe WHERE code='KSA'),(SELECT id FROM equipe WHERE code='URU'),'2026-06-15 18:00:00',0),
 (45,'GROUPE',(SELECT id FROM groupe WHERE lettre='H'),(SELECT id FROM equipe WHERE code='ESP'),(SELECT id FROM equipe WHERE code='KSA'),'2026-06-21 18:00:00',0),
 (46,'GROUPE',(SELECT id FROM groupe WHERE lettre='H'),(SELECT id FROM equipe WHERE code='URU'),(SELECT id FROM equipe WHERE code='CPV'),'2026-06-21 18:00:00',0),
 (47,'GROUPE',(SELECT id FROM groupe WHERE lettre='H'),(SELECT id FROM equipe WHERE code='URU'),(SELECT id FROM equipe WHERE code='ESP'),'2026-06-26 18:00:00',0),
 (48,'GROUPE',(SELECT id FROM groupe WHERE lettre='H'),(SELECT id FROM equipe WHERE code='CPV'),(SELECT id FROM equipe WHERE code='KSA'),'2026-06-26 18:00:00',0),
-- Groupe I
 (49,'GROUPE',(SELECT id FROM groupe WHERE lettre='I'),(SELECT id FROM equipe WHERE code='FRA'),(SELECT id FROM equipe WHERE code='SEN'),'2026-06-16 18:00:00',0),
 (50,'GROUPE',(SELECT id FROM groupe WHERE lettre='I'),(SELECT id FROM equipe WHERE code='IRQ'),(SELECT id FROM equipe WHERE code='NOR'),'2026-06-16 18:00:00',0),
 (51,'GROUPE',(SELECT id FROM groupe WHERE lettre='I'),(SELECT id FROM equipe WHERE code='FRA'),(SELECT id FROM equipe WHERE code='IRQ'),'2026-06-22 18:00:00',0),
 (52,'GROUPE',(SELECT id FROM groupe WHERE lettre='I'),(SELECT id FROM equipe WHERE code='NOR'),(SELECT id FROM equipe WHERE code='SEN'),'2026-06-22 18:00:00',0),
 (53,'GROUPE',(SELECT id FROM groupe WHERE lettre='I'),(SELECT id FROM equipe WHERE code='NOR'),(SELECT id FROM equipe WHERE code='FRA'),'2026-06-26 18:00:00',0),
 (54,'GROUPE',(SELECT id FROM groupe WHERE lettre='I'),(SELECT id FROM equipe WHERE code='SEN'),(SELECT id FROM equipe WHERE code='IRQ'),'2026-06-26 18:00:00',0),
-- Groupe J
 (55,'GROUPE',(SELECT id FROM groupe WHERE lettre='J'),(SELECT id FROM equipe WHERE code='ARG'),(SELECT id FROM equipe WHERE code='ALG'),'2026-06-16 18:00:00',0),
 (56,'GROUPE',(SELECT id FROM groupe WHERE lettre='J'),(SELECT id FROM equipe WHERE code='AUT'),(SELECT id FROM equipe WHERE code='JOR'),'2026-06-16 18:00:00',0),
 (57,'GROUPE',(SELECT id FROM groupe WHERE lettre='J'),(SELECT id FROM equipe WHERE code='ARG'),(SELECT id FROM equipe WHERE code='AUT'),'2026-06-22 18:00:00',0),
 (58,'GROUPE',(SELECT id FROM groupe WHERE lettre='J'),(SELECT id FROM equipe WHERE code='JOR'),(SELECT id FROM equipe WHERE code='ALG'),'2026-06-22 18:00:00',0),
 (59,'GROUPE',(SELECT id FROM groupe WHERE lettre='J'),(SELECT id FROM equipe WHERE code='JOR'),(SELECT id FROM equipe WHERE code='ARG'),'2026-06-27 18:00:00',0),
 (60,'GROUPE',(SELECT id FROM groupe WHERE lettre='J'),(SELECT id FROM equipe WHERE code='ALG'),(SELECT id FROM equipe WHERE code='AUT'),'2026-06-27 18:00:00',0),
-- Groupe K
 (61,'GROUPE',(SELECT id FROM groupe WHERE lettre='K'),(SELECT id FROM equipe WHERE code='POR'),(SELECT id FROM equipe WHERE code='COD'),'2026-06-17 18:00:00',0),
 (62,'GROUPE',(SELECT id FROM groupe WHERE lettre='K'),(SELECT id FROM equipe WHERE code='UZB'),(SELECT id FROM equipe WHERE code='COL'),'2026-06-17 18:00:00',0),
 (63,'GROUPE',(SELECT id FROM groupe WHERE lettre='K'),(SELECT id FROM equipe WHERE code='POR'),(SELECT id FROM equipe WHERE code='UZB'),'2026-06-23 18:00:00',0),
 (64,'GROUPE',(SELECT id FROM groupe WHERE lettre='K'),(SELECT id FROM equipe WHERE code='COL'),(SELECT id FROM equipe WHERE code='COD'),'2026-06-23 18:00:00',0),
 (65,'GROUPE',(SELECT id FROM groupe WHERE lettre='K'),(SELECT id FROM equipe WHERE code='COL'),(SELECT id FROM equipe WHERE code='POR'),'2026-06-27 18:00:00',0),
 (66,'GROUPE',(SELECT id FROM groupe WHERE lettre='K'),(SELECT id FROM equipe WHERE code='COD'),(SELECT id FROM equipe WHERE code='UZB'),'2026-06-27 18:00:00',0),
-- Groupe L
 (67,'GROUPE',(SELECT id FROM groupe WHERE lettre='L'),(SELECT id FROM equipe WHERE code='ENG'),(SELECT id FROM equipe WHERE code='CRO'),'2026-06-17 18:00:00',0),
 (68,'GROUPE',(SELECT id FROM groupe WHERE lettre='L'),(SELECT id FROM equipe WHERE code='GHA'),(SELECT id FROM equipe WHERE code='PAN'),'2026-06-17 18:00:00',0),
 (69,'GROUPE',(SELECT id FROM groupe WHERE lettre='L'),(SELECT id FROM equipe WHERE code='ENG'),(SELECT id FROM equipe WHERE code='GHA'),'2026-06-23 18:00:00',0),
 (70,'GROUPE',(SELECT id FROM groupe WHERE lettre='L'),(SELECT id FROM equipe WHERE code='PAN'),(SELECT id FROM equipe WHERE code='CRO'),'2026-06-23 18:00:00',0),
 (71,'GROUPE',(SELECT id FROM groupe WHERE lettre='L'),(SELECT id FROM equipe WHERE code='PAN'),(SELECT id FROM equipe WHERE code='ENG'),'2026-06-27 18:00:00',0),
 (72,'GROUPE',(SELECT id FROM groupe WHERE lettre='L'),(SELECT id FROM equipe WHERE code='CRO'),(SELECT id FROM equipe WHERE code='GHA'),'2026-06-27 18:00:00',0);
