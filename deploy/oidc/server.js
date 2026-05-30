/*
 * Serveur OIDC minimal émulant Keycloak — pour le déploiement léger de World Cup 2026.
 *
 * Reproduit les endpoints et le format de jeton attendus par :
 *   - le frontend (keycloak-js)  : /realms/<realm>/protocol/openid-connect/{auth,token,userinfo,logout,certs}
 *   - le backend (resource server Spring) : JWT RS256 avec claim realm_access.roles=["ADMIN"]
 *
 * Mêmes utilisateurs / rôles que le realm Keycloak :
 *   - utilisateur admin / admin, rôle realm ADMIN
 *   - client public worldcup-app (Authorization Code + PKCE)
 *
 * Tout est en mémoire (un seul utilisateur, pas de persistance) : suffisant pour une démo.
 */
import express from 'express';
import cookieParser from 'cookie-parser';
import crypto from 'node:crypto';
import { generateKeyPair, exportJWK, SignJWT, jwtVerify } from 'jose';

const PORT = parseInt(process.env.PORT || '8081', 10);
const ISSUER = process.env.ISSUER || 'http://localhost:8081/realms/worldcup';
const WEB_ORIGIN = process.env.WEB_ORIGIN || 'http://localhost:4200';
const CLIENT_ID = process.env.CLIENT_ID || 'worldcup-app';
const ADMIN_USER = process.env.ADMIN_USER || 'admin';
const ADMIN_PASSWORD = process.env.ADMIN_PASSWORD || 'admin';
const ACCESS_TTL = 300;           // secondes
const REFRESH_TTL = 1800;

const REALM_PATH = new URL(ISSUER).pathname.replace(/\/$/, '');     // ex: /realms/worldcup
const OIDC = `${REALM_PATH}/protocol/openid-connect`;
const ALLOWED_ORIGINS = WEB_ORIGIN.split(',').map((o) => o.trim());

// --- clés de signature (générées au démarrage) ------------------------------
const { publicKey, privateKey } = await generateKeyPair('RS256');
const KID = crypto.randomUUID();
const publicJwk = { ...(await exportJWK(publicKey)), kid: KID, alg: 'RS256', use: 'sig' };

// --- état en mémoire --------------------------------------------------------
const sessions = new Map();   // sid -> { sub, username }
const codes = new Map();      // code -> { ...authRequest }
const refreshTokens = new Map(); // token -> { sub, username, client_id }

const ADMIN = {
  sub: 'b1a7c0de-0000-4000-8000-000000000001',
  username: ADMIN_USER,
  email: `${ADMIN_USER}@worldcup.local`,
  name: 'Administrateur',
  roles: ['ADMIN'],
};

const app = express();
app.use(express.urlencoded({ extended: false }));
app.use(express.json());
app.use(cookieParser());

// --- CORS (le frontend appelle /token, /userinfo, /certs en fetch) ----------
app.use((req, res, next) => {
  const origin = req.headers.origin;
  if (origin && ALLOWED_ORIGINS.includes(origin)) {
    res.set('Access-Control-Allow-Origin', origin);
    res.set('Access-Control-Allow-Credentials', 'true');
    res.set('Access-Control-Allow-Methods', 'GET, POST, OPTIONS');
    res.set('Access-Control-Allow-Headers', 'Content-Type, Authorization');
    res.set('Vary', 'Origin');
  }
  if (req.method === 'OPTIONS') return res.status(204).end();
  next();
});

// --- helpers ---------------------------------------------------------------
const b64url = (buf) => Buffer.from(buf).toString('base64url');

function verifyPkce(verifier, challenge, method) {
  if (!challenge) return true; // pas de PKCE demandé
  if (method === 'S256') {
    return crypto.createHash('sha256').update(verifier || '').digest('base64url') === challenge;
  }
  return verifier === challenge; // plain
}

function redirectAuthResponse(res, redirectUri, responseMode, params) {
  const qs = new URLSearchParams(params).toString();
  const sep = responseMode === 'query' ? '?' : '#';
  res.redirect(302, `${redirectUri}${sep}${qs}`);
}

function allowedRedirect(uri) {
  return uri && ALLOWED_ORIGINS.some((o) => uri.startsWith(o));
}

async function signJwt(claims, { aud, ttl }) {
  return new SignJWT(claims)
    .setProtectedHeader({ alg: 'RS256', kid: KID, typ: 'JWT' })
    .setIssuer(ISSUER)
    .setSubject(ADMIN.sub)
    .setAudience(aud)
    .setIssuedAt()
    .setExpirationTime(`${ttl}s`)
    .sign(privateKey);
}

async function issueTokens({ nonce, scope, client_id }) {
  const sessionState = crypto.randomUUID();
  const accessToken = await signJwt({
    typ: 'Bearer',
    azp: client_id,
    scope: scope || 'openid profile email',
    preferred_username: ADMIN.username,
    email: ADMIN.email,
    name: ADMIN.name,
    realm_access: { roles: ADMIN.roles },
    resource_access: { 'worldcup-api': { roles: ADMIN.roles } },
    session_state: sessionState,
  }, { aud: 'account', ttl: ACCESS_TTL });

  const idToken = await signJwt({
    typ: 'ID',
    azp: client_id,
    nonce: nonce || undefined,
    auth_time: Math.floor(Date.now() / 1000),
    preferred_username: ADMIN.username,
    email: ADMIN.email,
    email_verified: true,
    name: ADMIN.name,
    session_state: sessionState,
  }, { aud: client_id, ttl: ACCESS_TTL });

  const refreshToken = crypto.randomBytes(32).toString('base64url');
  refreshTokens.set(refreshToken, { sub: ADMIN.sub, username: ADMIN.username, client_id });

  return {
    access_token: accessToken,
    expires_in: ACCESS_TTL,
    refresh_expires_in: REFRESH_TTL,
    refresh_token: refreshToken,
    token_type: 'Bearer',
    id_token: idToken,
    'not-before-policy': 0,
    session_state: sessionState,
    scope: scope || 'openid profile email',
  };
}

// --- discovery & JWKS -------------------------------------------------------
app.get(`${REALM_PATH}/.well-known/openid-configuration`, (req, res) => {
  res.json({
    issuer: ISSUER,
    authorization_endpoint: `${ISSUER}/protocol/openid-connect/auth`,
    token_endpoint: `${ISSUER}/protocol/openid-connect/token`,
    userinfo_endpoint: `${ISSUER}/protocol/openid-connect/userinfo`,
    end_session_endpoint: `${ISSUER}/protocol/openid-connect/logout`,
    jwks_uri: `${ISSUER}/protocol/openid-connect/certs`,
    response_types_supported: ['code'],
    subject_types_supported: ['public'],
    id_token_signing_alg_values_supported: ['RS256'],
    grant_types_supported: ['authorization_code', 'refresh_token'],
    code_challenge_methods_supported: ['S256', 'plain'],
    scopes_supported: ['openid', 'profile', 'email'],
    token_endpoint_auth_methods_supported: ['none', 'client_secret_post'],
  });
});

app.get(`${OIDC}/certs`, (req, res) => res.json({ keys: [publicJwk] }));

// --- authorization endpoint -------------------------------------------------
function loginPage(params, error) {
  const hidden = Object.entries(params)
    .filter(([, v]) => v != null && v !== '')
    .map(([k, v]) => `<input type="hidden" name="${k}" value="${String(v).replace(/"/g, '&quot;')}">`)
    .join('\n');
  return `<!doctype html><html lang="fr"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Connexion — World Cup 2026</title>
<style>
  body{margin:0;font-family:system-ui,sans-serif;display:flex;min-height:100vh;align-items:center;justify-content:center;
       background:linear-gradient(120deg,#e6007e,#6e2bd9,#0098db);}
  .card{background:#fff;padding:2rem 2.25rem;border-radius:16px;box-shadow:0 12px 40px rgba(0,0,0,.25);width:320px;}
  h1{font-size:1.15rem;margin:0 0 .25rem;color:#14162b;}
  p{margin:0 0 1.25rem;color:#6b7185;font-size:.85rem;}
  label{display:block;font-size:.8rem;font-weight:600;color:#14162b;margin:.6rem 0 .25rem;}
  input[type=text],input[type=password]{width:100%;padding:.6rem;border:1px solid #e7e8f2;border-radius:8px;font-size:1rem;}
  button{margin-top:1.25rem;width:100%;padding:.7rem;border:none;border-radius:999px;background:#6e2bd9;color:#fff;
         font-weight:700;font-size:.95rem;cursor:pointer;}
  .err{color:#e11d48;font-size:.8rem;margin-top:.75rem;}
</style></head><body>
<form class="card" method="post" action="${OIDC}/auth">
  <h1>🏆 Coupe du Monde 2026</h1>
  <p>Connectez-vous pour administrer les résultats.</p>
  <label>Identifiant</label><input type="text" name="username" autofocus autocomplete="username">
  <label>Mot de passe</label><input type="password" name="password" autocomplete="current-password">
  ${error ? `<div class="err">${error}</div>` : ''}
  <button type="submit">Se connecter</button>
  ${hidden}
</form></body></html>`;
}

function handleAuthorize(req, res, params) {
  const { client_id, redirect_uri, response_mode = 'fragment', state, prompt } = params;
  if (client_id !== CLIENT_ID || !allowedRedirect(redirect_uri)) {
    return res.status(400).send('invalid client_id or redirect_uri');
  }
  const sid = req.cookies.OIDC_SID;
  const session = sid && sessions.get(sid);

  if (session) {
    const code = crypto.randomBytes(24).toString('base64url');
    codes.set(code, {
      sub: session.sub, username: session.username,
      redirect_uri,
      code_challenge: params.code_challenge,
      code_challenge_method: params.code_challenge_method,
      nonce: params.nonce, scope: params.scope, client_id,
      expiresAt: Date.now() + 60000,
    });
    return redirectAuthResponse(res, redirect_uri, response_mode, { code, state: state || '', session_state: sid });
  }
  if (prompt === 'none') {
    return redirectAuthResponse(res, redirect_uri, response_mode, { error: 'login_required', state: state || '' });
  }
  return res.status(200).send(loginPage(params));
}

app.get(`${OIDC}/auth`, (req, res) => handleAuthorize(req, res, req.query));

app.post(`${OIDC}/auth`, (req, res) => {
  const { username, password, ...params } = req.body;
  if (username === ADMIN_USER && password === ADMIN_PASSWORD) {
    const sid = crypto.randomUUID();
    sessions.set(sid, { sub: ADMIN.sub, username: ADMIN.username });
    res.cookie('OIDC_SID', sid, { httpOnly: true, sameSite: 'lax', path: '/' });
    return handleAuthorize({ cookies: { OIDC_SID: sid } }, res, params);
  }
  return res.status(200).send(loginPage(params, 'Identifiant ou mot de passe invalide.'));
});

// --- token endpoint ---------------------------------------------------------
app.post(`${OIDC}/token`, async (req, res) => {
  const { grant_type } = req.body;
  try {
    if (grant_type === 'authorization_code') {
      const { code, code_verifier, redirect_uri, client_id } = req.body;
      const entry = codes.get(code);
      codes.delete(code);
      if (!entry || entry.expiresAt < Date.now()) return res.status(400).json({ error: 'invalid_grant' });
      if (entry.redirect_uri !== redirect_uri) return res.status(400).json({ error: 'invalid_grant', error_description: 'redirect_uri mismatch' });
      if (!verifyPkce(code_verifier, entry.code_challenge, entry.code_challenge_method)) {
        return res.status(400).json({ error: 'invalid_grant', error_description: 'PKCE failed' });
      }
      return res.json(await issueTokens({ nonce: entry.nonce, scope: entry.scope, client_id: client_id || entry.client_id }));
    }
    if (grant_type === 'refresh_token') {
      const { refresh_token, client_id } = req.body;
      const entry = refreshTokens.get(refresh_token);
      refreshTokens.delete(refresh_token);
      if (!entry) return res.status(400).json({ error: 'invalid_grant' });
      return res.json(await issueTokens({ scope: 'openid profile email', client_id: client_id || entry.client_id }));
    }
    return res.status(400).json({ error: 'unsupported_grant_type' });
  } catch (e) {
    return res.status(500).json({ error: 'server_error', error_description: String(e) });
  }
});

// --- userinfo ---------------------------------------------------------------
app.get(`${OIDC}/userinfo`, async (req, res) => {
  const auth = req.headers.authorization || '';
  const token = auth.startsWith('Bearer ') ? auth.slice(7) : null;
  if (!token) return res.status(401).json({ error: 'invalid_token' });
  try {
    await jwtVerify(token, publicKey, { issuer: ISSUER });
    return res.json({
      sub: ADMIN.sub, preferred_username: ADMIN.username,
      email: ADMIN.email, email_verified: true, name: ADMIN.name,
    });
  } catch {
    return res.status(401).json({ error: 'invalid_token' });
  }
});

// --- logout -----------------------------------------------------------------
app.get(`${OIDC}/logout`, (req, res) => {
  const sid = req.cookies.OIDC_SID;
  if (sid) sessions.delete(sid);
  res.clearCookie('OIDC_SID', { path: '/' });
  const target = req.query.post_logout_redirect_uri;
  if (allowedRedirect(target)) return res.redirect(302, target);
  return res.status(200).send('Déconnecté.');
});

// --- stubs iframes attendus par keycloak-js --------------------------------
// Statut de session : répond toujours "unchanged" (pas de polling de session côté serveur).
app.get(`${OIDC}/login-status-iframe.html`, (req, res) => {
  res.type('html').send(`<!doctype html><html><body><script>
    window.addEventListener('message', function(e){ try{ e.source.postMessage('unchanged', e.origin); }catch(_){} }, false);
  </script></body></html>`);
});

// Vérification des cookies tiers (étapes 1 & 2).
app.get(`${OIDC}/3p-cookies/step1.html`, (req, res) => {
  res.type('html').send(`<!doctype html><html><body><script>
    document.cookie = "KEYCLOAK_3P_COOKIE=supported; path=/; SameSite=None";
    window.location = "step2.html";
  </script></body></html>`);
});
app.get(`${OIDC}/3p-cookies/step2.html`, (req, res) => {
  res.type('html').send(`<!doctype html><html><body><script>
    var ok = document.cookie.indexOf("KEYCLOAK_3P_COOKIE") !== -1;
    window.parent.postMessage(ok ? "supported" : "unsupported", "*");
  </script></body></html>`);
});

app.get('/health', (req, res) => res.json({ status: 'UP' }));

app.listen(PORT, () => {
  console.log(`worldcup-oidc en écoute sur :${PORT}`);
  console.log(`  issuer  : ${ISSUER}`);
  console.log(`  certs   : ${ISSUER}/protocol/openid-connect/certs`);
  console.log(`  client  : ${CLIENT_ID}  | utilisateur : ${ADMIN_USER}/${ADMIN_PASSWORD} (rôle ADMIN)`);
});
