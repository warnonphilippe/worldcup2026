# Déploiement portable — World Cup 2026

`worldcup.yml` permet de lancer toute l'application sur n'importe quel PC/Mac
(avec Docker) via des images publiées sur Docker Hub `pwarnon`.

## Particularité : serveur OIDC léger au lieu de Keycloak

Pour éviter d'embarquer un Keycloak (~450 Mo, ~1 Go de RAM) dans un fichier à
distribuer, le déploiement utilise un **émulateur OIDC maison** (`oidc/`,
image `pwarnon/worldcup-oidc` ~145 Mo, Node) qui reproduit ce dont l'app a besoin :

- mêmes endpoints que Keycloak : `/realms/worldcup/protocol/openid-connect/{auth,token,userinfo,logout,certs}` ;
- même format de jeton : JWT RS256 avec `realm_access.roles=["ADMIN"]` ;
- même utilisateur / rôle : **admin / admin**, rôle **ADMIN** ;
- client public **worldcup-app** (Authorization Code + PKCE), refresh token.

Le **frontend (keycloak-js) et le backend ne changent pas** : ils croient parler à Keycloak.

> En dehors de ce dossier `deploy/`, l'environnement de développement
> (`docker-compose.yml`, `start.sh`, `docker/keycloak/`) reste basé sur **Keycloak**.

### Détail technique du jeton
Le jeton porte `iss = http://localhost:8081/realms/worldcup` (l'URL vue par le
navigateur). Le backend récupère les clés de signature en interne
(`http://oidc:8081/.../certs`) et valide cet `iss` — d'où les deux variables dans
`worldcup.yml` : `KEYCLOAK_ISSUER_URI` (public) et
`SPRING_SECURITY_OAUTH2_RESOURCESERVER_JWT_JWK_SET_URI` (interne).

## Construire et publier les images

```bash
./deploy.sh            # tag latest
./deploy.sh 1.2.0      # tag versionné (+ retag latest)
```
Le script build et `docker push` : `pwarnon/worldcup`, `pwarnon/worldcup-ui`,
`pwarnon/worldcup-oidc`. **Connectez-vous d'abord** : `docker login` (compte pwarnon).

## Lancer sur la machine cible

```bash
docker compose -f worldcup.yml up
```
- Frontend : http://localhost:4200
- API : http://localhost:8080/api
- OIDC : http://localhost:8081 (admin / admin)

## Limites de l'émulateur
- État en mémoire (un seul utilisateur, pas de persistance) — adapté à une démo.
- Un seul utilisateur/rôle. Pour gérer plusieurs comptes, éditez `oidc/server.js`.
