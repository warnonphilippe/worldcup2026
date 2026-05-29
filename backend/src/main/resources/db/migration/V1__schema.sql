-- Schema for the World Cup 2026 application.

CREATE TABLE groupe (
    id     BIGINT       NOT NULL AUTO_INCREMENT,
    lettre VARCHAR(1)   NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uk_groupe_lettre (lettre)
) ENGINE = InnoDB;

CREATE TABLE equipe (
    id            BIGINT       NOT NULL AUTO_INCREMENT,
    code          VARCHAR(3)   NOT NULL,
    nom           VARCHAR(100) NOT NULL,
    confederation VARCHAR(30),
    drapeau       VARCHAR(255),
    groupe_id     BIGINT,
    PRIMARY KEY (id),
    UNIQUE KEY uk_equipe_code (code),
    CONSTRAINT fk_equipe_groupe FOREIGN KEY (groupe_id) REFERENCES groupe (id)
) ENGINE = InnoDB;

CREATE TABLE matche (
    id         BIGINT      NOT NULL AUTO_INCREMENT,
    numero     INT         NOT NULL,
    phase      VARCHAR(16) NOT NULL,
    groupe_id  BIGINT,
    equipe1_id BIGINT,
    equipe2_id BIGINT,
    slot1_ref  VARCHAR(16),
    slot2_ref  VARCHAR(16),
    stade      VARCHAR(100),
    ville      VARCHAR(100),
    date_match DATETIME,
    score1     INT,
    score2     INT,
    joue       BIT(1)      NOT NULL DEFAULT b'0',
    PRIMARY KEY (id),
    UNIQUE KEY uk_matche_numero (numero),
    CONSTRAINT fk_matche_groupe  FOREIGN KEY (groupe_id)  REFERENCES groupe (id),
    CONSTRAINT fk_matche_equipe1 FOREIGN KEY (equipe1_id) REFERENCES equipe (id),
    CONSTRAINT fk_matche_equipe2 FOREIGN KEY (equipe2_id) REFERENCES equipe (id)
) ENGINE = InnoDB;
