-- ===========================================================================
-- Seed : 12 groupes et 48 équipes.
--
-- Composition officielle issue du TIRAGE FINAL de la Coupe du Monde FIFA 2026
-- (5 décembre 2025, Kennedy Center, Washington D.C.).
-- Sources : FIFA / NBC Sports.
-- ===========================================================================

INSERT INTO groupe (lettre) VALUES
 ('A'),('B'),('C'),('D'),('E'),('F'),('G'),('H'),('I'),('J'),('K'),('L');

INSERT INTO equipe (code, nom, confederation, drapeau, groupe_id) VALUES
-- Groupe A
 ('MEX','Mexique','CONCACAF','🇲🇽',(SELECT id FROM groupe WHERE lettre='A')),
 ('KOR','Corée du Sud','AFC','🇰🇷',(SELECT id FROM groupe WHERE lettre='A')),
 ('RSA','Afrique du Sud','CAF','🇿🇦',(SELECT id FROM groupe WHERE lettre='A')),
 ('CZE','Tchéquie','UEFA','🇨🇿',(SELECT id FROM groupe WHERE lettre='A')),
-- Groupe B
 ('CAN','Canada','CONCACAF','🇨🇦',(SELECT id FROM groupe WHERE lettre='B')),
 ('SUI','Suisse','UEFA','🇨🇭',(SELECT id FROM groupe WHERE lettre='B')),
 ('QAT','Qatar','AFC','🇶🇦',(SELECT id FROM groupe WHERE lettre='B')),
 ('BIH','Bosnie-Herzégovine','UEFA','🇧🇦',(SELECT id FROM groupe WHERE lettre='B')),
-- Groupe C
 ('BRA','Brésil','CONMEBOL','🇧🇷',(SELECT id FROM groupe WHERE lettre='C')),
 ('MAR','Maroc','CAF','🇲🇦',(SELECT id FROM groupe WHERE lettre='C')),
 ('SCO','Écosse','UEFA','🏴',(SELECT id FROM groupe WHERE lettre='C')),
 ('HAI','Haïti','CONCACAF','🇭🇹',(SELECT id FROM groupe WHERE lettre='C')),
-- Groupe D
 ('USA','États-Unis','CONCACAF','🇺🇸',(SELECT id FROM groupe WHERE lettre='D')),
 ('PAR','Paraguay','CONMEBOL','🇵🇾',(SELECT id FROM groupe WHERE lettre='D')),
 ('AUS','Australie','AFC','🇦🇺',(SELECT id FROM groupe WHERE lettre='D')),
 ('TUR','Turquie','UEFA','🇹🇷',(SELECT id FROM groupe WHERE lettre='D')),
-- Groupe E
 ('GER','Allemagne','UEFA','🇩🇪',(SELECT id FROM groupe WHERE lettre='E')),
 ('ECU','Équateur','CONMEBOL','🇪🇨',(SELECT id FROM groupe WHERE lettre='E')),
 ('CIV','Côte d''Ivoire','CAF','🇨🇮',(SELECT id FROM groupe WHERE lettre='E')),
 ('CUW','Curaçao','CONCACAF','🇨🇼',(SELECT id FROM groupe WHERE lettre='E')),
-- Groupe F
 ('NED','Pays-Bas','UEFA','🇳🇱',(SELECT id FROM groupe WHERE lettre='F')),
 ('JPN','Japon','AFC','🇯🇵',(SELECT id FROM groupe WHERE lettre='F')),
 ('TUN','Tunisie','CAF','🇹🇳',(SELECT id FROM groupe WHERE lettre='F')),
 ('SWE','Suède','UEFA','🇸🇪',(SELECT id FROM groupe WHERE lettre='F')),
-- Groupe G
 ('BEL','Belgique','UEFA','🇧🇪',(SELECT id FROM groupe WHERE lettre='G')),
 ('IRN','Iran','AFC','🇮🇷',(SELECT id FROM groupe WHERE lettre='G')),
 ('EGY','Égypte','CAF','🇪🇬',(SELECT id FROM groupe WHERE lettre='G')),
 ('NZL','Nouvelle-Zélande','OFC','🇳🇿',(SELECT id FROM groupe WHERE lettre='G')),
-- Groupe H
 ('ESP','Espagne','UEFA','🇪🇸',(SELECT id FROM groupe WHERE lettre='H')),
 ('URU','Uruguay','CONMEBOL','🇺🇾',(SELECT id FROM groupe WHERE lettre='H')),
 ('KSA','Arabie Saoudite','AFC','🇸🇦',(SELECT id FROM groupe WHERE lettre='H')),
 ('CPV','Cap-Vert','CAF','🇨🇻',(SELECT id FROM groupe WHERE lettre='H')),
-- Groupe I
 ('FRA','France','UEFA','🇫🇷',(SELECT id FROM groupe WHERE lettre='I')),
 ('SEN','Sénégal','CAF','🇸🇳',(SELECT id FROM groupe WHERE lettre='I')),
 ('NOR','Norvège','UEFA','🇳🇴',(SELECT id FROM groupe WHERE lettre='I')),
 ('IRQ','Irak','AFC','🇮🇶',(SELECT id FROM groupe WHERE lettre='I')),
-- Groupe J
 ('ARG','Argentine','CONMEBOL','🇦🇷',(SELECT id FROM groupe WHERE lettre='J')),
 ('AUT','Autriche','UEFA','🇦🇹',(SELECT id FROM groupe WHERE lettre='J')),
 ('ALG','Algérie','CAF','🇩🇿',(SELECT id FROM groupe WHERE lettre='J')),
 ('JOR','Jordanie','AFC','🇯🇴',(SELECT id FROM groupe WHERE lettre='J')),
-- Groupe K
 ('POR','Portugal','UEFA','🇵🇹',(SELECT id FROM groupe WHERE lettre='K')),
 ('COL','Colombie','CONMEBOL','🇨🇴',(SELECT id FROM groupe WHERE lettre='K')),
 ('UZB','Ouzbékistan','AFC','🇺🇿',(SELECT id FROM groupe WHERE lettre='K')),
 ('COD','RD Congo','CAF','🇨🇩',(SELECT id FROM groupe WHERE lettre='K')),
-- Groupe L
 ('ENG','Angleterre','UEFA','🏴',(SELECT id FROM groupe WHERE lettre='L')),
 ('CRO','Croatie','UEFA','🇭🇷',(SELECT id FROM groupe WHERE lettre='L')),
 ('PAN','Panama','CONCACAF','🇵🇦',(SELECT id FROM groupe WHERE lettre='L')),
 ('GHA','Ghana','CAF','🇬🇭',(SELECT id FROM groupe WHERE lettre='L'));
