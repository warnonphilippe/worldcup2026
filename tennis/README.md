# 🎾 Roland Garros 2026 Tracker

Application de suivi du tournoi Roland Garros 2026, inspirée du projet worldcup2026.

## Stack technique

| Couche | Technologie |
|--------|------------|
| Backend | Spring Boot 3.3.4 · Java 21 · MySQL 8.4 · Flyway |
| Frontend | Angular 18 · Signals · CSS vanilla (thème argile) |
| Auth | Keycloak 25.0 · PKCE |
| Infra | Docker · Docker Compose · nginx |

## Fonctionnalités

- **Tableau** — Tirage au sort avec bracket visuel (MESSIEURS / DAMES)
  - 1er tour en vue tableau (32 matches)
  - 2ème tour → Finale en vue bracket avec lignes de connexion
  - Cliquer sur un joueur pour simuler le vainqueur (non persisté)
- **Programme** — Matches par jour, groupés par terrain
  - Sélecteur de date horizontal
  - Encoder les résultats (admin uniquement)
- **Joueurs** — Liste des 64 joueurs/joueuses avec têtes de série

## Ports (pour coexister avec worldcup)

| Service | Port |
|---------|------|
| Frontend | 4201 |
| Backend | 8083 |
| Keycloak | 8082 |
| MySQL | 3307 |

## Démarrage rapide

```bash
cd tennis

# Démarrer toute la stack (infrastructure + backend Maven + frontend Angular CLI)
chmod +x start.sh
./start.sh
```

Accès :
- **Application** : http://localhost:4201
- **Swagger UI** : http://localhost:8083/swagger-ui.html
- **Keycloak** : http://localhost:8082
- **Admin** : `admin` / `admin`

## Démarrage manuel

```bash
# 1. Infrastructure Docker
docker compose up -d mysql keycloak

# 2. Backend (depuis tennis/backend/)
mvn spring-boot:run \
  -Dspring-boot.run.arguments="--DB_HOST=localhost --DB_PORT=3307 --DB_NAME=tennis --DB_USER=tennis --DB_PASSWORD=tennis --KEYCLOAK_ISSUER_URI=http://localhost:8082/realms/tennis --CORS_ORIGINS=http://localhost:4201"

# 3. Frontend (depuis tennis/frontend/)
TENNIS_API_URL=http://localhost:8083/api \
TENNIS_KEYCLOAK_URL=http://localhost:8082 \
ng serve --port 4201
```

## Données

**Messieurs (64 joueurs, 16 têtes de série) :**
Sinner (1), Alcaraz (2), Zverev (3), Djokovic (4), Medvedev (5), Ruud (6), Rune (7), Rublev (8)…

**Dames (64 joueuses, 16 têtes de série) :**
Sabalenka (1), Gauff (2), Keys (3), Rybakina (4), Andreeva (5), Pegula (6), Badosa (7), Paolini (8)…

**Structure du tableau (6 tours) :**
1er Tour → 2ème Tour → 3ème Tour → Quarts → Demi-finales → Finale

## API REST

| Méthode | Endpoint | Description | Auth |
|---------|----------|-------------|------|
| GET | `/api/joueurs?categorie=MESSIEURS` | Liste des joueurs | Public |
| GET | `/api/tableau?categorie=MESSIEURS` | Tableau par phases | Public |
| POST | `/api/tableau/simulation?categorie=MESSIEURS` | Tableau simulé | Public |
| GET | `/api/matches/jours` | Dates des matches | Public |
| GET | `/api/matches/jour?date=2026-05-25` | Programme du jour | Public |
| PUT | `/api/matches/{numero}/resultat` | Encoder résultat | ADMIN |

## Déploiement Docker (production)

```bash
cd tennis/deploy
chmod +x deploy.sh
./deploy.sh  # Build et push vers Docker Hub (pwarnon/)

# Démarrer la stack complète
docker compose -f tennis.yml up -d
```

## Structure

```
tennis/
├── backend/           Spring Boot REST API
│   └── src/main/
│       ├── java/      Entités, services, contrôleurs
│       └── resources/ application.yml, migrations Flyway V1-V5
├── frontend/          Angular 18 SPA
│   └── src/app/
│       ├── core/      ApiService, SimulationStore, modèles
│       └── features/  tableau/, programme/, joueurs/
├── docker/keycloak/   Image Keycloak avec realm pré-configuré
├── deploy/            Compose production + script de déploiement
├── docker-compose.yml Dev (MySQL + Keycloak, ports décalés)
└── start.sh           Démarrage one-shot
```
