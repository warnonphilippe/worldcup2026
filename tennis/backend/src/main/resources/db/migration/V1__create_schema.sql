CREATE TABLE joueur (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  prenom VARCHAR(100) NOT NULL,
  nom VARCHAR(100) NOT NULL,
  nationalite VARCHAR(100) NOT NULL,
  code CHAR(3) NOT NULL,
  drapeau VARCHAR(10) NOT NULL,
  classement INT NOT NULL,
  tete_de_serie INT,
  categorie VARCHAR(20) NOT NULL
);

CREATE TABLE match_tennis (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  numero INT NOT NULL UNIQUE,
  phase VARCHAR(30) NOT NULL,
  categorie VARCHAR(20) NOT NULL,
  joueur1_id BIGINT REFERENCES joueur(id),
  joueur2_id BIGINT REFERENCES joueur(id),
  slot1_ref VARCHAR(20),
  slot2_ref VARCHAR(20),
  terrain VARCHAR(100),
  date_match DATETIME,
  score VARCHAR(100),
  vainqueur_id BIGINT REFERENCES joueur(id),
  joue BOOLEAN NOT NULL DEFAULT FALSE
);
