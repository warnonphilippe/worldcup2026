# Coupe du Monde FIFA 2026 — Simulateur

Application de mémorisation des groupes et du tableau final de la Coupe du Monde 2026,
permettant de consulter les classements/matches réels et d'effectuer des simulations
(réordonner les groupes par drag & drop, choisir les vainqueurs des matches à élimination directe).

Générée à partir de [`init-prompt.md`](init-prompt.md).

## Architecture

```
worldcup/
├── backend/             Spring Boot 3 (Java 21), MySQL, Keycloak (resource server), OpenAPI
├── frontend/            Angular 18, vanilla CSS, keycloak-angular (drag & drop + bracket)
├── docker/              Realm Keycloak à importer
├── deploy/              Images Docker publiées — déploiement sans outillage Java/Node
│   ├── worldcup.yml     Compose tout-en-un (MySQL + Keycloak + backend + frontend)
│   └── deploy.sh        Build & push des images vers Docker Hub (pwarnon/)
├── docker-compose.yml   MySQL + Keycloak (+ backend optionnel)
├── start.sh             Script tout-en-un (conteneurs + backend + frontend)
└── stop.sh              Arrête tout (conteneurs + process hôte), quel que soit le mode
```

### Backend — 3 couches
- `web` : contrôleurs REST + DTO
- `service` : logique métier (classements, résolution du tableau, simulation, import)
- `repository` : entités JPA + repositories

La logique du tableau repose sur des **références de slot** textuelles (`1A`, `2B`, `3CDFGH`,
`W74`, `L101`) résolues à l'exécution selon les classements et résultats connus
(voir `BracketService`).

## Déploiement via images Docker (sans Java ni Node)

Les images sont publiées sur Docker Hub (`pwarnon/worldcup`, `pwarnon/worldcup-ui` et
`pwarnon/worldcup-keycloak`). Un PC équipé uniquement de Docker suffit — aucun fichier
supplémentaire n'est requis, le realm Keycloak est embarqué dans l'image.

```bash
# Récupérer le dossier deploy/ (ou cloner le dépôt), puis :
docker compose -f deploy/worldcup.yml up
```

| Service   | URL                              |
|-----------|----------------------------------|
| Frontend  | http://localhost:4200            |
| Backend   | http://localhost:8080/api        |
| Swagger   | http://localhost:8080/swagger-ui.html |
| Keycloak  | http://localhost:8081 (admin / admin) |

Les URLs sont configurables via variables d'environnement dans `worldcup.yml`
(`API_URL`, `KEYCLOAK_URL`, `KEYCLOAK_REALM`, `KEYCLOAK_CLIENT_ID`).

### Publier de nouvelles images

Nécessite d'avoir fait `docker login` (Docker Hub) au préalable.

```bash
./deploy/deploy.sh          # publie :latest
./deploy/deploy.sh 1.0.0    # publie :1.0.0 et :latest
```

---

## Démarrage rapide

Un seul script lance tout (conteneurs Docker, backend, frontend) :
```bash
./start.sh
```
Il attend que chaque brique soit prête, écrit les logs dans `logs/`, et installe
automatiquement Maven 3.9 en local (`.tools/`) si le `mvn` du système est trop ancien.
`Ctrl+C` arrête backend + frontend (les conteneurs restent actifs ; `docker compose down`
pour les stopper).

### Tout arrêter

```bash
./stop.sh            # arrête tout, conserve les données MySQL
./stop.sh --volumes  # arrête tout ET efface la DB
```
Ce script arrête les conteneurs des **deux** fichiers compose et tue les process hôte
résiduels sur les ports 8080 / 4200, que le lancement ait été fait via `start.sh` ou
`deploy/worldcup.yml`. Utile notamment si un backend lancé par `start.sh` survit à un
`Ctrl+C` et bloque le port 8080 pour un déploiement conteneurisé ultérieur.

> **Ne mélangez pas les deux modes simultanément** : `start.sh` et `deploy/worldcup.yml`
> se disputent les ports 8080/4200. Lancez `./stop.sh` avant de passer de l'un à l'autre.

## Démarrage manuel (étape par étape)

### 1. Infrastructure (MySQL + Keycloak)
```bash
docker compose up -d mysql keycloak
```
- MySQL : `localhost:3306` (db `worldcup`, user `worldcup` / `worldcup`)
- Keycloak : http://localhost:8081 (console admin `admin` / `admin`)
  - Realm `worldcup`, rôle `ADMIN`, utilisateur `admin` / `admin`
  - Clients : `worldcup-api` (resource server) et `worldcup-app` (SPA, PKCE)

### 2. Backend
```bash
cd backend
mvn spring-boot:run        # Maven 3.9+ recommandé
```
- API : http://localhost:8080/api
- Swagger : http://localhost:8080/swagger-ui.html
- Flyway crée le schéma et insère groupes, équipes et matches au premier démarrage.

### 3. Frontend
```bash
cd frontend
npm install
npm start                  # http://localhost:4200
```

### Tout en conteneurs (optionnel)
```bash
docker compose --profile full up --build
```

## Fonctionnalités

| Fonctionnalité | Accès |
|---|---|
| Consulter groupes, classements, matches | public |
| Matchs du jour (sélection de la date, regroupés par groupe) | public |
| Encoder le résultat d'un match depuis la page du jour (`PUT /api/matches/{numero}/resultat`) | **ADMIN** (Keycloak) |
| Tableau final (R32 → Finale) | public |
| Simulation (drag & drop groupes, choix vainqueurs) | public, non persisté |
| Import en bloc des résultats (`POST /api/matches/import`) | **ADMIN** (Keycloak) |

Format d'import JSON :
```json
[{ "matchNumero": 1, "score1": 2, "score2": 1 }]
```

## Données

La composition des **12 groupes (A–L)** correspond au **tirage final officiel FIFA 2026**
(5 décembre 2025, sources FIFA / NBC Sports), dans
`backend/src/main/resources/db/migration/V2__seed_groupes_equipes.sql`.

La **structure du tableau** (`V4__seed_matches_finale.sql`) suit le **bracket officiel FIFA 2026**
(matches 73→104 : appariements R32 et progression R16/QF/SF/finale). Seule reste **approximative**
l'attribution de *chaque* meilleur 3e à son slot, qui dépend de la combinaison des 8 troisièmes
qualifiés (Annexe C, 495 combinaisons) : le `BracketService` fait une affectation gloutonne
respectant les groupes candidats officiels de chaque slot.

## Résolution des dépendances Maven
Le projet embarque `backend/.mvn/settings.xml` (mirror Maven Central) activé automatiquement
via `backend/.mvn/maven.config`. Les `mvn …` lancés depuis `backend/` résolvent donc les
dépendances **depuis Maven Central, sans passer par le nexus d'entreprise**, quel que soit
le `~/.m2/settings.xml` global.

## Notes techniques
- L'`issuer-uri` Keycloak est `http://localhost:8081/realms/worldcup`. En exécutant le backend
  dans un conteneur, alignez `KEYCLOAK_ISSUER_URI` et le hostname Keycloak pour éviter un
  mismatch du claim `iss`.
- Les lectures sont publiques (CORS autorisé pour `http://localhost:4200`) ; seules les
  mutations exigent le rôle `ADMIN`.
