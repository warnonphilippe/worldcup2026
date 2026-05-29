# Présentation de l'application
Application permettant de mémoriser la composition des groupes de la Coupe du Monde FIFA 2026
ainsi que la structure du tableau final, afin de permettre à l'utilisateur d'effectuer des
simulations et de consulter l'état réel des classements et des matches selon l'organisation
prévue du tournoi.

# Structure du projet
Tu généreras 2 sous-répertoires : `backend/` et `frontend/`.

## Backend

### Technologie
- Java 21, Spring Boot 3.x
- Base de données MySQL 8
- Authentification via Keycloak 24+
  - Realm : `worldcup`
  - Client backend : `worldcup-api` (confidential, bearer-only)
  - Client frontend : `worldcup-app` (public, Authorization Code + PKCE)
  - Un seul rôle initial : `ADMIN`, associé à un utilisateur `admin` / mot de passe `admin`
- Keycloak et MySQL lancés via Docker Compose (avec initialisation automatique du realm via import JSON)
- Exposer une documentation OpenAPI/Swagger sur `/swagger-ui.html`

### Architecture
3 couches classiques :
- `web` : contrôleurs REST
- `service` : logique métier
- `repository` : repositories JPA

### Modèle JPA
Entités minimales (liste non exhaustive) :
- `Groupe` : 12 groupes (A à L)
- `Equipe` : 48 équipes, avec nom, code FIFA, drapeau (URL ou code)
- `Match` : équipes, lieu, date, score équipe 1, score équipe 2, phase (GROUPE / R32 / R16 / QF / SF / FINALE)
- `ClassementGroupe` : position dans le groupe, points, différence de buts, etc.

#### Structure de la compétition FIFA 2026
- 48 équipes, 12 groupes de 4 → 6 matches par groupe
- Qualification pour le Round of 32 (R32) : top 2 de chaque groupe (24 équipes) + 8 meilleurs 3èmes
- Ensuite : Round of 16 (R16), Quarts de finale (QF), Demi-finales (SF), Finale
- La structure des matchs R32 est prédéfinie par la FIFA et dépend des classements de groupe ;
  les matchs des tours suivants dépendent des résultats précédents.
- **Cas particulier des 3èmes** : la désignation des 8 meilleurs 3èmes qualifiés et leur
  affectation aux matchs R32 suit des règles FIFA spécifiques — recherche la table officielle
  et implémente-la.

#### Initialisation des données
Recherche sur internet (site FIFA officiel ou source sportive fiable) la composition exacte
des 12 groupes et les 48 équipes participantes. Initialise la DB via des scripts SQL ou
des `data.sql` Spring Boot.
Pré-génère également tous les matchs de groupe et la structure vide des matchs R32→Finale
avec les références aux équipes à déterminer selon les classements.

### Fonctionnalités
- Consulter la composition des groupes et les classements
- Consulter les matches de chaque phase
- Importer les résultats de matches en bloc via JSON. Format attendu :
  ```json
  [{ "matchId": 1, "scoreEquipe1": 2, "scoreEquipe2": 1 }]
  ```
- Calculer automatiquement les classements de groupe après import
- Retourner le tableau complet (R32 → Finale) avec les équipes réelles si connues,
  ou les étiquettes conditionnelles (ex. "1er Groupe A") sinon
- API de simulation : accepte un classement de groupe modifié et retourne le tableau simulé,
  sans persister les changements

## Frontend

### Technologie
- Angular 17+ (standalone components)
- CSS vanilla (pas de framework UI)
- Authentification via `keycloak-angular` et `keycloak-js`

### Fonctionnalités
- Afficher les classements des 12 groupes
- Drag & drop dans chaque groupe pour simuler l'ordre du classement
- Afficher le tableau de la compétition (R32 → Finale) mis à jour selon les classements
- Pour les matchs dont le vainqueur n'est pas encore connu, afficher un sélecteur permettant
  à l'utilisateur de désigner le vainqueur pour faire progresser le tableau
- Distinction visuelle claire entre état réel (données persistées) et simulation (état local UI)
