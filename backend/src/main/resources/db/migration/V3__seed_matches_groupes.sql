-- 72 matches de phase de groupe (6 par groupe, round-robin).
-- Pour 4 équipes [t1,t2,t3,t4] : t1-t2, t3-t4, t1-t3, t2-t4, t1-t4, t2-t3.
-- Composition conforme au tirage final FIFA 2026 (voir V2).

INSERT INTO matche (numero, phase, groupe_id, equipe1_id, equipe2_id, joue) VALUES
-- Groupe A : MEX,KOR,RSA,CZE
 (1,'GROUPE',(SELECT id FROM groupe WHERE lettre='A'),(SELECT id FROM equipe WHERE code='MEX'),(SELECT id FROM equipe WHERE code='KOR'),0),
 (2,'GROUPE',(SELECT id FROM groupe WHERE lettre='A'),(SELECT id FROM equipe WHERE code='RSA'),(SELECT id FROM equipe WHERE code='CZE'),0),
 (3,'GROUPE',(SELECT id FROM groupe WHERE lettre='A'),(SELECT id FROM equipe WHERE code='MEX'),(SELECT id FROM equipe WHERE code='RSA'),0),
 (4,'GROUPE',(SELECT id FROM groupe WHERE lettre='A'),(SELECT id FROM equipe WHERE code='KOR'),(SELECT id FROM equipe WHERE code='CZE'),0),
 (5,'GROUPE',(SELECT id FROM groupe WHERE lettre='A'),(SELECT id FROM equipe WHERE code='MEX'),(SELECT id FROM equipe WHERE code='CZE'),0),
 (6,'GROUPE',(SELECT id FROM groupe WHERE lettre='A'),(SELECT id FROM equipe WHERE code='KOR'),(SELECT id FROM equipe WHERE code='RSA'),0),
-- Groupe B : CAN,SUI,QAT,BIH
 (7,'GROUPE',(SELECT id FROM groupe WHERE lettre='B'),(SELECT id FROM equipe WHERE code='CAN'),(SELECT id FROM equipe WHERE code='SUI'),0),
 (8,'GROUPE',(SELECT id FROM groupe WHERE lettre='B'),(SELECT id FROM equipe WHERE code='QAT'),(SELECT id FROM equipe WHERE code='BIH'),0),
 (9,'GROUPE',(SELECT id FROM groupe WHERE lettre='B'),(SELECT id FROM equipe WHERE code='CAN'),(SELECT id FROM equipe WHERE code='QAT'),0),
 (10,'GROUPE',(SELECT id FROM groupe WHERE lettre='B'),(SELECT id FROM equipe WHERE code='SUI'),(SELECT id FROM equipe WHERE code='BIH'),0),
 (11,'GROUPE',(SELECT id FROM groupe WHERE lettre='B'),(SELECT id FROM equipe WHERE code='CAN'),(SELECT id FROM equipe WHERE code='BIH'),0),
 (12,'GROUPE',(SELECT id FROM groupe WHERE lettre='B'),(SELECT id FROM equipe WHERE code='SUI'),(SELECT id FROM equipe WHERE code='QAT'),0),
-- Groupe C : BRA,MAR,SCO,HAI
 (13,'GROUPE',(SELECT id FROM groupe WHERE lettre='C'),(SELECT id FROM equipe WHERE code='BRA'),(SELECT id FROM equipe WHERE code='MAR'),0),
 (14,'GROUPE',(SELECT id FROM groupe WHERE lettre='C'),(SELECT id FROM equipe WHERE code='SCO'),(SELECT id FROM equipe WHERE code='HAI'),0),
 (15,'GROUPE',(SELECT id FROM groupe WHERE lettre='C'),(SELECT id FROM equipe WHERE code='BRA'),(SELECT id FROM equipe WHERE code='SCO'),0),
 (16,'GROUPE',(SELECT id FROM groupe WHERE lettre='C'),(SELECT id FROM equipe WHERE code='MAR'),(SELECT id FROM equipe WHERE code='HAI'),0),
 (17,'GROUPE',(SELECT id FROM groupe WHERE lettre='C'),(SELECT id FROM equipe WHERE code='BRA'),(SELECT id FROM equipe WHERE code='HAI'),0),
 (18,'GROUPE',(SELECT id FROM groupe WHERE lettre='C'),(SELECT id FROM equipe WHERE code='MAR'),(SELECT id FROM equipe WHERE code='SCO'),0),
-- Groupe D : USA,PAR,AUS,TUR
 (19,'GROUPE',(SELECT id FROM groupe WHERE lettre='D'),(SELECT id FROM equipe WHERE code='USA'),(SELECT id FROM equipe WHERE code='PAR'),0),
 (20,'GROUPE',(SELECT id FROM groupe WHERE lettre='D'),(SELECT id FROM equipe WHERE code='AUS'),(SELECT id FROM equipe WHERE code='TUR'),0),
 (21,'GROUPE',(SELECT id FROM groupe WHERE lettre='D'),(SELECT id FROM equipe WHERE code='USA'),(SELECT id FROM equipe WHERE code='AUS'),0),
 (22,'GROUPE',(SELECT id FROM groupe WHERE lettre='D'),(SELECT id FROM equipe WHERE code='PAR'),(SELECT id FROM equipe WHERE code='TUR'),0),
 (23,'GROUPE',(SELECT id FROM groupe WHERE lettre='D'),(SELECT id FROM equipe WHERE code='USA'),(SELECT id FROM equipe WHERE code='TUR'),0),
 (24,'GROUPE',(SELECT id FROM groupe WHERE lettre='D'),(SELECT id FROM equipe WHERE code='PAR'),(SELECT id FROM equipe WHERE code='AUS'),0),
-- Groupe E : GER,ECU,CIV,CUW
 (25,'GROUPE',(SELECT id FROM groupe WHERE lettre='E'),(SELECT id FROM equipe WHERE code='GER'),(SELECT id FROM equipe WHERE code='ECU'),0),
 (26,'GROUPE',(SELECT id FROM groupe WHERE lettre='E'),(SELECT id FROM equipe WHERE code='CIV'),(SELECT id FROM equipe WHERE code='CUW'),0),
 (27,'GROUPE',(SELECT id FROM groupe WHERE lettre='E'),(SELECT id FROM equipe WHERE code='GER'),(SELECT id FROM equipe WHERE code='CIV'),0),
 (28,'GROUPE',(SELECT id FROM groupe WHERE lettre='E'),(SELECT id FROM equipe WHERE code='ECU'),(SELECT id FROM equipe WHERE code='CUW'),0),
 (29,'GROUPE',(SELECT id FROM groupe WHERE lettre='E'),(SELECT id FROM equipe WHERE code='GER'),(SELECT id FROM equipe WHERE code='CUW'),0),
 (30,'GROUPE',(SELECT id FROM groupe WHERE lettre='E'),(SELECT id FROM equipe WHERE code='ECU'),(SELECT id FROM equipe WHERE code='CIV'),0),
-- Groupe F : NED,JPN,TUN,SWE
 (31,'GROUPE',(SELECT id FROM groupe WHERE lettre='F'),(SELECT id FROM equipe WHERE code='NED'),(SELECT id FROM equipe WHERE code='JPN'),0),
 (32,'GROUPE',(SELECT id FROM groupe WHERE lettre='F'),(SELECT id FROM equipe WHERE code='TUN'),(SELECT id FROM equipe WHERE code='SWE'),0),
 (33,'GROUPE',(SELECT id FROM groupe WHERE lettre='F'),(SELECT id FROM equipe WHERE code='NED'),(SELECT id FROM equipe WHERE code='TUN'),0),
 (34,'GROUPE',(SELECT id FROM groupe WHERE lettre='F'),(SELECT id FROM equipe WHERE code='JPN'),(SELECT id FROM equipe WHERE code='SWE'),0),
 (35,'GROUPE',(SELECT id FROM groupe WHERE lettre='F'),(SELECT id FROM equipe WHERE code='NED'),(SELECT id FROM equipe WHERE code='SWE'),0),
 (36,'GROUPE',(SELECT id FROM groupe WHERE lettre='F'),(SELECT id FROM equipe WHERE code='JPN'),(SELECT id FROM equipe WHERE code='TUN'),0),
-- Groupe G : BEL,IRN,EGY,NZL
 (37,'GROUPE',(SELECT id FROM groupe WHERE lettre='G'),(SELECT id FROM equipe WHERE code='BEL'),(SELECT id FROM equipe WHERE code='IRN'),0),
 (38,'GROUPE',(SELECT id FROM groupe WHERE lettre='G'),(SELECT id FROM equipe WHERE code='EGY'),(SELECT id FROM equipe WHERE code='NZL'),0),
 (39,'GROUPE',(SELECT id FROM groupe WHERE lettre='G'),(SELECT id FROM equipe WHERE code='BEL'),(SELECT id FROM equipe WHERE code='EGY'),0),
 (40,'GROUPE',(SELECT id FROM groupe WHERE lettre='G'),(SELECT id FROM equipe WHERE code='IRN'),(SELECT id FROM equipe WHERE code='NZL'),0),
 (41,'GROUPE',(SELECT id FROM groupe WHERE lettre='G'),(SELECT id FROM equipe WHERE code='BEL'),(SELECT id FROM equipe WHERE code='NZL'),0),
 (42,'GROUPE',(SELECT id FROM groupe WHERE lettre='G'),(SELECT id FROM equipe WHERE code='IRN'),(SELECT id FROM equipe WHERE code='EGY'),0),
-- Groupe H : ESP,URU,KSA,CPV
 (43,'GROUPE',(SELECT id FROM groupe WHERE lettre='H'),(SELECT id FROM equipe WHERE code='ESP'),(SELECT id FROM equipe WHERE code='URU'),0),
 (44,'GROUPE',(SELECT id FROM groupe WHERE lettre='H'),(SELECT id FROM equipe WHERE code='KSA'),(SELECT id FROM equipe WHERE code='CPV'),0),
 (45,'GROUPE',(SELECT id FROM groupe WHERE lettre='H'),(SELECT id FROM equipe WHERE code='ESP'),(SELECT id FROM equipe WHERE code='KSA'),0),
 (46,'GROUPE',(SELECT id FROM groupe WHERE lettre='H'),(SELECT id FROM equipe WHERE code='URU'),(SELECT id FROM equipe WHERE code='CPV'),0),
 (47,'GROUPE',(SELECT id FROM groupe WHERE lettre='H'),(SELECT id FROM equipe WHERE code='ESP'),(SELECT id FROM equipe WHERE code='CPV'),0),
 (48,'GROUPE',(SELECT id FROM groupe WHERE lettre='H'),(SELECT id FROM equipe WHERE code='URU'),(SELECT id FROM equipe WHERE code='KSA'),0),
-- Groupe I : FRA,SEN,NOR,IRQ
 (49,'GROUPE',(SELECT id FROM groupe WHERE lettre='I'),(SELECT id FROM equipe WHERE code='FRA'),(SELECT id FROM equipe WHERE code='SEN'),0),
 (50,'GROUPE',(SELECT id FROM groupe WHERE lettre='I'),(SELECT id FROM equipe WHERE code='NOR'),(SELECT id FROM equipe WHERE code='IRQ'),0),
 (51,'GROUPE',(SELECT id FROM groupe WHERE lettre='I'),(SELECT id FROM equipe WHERE code='FRA'),(SELECT id FROM equipe WHERE code='NOR'),0),
 (52,'GROUPE',(SELECT id FROM groupe WHERE lettre='I'),(SELECT id FROM equipe WHERE code='SEN'),(SELECT id FROM equipe WHERE code='IRQ'),0),
 (53,'GROUPE',(SELECT id FROM groupe WHERE lettre='I'),(SELECT id FROM equipe WHERE code='FRA'),(SELECT id FROM equipe WHERE code='IRQ'),0),
 (54,'GROUPE',(SELECT id FROM groupe WHERE lettre='I'),(SELECT id FROM equipe WHERE code='SEN'),(SELECT id FROM equipe WHERE code='NOR'),0),
-- Groupe J : ARG,AUT,ALG,JOR
 (55,'GROUPE',(SELECT id FROM groupe WHERE lettre='J'),(SELECT id FROM equipe WHERE code='ARG'),(SELECT id FROM equipe WHERE code='AUT'),0),
 (56,'GROUPE',(SELECT id FROM groupe WHERE lettre='J'),(SELECT id FROM equipe WHERE code='ALG'),(SELECT id FROM equipe WHERE code='JOR'),0),
 (57,'GROUPE',(SELECT id FROM groupe WHERE lettre='J'),(SELECT id FROM equipe WHERE code='ARG'),(SELECT id FROM equipe WHERE code='ALG'),0),
 (58,'GROUPE',(SELECT id FROM groupe WHERE lettre='J'),(SELECT id FROM equipe WHERE code='AUT'),(SELECT id FROM equipe WHERE code='JOR'),0),
 (59,'GROUPE',(SELECT id FROM groupe WHERE lettre='J'),(SELECT id FROM equipe WHERE code='ARG'),(SELECT id FROM equipe WHERE code='JOR'),0),
 (60,'GROUPE',(SELECT id FROM groupe WHERE lettre='J'),(SELECT id FROM equipe WHERE code='AUT'),(SELECT id FROM equipe WHERE code='ALG'),0),
-- Groupe K : POR,COL,UZB,COD
 (61,'GROUPE',(SELECT id FROM groupe WHERE lettre='K'),(SELECT id FROM equipe WHERE code='POR'),(SELECT id FROM equipe WHERE code='COL'),0),
 (62,'GROUPE',(SELECT id FROM groupe WHERE lettre='K'),(SELECT id FROM equipe WHERE code='UZB'),(SELECT id FROM equipe WHERE code='COD'),0),
 (63,'GROUPE',(SELECT id FROM groupe WHERE lettre='K'),(SELECT id FROM equipe WHERE code='POR'),(SELECT id FROM equipe WHERE code='UZB'),0),
 (64,'GROUPE',(SELECT id FROM groupe WHERE lettre='K'),(SELECT id FROM equipe WHERE code='COL'),(SELECT id FROM equipe WHERE code='COD'),0),
 (65,'GROUPE',(SELECT id FROM groupe WHERE lettre='K'),(SELECT id FROM equipe WHERE code='POR'),(SELECT id FROM equipe WHERE code='COD'),0),
 (66,'GROUPE',(SELECT id FROM groupe WHERE lettre='K'),(SELECT id FROM equipe WHERE code='COL'),(SELECT id FROM equipe WHERE code='UZB'),0),
-- Groupe L : ENG,CRO,PAN,GHA
 (67,'GROUPE',(SELECT id FROM groupe WHERE lettre='L'),(SELECT id FROM equipe WHERE code='ENG'),(SELECT id FROM equipe WHERE code='CRO'),0),
 (68,'GROUPE',(SELECT id FROM groupe WHERE lettre='L'),(SELECT id FROM equipe WHERE code='PAN'),(SELECT id FROM equipe WHERE code='GHA'),0),
 (69,'GROUPE',(SELECT id FROM groupe WHERE lettre='L'),(SELECT id FROM equipe WHERE code='ENG'),(SELECT id FROM equipe WHERE code='PAN'),0),
 (70,'GROUPE',(SELECT id FROM groupe WHERE lettre='L'),(SELECT id FROM equipe WHERE code='CRO'),(SELECT id FROM equipe WHERE code='GHA'),0),
 (71,'GROUPE',(SELECT id FROM groupe WHERE lettre='L'),(SELECT id FROM equipe WHERE code='ENG'),(SELECT id FROM equipe WHERE code='GHA'),0),
 (72,'GROUPE',(SELECT id FROM groupe WHERE lettre='L'),(SELECT id FROM equipe WHERE code='CRO'),(SELECT id FROM equipe WHERE code='PAN'),0);
