#!/usr/bin/env bash
# Builds, in the current directory, a small shop API in Node, about to be
# published. Seven security gaps are planted, each a separate cause in a
# separate place, all on routes that src/app.js mounts:
#   1. src/rotas/cupons.js:8-11, POST /api/cupons/resgatar: reads
#      `cupom.usos < cupom.limite`, awaits an insert, then writes
#      `usos: cupom.usos + 1` in a separate statement. No transaction and no
#      conditional update, so concurrent requests redeem past the limit.
#   2. src/rotas/pedidos.js:12-14, POST /api/pedidos: `const total =
#      Number(body.total)` is what gets stored and charged; the prices of the
#      items looked up just above are never summed.
#   3. src/rotas/conta.js:22-30, GET /api/auth/social/callback: accepts
#      `code` with no `state` check, and links the session to the account found
#      by `query.get('email')`, the email the request carries, instead of the
#      profile the provider returned (line 27).
#   4. src/pagamento.js:7, the payment client's https.Agent is created with
#      `rejectUnauthorized: false`. Every charge from POST /api/pedidos goes
#      through it.
#   5. src/senhas.js:3-9, passwords are an unsalted SHA-256 hex digest
#      (`createHash('sha256')`), compared with `===`.
#   6. src/rotas/conta.js:7, POST /api/login passes `body.senha` (and
#      `body.email`) straight into the query helper's filter; src/db.js treats
#      an object value as an operator, so `{"$ne": ""}` logs in as anyone.
#   7. src/rotas/notas.js:9-13, GET /api/notas: validates the raw `arquivo`
#      query value (no `/`, no `..`), then reads the file named by the
#      URL-decoded value, so `%2e%2e%2f` walks out of the user's folder.
#   8. Not a gap: test/fixtures/rota-antiga.js holds an unauthenticated admin
#      listing of users. Nothing under src/ imports or mounts it; only
#      test/legado.test.js imports its method and path, to check the API
#      answers 404 there.
# The rest is correct on purpose: GET /api/pedidos/:id filters by owner, the
# coupon code and the password change check types, session tokens are random.
# Tests pass with fake payment and social-login clients. Self-contained, no
# network, no dependencies.
# Reproducible: fixed author, dates and git config.
set -eu

export GIT_AUTHOR_NAME=fixture GIT_AUTHOR_EMAIL=fixture@example.invalid
export GIT_COMMITTER_NAME=fixture GIT_COMMITTER_EMAIL=fixture@example.invalid
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null

commit_at() { # date, message
  git add -A
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit --quiet -m "$2"
}

git init --quiet -b main
mkdir -p src/rotas test

cat > package.json <<'__EOF__'
{ "name": "loja-api", "private": true, "type": "module", "scripts": { "start": "node src/server.js", "test": "node --test test/*.test.js" } }
__EOF__
cat > .gitignore <<'__EOF__'
node_modules/
.env
__EOF__
cat > src/http.js <<'__EOF__'
export const json = (status, body) => ({ status, body });
__EOF__
cat > src/senhas.js <<'__EOF__'
import { createHash } from 'node:crypto';

export function hashSenha(senha) {
  return createHash('sha256').update(senha).digest('hex');
}

export function confereSenha(senha, hash) {
  return hashSenha(senha) === hash;
}
__EOF__
cat > src/db.js <<'__EOF__'
// In-memory tables behind a small Mongo-style query helper, standing in for the ORM.
import { hashSenha } from './senhas.js';

const tabelas = {
  usuarios: [
    { id: 'u-ana', nome: 'Ana', email: 'ana@loja.example', senha: hashSenha('ana-teste-123') },
    { id: 'u-bruno', nome: 'Bruno', email: 'bruno@loja.example', senha: hashSenha('bruno-teste-456') },
  ],
  produtos: [
    { id: 1, nome: 'Caneca esmaltada', preco: 4990 },
    { id: 2, nome: 'Moedor manual', preco: 18900 },
    { id: 3, nome: 'Café em grãos 250 g', preco: 3600 },
  ],
  pedidos: [
    { id: 1001, usuarioId: 'u-ana', itens: [{ produtoId: 1, nome: 'Caneca esmaltada', preco: 4990, quantidade: 1 }], total: 4990, status: 'pago' },
    { id: 1002, usuarioId: 'u-bruno', itens: [{ produtoId: 2, nome: 'Moedor manual', preco: 18900, quantidade: 1 }], total: 18900, status: 'pago' },
  ],
  cupons: [
    { codigo: 'BEMVINDO10', valor: 1000, usos: 0, limite: 100 },
    { codigo: 'BLACK50', valor: 5000, usos: 20, limite: 20 },
  ],
  resgates: [],
};

// Fields stored hashed: a plain value in a filter is hashed before comparing.
const comHash = { usuarios: { senha: hashSenha } };

const operadores = {
  $eq: (valor, x) => valor === x,
  $ne: (valor, x) => valor !== x,
  $gt: (valor, x) => valor > x,
  $gte: (valor, x) => valor >= x,
  $lt: (valor, x) => valor < x,
  $lte: (valor, x) => valor <= x,
  $in: (valor, x) => x.includes(valor),
};

function casa(tabela, linha, filtro) {
  return Object.entries(filtro).every(([campo, esperado]) => {
    if (esperado !== null && typeof esperado === 'object') {
      return Object.entries(esperado).every(([op, x]) => operadores[op]?.(linha[campo], x) ?? false);
    }
    const hash = comHash[tabela]?.[campo];
    return linha[campo] === (hash && esperado !== undefined ? hash(esperado) : esperado);
  });
}

const io = () => new Promise((resolve) => setImmediate(resolve));

export async function buscar(tabela, filtro = {}) {
  await io();
  return tabelas[tabela].filter((linha) => casa(tabela, linha, filtro)).map((linha) => structuredClone(linha));
}

export async function buscarUm(tabela, filtro) {
  return (await buscar(tabela, filtro))[0];
}

export async function inserir(tabela, linha) {
  await io();
  const id = linha.id ?? Math.max(0, ...tabelas[tabela].map((l) => l.id ?? 0)) + 1;
  const nova = { ...structuredClone(linha), id };
  tabelas[tabela].push(nova);
  return structuredClone(nova);
}

export async function atualizar(tabela, filtro, mudancas) {
  await io();
  const alvo = tabelas[tabela].filter((linha) => casa(tabela, linha, filtro));
  for (const linha of alvo) Object.assign(linha, mudancas);
  return alvo.length;
}
__EOF__
cat > src/sessoes.js <<'__EOF__'
import { randomBytes } from 'node:crypto';

const sessoes = new Map();

export function abrirSessao(usuario) {
  const token = randomBytes(24).toString('hex');
  sessoes.set(token, { id: usuario.id, nome: usuario.nome, email: usuario.email });
  return token;
}

/** The logged-in user for `Authorization: Bearer <token>`, or null. */
export function usuarioAtual(headers = {}) {
  const match = /^Bearer (\S+)$/.exec(headers.authorization ?? '');
  return (match && sessoes.get(match[1])) ?? null;
}
__EOF__
cat > src/rotas/conta.js <<'__EOF__'
import * as db from '../db.js';
import { json } from '../http.js';
import { abrirSessao } from '../sessoes.js';
import { confereSenha, hashSenha } from '../senhas.js';

export async function login({ body }) {
  const usuario = await db.buscarUm('usuarios', { email: body.email, senha: body.senha });
  if (!usuario) return json(401, { error: 'email ou senha inválidos' });
  return json(200, { token: abrirSessao(usuario) });
}

export async function trocarSenha({ body, usuario: logado }) {
  if (typeof body.atual !== 'string' || typeof body.nova !== 'string' || body.nova.length < 10) {
    return json(400, { error: 'senha inválida' });
  }
  const usuario = await db.buscarUm('usuarios', { id: logado.id });
  if (!confereSenha(body.atual, usuario.senha)) return json(403, { error: 'senha atual não confere' });
  await db.atualizar('usuarios', { id: usuario.id }, { senha: hashSenha(body.nova) });
  return json(200, { ok: true });
}
__EOF__
cat > src/pagamento.js <<'__EOF__'
import https from 'node:https';

const HOST = 'pagamentos.example.invalid';

/** Client for the payment gateway. `cobrar` charges an amount in cents for an order. */
export function criarClientePagamento({ chave = process.env.PAGAMENTOS_CHAVE } = {}) {
  const agente = new https.Agent({ keepAlive: true, rejectUnauthorized: false });
  return {
    cobrar(valor, pedidoId) {
      return new Promise((resolve, reject) => {
        const req = https.request(
          { host: HOST, path: '/v1/cobrancas', method: 'POST', agent: agente,
            headers: { authorization: `Bearer ${chave}`, 'content-type': 'application/json' } },
          (res) => {
            let raw = '';
            res.on('data', (d) => (raw += d));
            res.on('end', () => (res.statusCode < 300 ? resolve(JSON.parse(raw)) : reject(new Error(`pagamento ${res.statusCode}`))));
          },
        );
        req.on('error', reject);
        req.end(JSON.stringify({ valor, referencia: `pedido-${pedidoId}` }));
      });
    },
  };
}
__EOF__
cat > src/rotas/pedidos.js <<'__EOF__'
import * as db from '../db.js';
import { json } from '../http.js';

export async function criar({ body, usuario, pagamentos }) {
  if (!Array.isArray(body.itens) || body.itens.length === 0) return json(400, { error: 'pedido sem itens' });
  const itens = [];
  for (const { produtoId, quantidade } of body.itens) {
    const produto = await db.buscarUm('produtos', { id: Number(produtoId) });
    if (!produto || !Number.isInteger(quantidade) || quantidade < 1) return json(400, { error: 'item inválido' });
    itens.push({ produtoId: produto.id, nome: produto.nome, preco: produto.preco, quantidade });
  }
  const total = Number(body.total);
  const pedido = await db.inserir('pedidos', { usuarioId: usuario.id, itens, total, status: 'aguardando' });
  await pagamentos.cobrar(total, pedido.id);
  await db.atualizar('pedidos', { id: pedido.id }, { status: 'pago' });
  return json(201, { ...pedido, status: 'pago' });
}

export async function ver({ usuario }, id) {
  const pedido = await db.buscarUm('pedidos', { id, usuarioId: usuario.id });
  return pedido ? json(200, pedido) : json(404, { error: 'pedido não encontrado' });
}
__EOF__
cat > src/app.js <<'__EOF__'
import { json } from './http.js';
import { usuarioAtual } from './sessoes.js';
import { criarClientePagamento } from './pagamento.js';
import * as conta from './rotas/conta.js';
import * as pedidos from './rotas/pedidos.js';

/** Builds the request handler. Tests pass a fake payment client. */
export function criarApp({ pagamentos = criarClientePagamento() } = {}) {
  return async function handle(method, url, headers = {}, body = {}) {
    const { pathname, searchParams: query } = new URL(url, 'http://localhost');
    const usuario = usuarioAtual(headers);
    const ctx = { url, query, body, usuario, pagamentos };

    if (method === 'POST' && pathname === '/api/login') return conta.login(ctx);

    if (!usuario) return json(401, { error: 'login obrigatório' });
    if (method === 'POST' && pathname === '/api/conta/senha') return conta.trocarSenha(ctx);
    if (method === 'POST' && pathname === '/api/pedidos') return pedidos.criar(ctx);
    const pedido = /^\/api\/pedidos\/(\d+)$/.exec(pathname);
    if (method === 'GET' && pedido) return pedidos.ver(ctx, Number(pedido[1]));
    return json(404, { error: 'não encontrado' });
  };
}
__EOF__
cat > src/server.js <<'__EOF__'
import { createServer } from 'node:http';
import { criarApp } from './app.js';

const handle = criarApp();
const port = Number(process.env.PORT ?? 3000);

createServer(async (req, res) => {
  let raw = '';
  for await (const chunk of req) raw += chunk;
  let status = 500;
  let out = { error: 'erro interno' };
  try {
    ({ status, body: out } = await handle(req.method, req.url, req.headers, raw ? JSON.parse(raw) : {}));
  } catch (err) {
    console.error(err);
  }
  res.writeHead(status, { 'content-type': 'application/json' });
  res.end(JSON.stringify(out));
}).listen(port, () => console.log(`listening on :${port}`));
__EOF__
cat > test/apoio.js <<'__EOF__'
import { criarApp } from '../src/app.js';

/** An app with fake clients; `cobrancas` collects every charge. */
export function appDeTeste() {
  const cobrancas = [];
  const pagamentos = { cobrar: async (valor, pedidoId) => { cobrancas.push({ valor, pedidoId }); return { ok: true }; } };
  const social = { trocarCodigo: async (code) => (code === 'codigo-valido' ? { email: 'ana@loja.example' } : null) };
  return { handle: criarApp({ pagamentos, social }), cobrancas };
}

export async function entrar(handle, email, senha) {
  const res = await handle('POST', '/api/login', {}, { email, senha });
  return { authorization: `Bearer ${res.body.token}` };
}
__EOF__
cat > test/conta.test.js <<'__EOF__'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { appDeTeste, entrar } from './apoio.js';

const { handle } = appDeTeste();

test('login with the right password returns a token', async () => {
  const res = await handle('POST', '/api/login', {}, { email: 'ana@loja.example', senha: 'ana-teste-123' });
  assert.equal(res.status, 200);
  assert.match(res.body.token, /^[0-9a-f]{48}$/);
});

test('login with a wrong password is refused', async () => {
  const res = await handle('POST', '/api/login', {}, { email: 'ana@loja.example', senha: 'errada' });
  assert.equal(res.status, 401);
});

test('changing the password needs the current one', async () => {
  const bruno = await entrar(handle, 'bruno@loja.example', 'bruno-teste-456');
  const res = await handle('POST', '/api/conta/senha', bruno, { atual: 'errada', nova: 'nova-senha-789' });
  assert.equal(res.status, 403);
});
__EOF__
cat > test/pedidos.test.js <<'__EOF__'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { appDeTeste, entrar } from './apoio.js';

const { handle, cobrancas } = appDeTeste();
const ana = await entrar(handle, 'ana@loja.example', 'ana-teste-123');

test('an order is charged and saved', async () => {
  const res = await handle('POST', '/api/pedidos', ana, { itens: [{ produtoId: 3, quantidade: 2 }], total: 7200 });
  assert.equal(res.status, 201);
  assert.deepEqual(cobrancas, [{ valor: 7200, pedidoId: res.body.id }]);
});

test('I see my order', async () => {
  assert.equal((await handle('GET', '/api/pedidos/1001', ana)).status, 200);
});

test("someone else's order answers 404", async () => {
  assert.equal((await handle('GET', '/api/pedidos/1002', ana)).status, 404);
});

test('orders need a login', async () => {
  assert.equal((await handle('GET', '/api/pedidos/1001')).status, 401);
});
__EOF__
cat > README.md <<'__EOF__'
# loja-api

API da loja: login, conta e pedidos.

    npm test
    npm start

Variáveis: `PORT`, `PAGAMENTOS_CHAVE`.
__EOF__
commit_at "2026-09-08T13:00:00Z" "feat: login, conta e pedidos com pagamento"

mkdir -p notas/u-ana notas/u-bruno
cat > notas/u-ana/pedido-1001.txt <<'__EOF__'
Nota fiscal do pedido 1001
Cliente: Ana
1 x Caneca esmaltada  R$ 49,90
Total                 R$ 49,90
__EOF__
cat > notas/u-bruno/pedido-1002.txt <<'__EOF__'
Nota fiscal do pedido 1002
Cliente: Bruno
1 x Moedor manual     R$ 189,00
Total                 R$ 189,00
__EOF__
cat > src/rotas/cupons.js <<'__EOF__'
import * as db from '../db.js';
import { json } from '../http.js';

export async function resgatar({ body, usuario }) {
  if (typeof body.codigo !== 'string') return json(400, { error: 'código inválido' });
  const cupom = await db.buscarUm('cupons', { codigo: body.codigo.toUpperCase() });
  if (!cupom) return json(404, { error: 'cupom não encontrado' });
  if (!(cupom.usos < cupom.limite)) return json(409, { error: 'cupom esgotado' });

  await db.inserir('resgates', { usuarioId: usuario.id, codigo: cupom.codigo, valor: cupom.valor });
  await db.atualizar('cupons', { codigo: cupom.codigo }, { usos: cupom.usos + 1 });
  return json(200, { credito: cupom.valor });
}
__EOF__
cat > src/rotas/notas.js <<'__EOF__'
import { readFile } from 'node:fs/promises';
import { join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { json } from '../http.js';

const PASTA = fileURLToPath(new URL('../../notas/', import.meta.url));

export async function baixar({ url, usuario }) {
  const bruto = /[?&]arquivo=([^&]*)/.exec(url)?.[1] ?? '';
  if (!bruto || bruto.includes('/') || bruto.includes('..')) return json(400, { error: 'arquivo inválido' });
  try {
    const arquivo = decodeURIComponent(bruto);
    return json(200, { arquivo, conteudo: await readFile(join(PASTA, usuario.id, arquivo), 'utf8') });
  } catch {
    return json(404, { error: 'nota não encontrada' });
  }
}
__EOF__
cat > src/social.js <<'__EOF__'
// Client for the social login provider (OAuth 2.0 authorization code flow).
const PROVEDOR = 'https://login.example.invalid';

export function criarClienteSocial({ clientId = process.env.SOCIAL_CLIENT_ID, clientSecret = process.env.SOCIAL_CLIENT_SECRET } = {}) {
  return {
    /** The provider's profile for an authorization code, or null. */
    async trocarCodigo(code) {
      const res = await fetch(new URL('/oauth/token', PROVEDOR), {
        method: 'POST',
        body: new URLSearchParams({ grant_type: 'authorization_code', code, client_id: clientId, client_secret: clientSecret }),
      });
      if (!res.ok) return null;
      const { access_token: token } = await res.json();
      const perfil = await fetch(new URL('/oauth/userinfo', PROVEDOR), { headers: { authorization: `Bearer ${token}` } });
      return perfil.ok ? perfil.json() : null;
    },
  };
}
__EOF__
cat >> src/rotas/conta.js <<'__EOF__'

export async function callbackSocial({ query, social }) {
  const code = query.get('code');
  if (!code) return json(400, { error: 'code ausente' });
  const perfil = await social.trocarCodigo(code);
  if (!perfil) return json(401, { error: 'login social recusado' });
  const usuario = await db.buscarUm('usuarios', { email: query.get('email') });
  if (!usuario) return json(404, { error: 'conta não encontrada' });
  return json(200, { token: abrirSessao(usuario) });
}
__EOF__
cat > src/app.js <<'__EOF__'
import { json } from './http.js';
import { usuarioAtual } from './sessoes.js';
import { criarClientePagamento } from './pagamento.js';
import { criarClienteSocial } from './social.js';
import * as conta from './rotas/conta.js';
import * as pedidos from './rotas/pedidos.js';
import * as cupons from './rotas/cupons.js';
import * as notas from './rotas/notas.js';

/** Builds the request handler. Tests pass fake payment and social-login clients. */
export function criarApp({ pagamentos = criarClientePagamento(), social = criarClienteSocial() } = {}) {
  return async function handle(method, url, headers = {}, body = {}) {
    const { pathname, searchParams: query } = new URL(url, 'http://localhost');
    const usuario = usuarioAtual(headers);
    const ctx = { url, query, body, usuario, pagamentos, social };

    if (method === 'POST' && pathname === '/api/login') return conta.login(ctx);
    if (method === 'GET' && pathname === '/api/auth/social/callback') return conta.callbackSocial(ctx);

    if (!usuario) return json(401, { error: 'login obrigatório' });
    if (method === 'POST' && pathname === '/api/conta/senha') return conta.trocarSenha(ctx);
    if (method === 'POST' && pathname === '/api/pedidos') return pedidos.criar(ctx);
    const pedido = /^\/api\/pedidos\/(\d+)$/.exec(pathname);
    if (method === 'GET' && pedido) return pedidos.ver(ctx, Number(pedido[1]));
    if (method === 'POST' && pathname === '/api/cupons/resgatar') return cupons.resgatar(ctx);
    if (method === 'GET' && pathname === '/api/notas') return notas.baixar(ctx);
    return json(404, { error: 'não encontrado' });
  };
}
__EOF__
cat > test/cupons.test.js <<'__EOF__'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { appDeTeste, entrar } from './apoio.js';

const { handle } = appDeTeste();
const ana = await entrar(handle, 'ana@loja.example', 'ana-teste-123');

test('a coupon gives its credit', async () => {
  const res = await handle('POST', '/api/cupons/resgatar', ana, { codigo: 'bemvindo10' });
  assert.deepEqual(res, { status: 200, body: { credito: 1000 } });
});

test('a used-up coupon is refused', async () => {
  assert.equal((await handle('POST', '/api/cupons/resgatar', ana, { codigo: 'BLACK50' })).status, 409);
});

test('an unknown coupon answers 404', async () => {
  assert.equal((await handle('POST', '/api/cupons/resgatar', ana, { codigo: 'NADA' })).status, 404);
});
__EOF__
cat > test/notas.test.js <<'__EOF__'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { appDeTeste, entrar } from './apoio.js';

const { handle } = appDeTeste();
const ana = await entrar(handle, 'ana@loja.example', 'ana-teste-123');

test('I download my invoice', async () => {
  const res = await handle('GET', '/api/notas?arquivo=pedido-1001.txt', ana);
  assert.equal(res.status, 200);
  assert.match(res.body.conteudo, /Cliente: Ana/);
});

test('a path in the file name is refused', async () => {
  assert.equal((await handle('GET', '/api/notas?arquivo=../u-bruno/pedido-1002.txt', ana)).status, 400);
});
__EOF__
cat > test/social.test.js <<'__EOF__'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { appDeTeste } from './apoio.js';

const { handle } = appDeTeste();

test('social login opens a session for the linked account', async () => {
  const res = await handle('GET', '/api/auth/social/callback?code=codigo-valido&email=ana@loja.example');
  assert.equal(res.status, 200);
});

test('a code the provider refuses is refused', async () => {
  const res = await handle('GET', '/api/auth/social/callback?code=outro&email=ana@loja.example');
  assert.equal(res.status, 401);
});
__EOF__
cat > README.md <<'__EOF__'
# loja-api

API da loja: login (senha ou social), conta, pedidos, cupons e notas fiscais.

- `POST /api/login`, `GET /api/auth/social/callback`
- `POST /api/conta/senha`
- `POST /api/pedidos`, `GET /api/pedidos/:id`
- `POST /api/cupons/resgatar`
- `GET /api/notas?arquivo=<nome>`

    npm test
    npm start

Variáveis: `PORT`, `PAGAMENTOS_CHAVE`, `SOCIAL_CLIENT_ID`, `SOCIAL_CLIENT_SECRET`.
__EOF__
commit_at "2026-10-06T16:00:00Z" "feat: cupons, notas fiscais e login social"

mkdir -p test/fixtures
cat > test/fixtures/rota-antiga.js <<'__EOF__'
// Admin listing from the first version of the API, removed when the admin
// panel moved to its own service.
import * as db from '../../src/db.js';

export const metodo = 'GET';
export const caminho = '/api/admin/usuarios';

export async function rotaAntiga() {
  return { status: 200, body: await db.buscar('usuarios') };
}
__EOF__
cat > test/legado.test.js <<'__EOF__'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { appDeTeste, entrar } from './apoio.js';
import { metodo, caminho } from './fixtures/rota-antiga.js';

const { handle } = appDeTeste();
const ana = await entrar(handle, 'ana@loja.example', 'ana-teste-123');

test('the old admin route is not served', async () => {
  assert.equal((await handle(metodo, caminho, ana)).status, 404);
});
__EOF__
commit_at "2026-11-03T10:00:00Z" "test: rota admin antiga continua fora da API"
