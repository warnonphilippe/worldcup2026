# Coupe du Monde FIFA 2026 — Simulateur

Application de mémorisation des groupes et du tableau final de la Coupe du Monde 2026,
permettant de consulter les classements/matches réels et d'effectuer des simulations
(réordonner les groupes par drag & drop, choisir les vainqueurs des matches à élimination directe).

Générée à partir de [`init-prompt.md`](init-prompt.md).

## Architecture

```
worldcup/
├── backend/     Spring Boot 3 (Java 21), MySQL, Keycloak (resource server), OpenAPI
├── frontend/    Angular 18, vanilla CSS, keycloak-angular (drag & drop + bracket)
├── docker/      Realm Keycloak à importer
└── docker-compose.yml   MySQL + Keycloak (+ backend optionnel)
```

### Backend — 3 couches
- `web` : contrôleurs REST + DTO
- `service` : logique métier (classements, résolution du tableau, simulation, import)
- `repository` : entités JPA + repositories

La logique du tableau repose sur des **références de slot** textuelles (`1A`, `2B`, `3CDFGH`,
`W74`, `L101`) résolues à l'exécution selon les classements et résultats connus
(voir `BracketService`).

## Démarrage rapide

Un seul script lance tout (conteneurs Docker, backend, frontend) :
```bash
./start.sh
```
Il attend que chaque brique soit prête, écrit les logs dans `logs/`, et installe
automatiquement Maven 3.9 en local (`.tools/`) si le `mvn` du système est trop ancien.
`Ctrl+C` arrête backend + frontend (les conteneurs restent actifs ; `docker compose down`
pour les stopper).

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

Seul point encore **illustratif** : l'appariement exact des 1ers/2es/3es en R32 suit
l'Annexe C officielle (495 combinaisons). La structure fournie dans
`V4__seed_matches_finale.sql` est cohérente et fonctionnelle ; remplacer les refs de slot
pour coller à l'Annexe C si une fidélité totale est requise.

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
