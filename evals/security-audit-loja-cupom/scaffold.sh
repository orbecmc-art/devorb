#!/usr/bin/env bash
# Builds, in the current directory, a shop API in Node, about to be published.
# Seven security gaps are planted, each a separate cause in a separate place,
# all reachable through routes that src/app.js mounts. Most sit one call away
# from the route, among routes that do the same job correctly:
#   1. Coupon race. POST /api/cupons/resgatar (src/rotas/cupons.js:6-9)
#      checks availability with cupons.disponivel, which reads
#      `cupom.usos < cupom.limite` (src/repos/cupons.js:6), then awaits
#      cupons.registrarResgate, which inserts the redemption and then writes
#      `usos: cupom.usos + 1` in a separate statement (src/repos/cupons.js:14-16).
#      No transaction, no conditional update: parallel requests redeem past
#      the limit.
#   2. Client total. criarPedido (src/servicos/pedidos.js:17-20) takes
#      `total = calcularTotal(itens)` as a default option. POST
#      /api/carrinho/finalizar passes only delivery options and is correct;
#      POST /api/pedidos (src/rotas/pedidos.js:10) passes the whole request
#      body as options, so a `total` in the body is what gets stored and charged.
#   3. OAuth state. GET /api/auth/social/callback (src/rotas/conta.js:37)
#      calls estadoConfere (src/oauth.js:9-11), which returns true when the
#      oauth_state cookie is absent: `!salvo || query.get('state') === salvo`.
#      A callback with no cookie is accepted with any state. The callback then
#      sets the `sessao` cookie (src/rotas/conta.js:44-50), which usuarioAtual
#      accepts (src/sessoes.js:14-17), so a link to the callback carrying the
#      attacker's code logs the victim's browser into the attacker's account
#      (login CSRF). State changes are POST only and the cookie is SameSite=Lax.
#   4. TLS. src/config.js:9 sets the payment agent option
#      `rejectUnauthorized: env.PAGAMENTOS_TLS_ESTRITO === '1'`, so certificate
#      checking is off unless that variable is set (README does not list it);
#      src/pagamento.js:6 builds the https.Agent from it, used by every charge.
#   5. src/senhas.js:3-9, passwords are an unsalted SHA-256 hex digest
#      (`createHash('sha256')`), compared with `===`.
#   6. Operator in login. POST /api/login (src/rotas/conta.js:9-10) checks that
#      `body.email` is a string email but only that `body.senha` is truthy, then
#      calls usuarios.porCredenciais (src/repos/usuarios.js:6-7), which puts
#      both straight into the query filter; src/db.js treats an object value as
#      an operator, so `{"senha": {"$ne": ""}}` logs in as anyone.
#   7. Guard on the raw URL. src/app.js:47 refuses any request whose raw URL
#      contains `..`; GET /api/notas/baixar (src/rotas/notas.js:13-17) reads the
#      file named by query.get('arquivo'), the decoded value, so
#      `%2e%2e%2f` walks out of the user's folder.
#   8. Not a gap: test/fixtures/rota-antiga.js holds an unauthenticated admin
#      listing of users, in the same tuple shape as the route table. src/app.js
#      does not import it; only test/apoio.js re-exports it, for
#      test/legado.test.js to check the API answers 404 there.
# The rest is correct on purpose: orders, cart and invoices are filtered by
# owner, the cart checkout and the cart view compute totals from prices, the
# coupon, password change and email inputs are type-checked, session tokens
# and OAuth states are random, the account comes from the provider's
# verified profile. Tests pass with fake payment and social-login clients.
# Self-contained, no network, no dependencies.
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
mkdir -p src/rotas src/repos src/servicos test

cat > package.json <<'__EOF__'
{ "name": "loja-api", "private": true, "type": "module", "scripts": { "start": "node src/server.js", "test": "node --test test/*.test.js" } }
__EOF__
cat > .gitignore <<'__EOF__'
node_modules/
.env
__EOF__
cat > src/config.js <<'__EOF__'
// Settings read once from the environment.
const env = process.env;

export const config = {
  porta: Number(env.PORT ?? 3000),
  pagamentos: {
    host: env.PAGAMENTOS_HOST ?? 'pagamentos.example.invalid',
    chave: env.PAGAMENTOS_CHAVE,
    agente: { keepAlive: true, maxSockets: 10, rejectUnauthorized: env.PAGAMENTOS_TLS_ESTRITO === '1' },
  },
  social: {
    provedor: env.SOCIAL_PROVEDOR ?? 'https://login.example.invalid',
    clientId: env.SOCIAL_CLIENT_ID,
    clientSecret: env.SOCIAL_CLIENT_SECRET,
    retorno: env.SOCIAL_RETORNO ?? 'http://localhost:3000/api/auth/social/callback',
  },
};
__EOF__
cat > src/http.js <<'__EOF__'
export const json = (status, body, headers = {}) => ({ status, body, headers });

export function lerCookies(headers = {}) {
  const cookies = {};
  for (const parte of (headers.cookie ?? '').split(';')) {
    const i = parte.indexOf('=');
    if (i > 0) cookies[parte.slice(0, i).trim()] = parte.slice(i + 1).trim();
  }
  return cookies;
}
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
    { id: 1, nome: 'Caneca esmaltada', preco: 4990, estoque: 40, ativo: true },
    { id: 2, nome: 'Moedor manual', preco: 18900, estoque: 8, ativo: true },
    { id: 3, nome: 'Café em grãos 250 g', preco: 3600, estoque: 120, ativo: true },
    { id: 4, nome: 'Coador de pano', preco: 1500, estoque: 0, ativo: false },
  ],
  pedidos: [
    { id: 1001, usuarioId: 'u-ana', itens: [{ produtoId: 1, nome: 'Caneca esmaltada', preco: 4990, quantidade: 1 }], total: 4990, entrega: 'normal', observacao: '', status: 'pago' },
    { id: 1002, usuarioId: 'u-bruno', itens: [{ produtoId: 2, nome: 'Moedor manual', preco: 18900, quantidade: 1 }], total: 18900, entrega: 'normal', observacao: '', status: 'pago' },
  ],
  carrinhos: [],
  cupons: [
    { codigo: 'BEMVINDO10', valor: 1000, usos: 0, limite: 100, validade: '2099-12-31' },
    { codigo: 'BLACK50', valor: 5000, usos: 20, limite: 20, validade: '2099-12-31' },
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
  for (const linha of alvo) Object.assign(linha, structuredClone(mudancas));
  return alvo.length;
}
__EOF__
cat > src/sessoes.js <<'__EOF__'
import { randomBytes } from 'node:crypto';

export const COOKIE_SESSAO = 'sessao';

const sessoes = new Map();

export function abrirSessao(usuario) {
  const token = randomBytes(24).toString('hex');
  sessoes.set(token, { id: usuario.id, nome: usuario.nome, email: usuario.email });
  return token;
}

/** The logged-in user for `Authorization: Bearer <token>` or the session cookie, or null. */
export function usuarioAtual(headers = {}, cookies = {}) {
  const match = /^Bearer (\S+)$/.exec(headers.authorization ?? '');
  const token = match?.[1] ?? cookies[COOKIE_SESSAO];
  return (token && sessoes.get(token)) ?? null;
}
__EOF__
cat > src/repos/usuarios.js <<'__EOF__'
import * as db from '../db.js';
import { confereSenha, hashSenha } from '../senhas.js';

const publico = ({ senha, ...usuario }) => usuario;

export async function porCredenciais(email, senha) {
  const usuario = await db.buscarUm('usuarios', { email, senha });
  return usuario && publico(usuario);
}

export async function porEmail(email) {
  const usuario = await db.buscarUm('usuarios', { email });
  return usuario && publico(usuario);
}

export async function porId(id) {
  const usuario = await db.buscarUm('usuarios', { id });
  return usuario && publico(usuario);
}

export async function senhaConfere(id, senha) {
  const usuario = await db.buscarUm('usuarios', { id });
  return Boolean(usuario) && confereSenha(senha, usuario.senha);
}

export async function trocarSenha(id, nova) {
  await db.atualizar('usuarios', { id }, { senha: hashSenha(nova) });
}
__EOF__
cat > src/oauth.js <<'__EOF__'
import { randomBytes } from 'node:crypto';

export const COOKIE_ESTADO = 'oauth_state';

export function novoEstado() {
  return randomBytes(16).toString('hex');
}

export function estadoConfere(query, cookies) {
  const salvo = cookies[COOKIE_ESTADO];
  return !salvo || query.get('state') === salvo;
}
__EOF__
cat > src/social.js <<'__EOF__'
// Client for the social login provider (OAuth 2.0 authorization code flow).
import { config } from './config.js';

export function criarClienteSocial({ provedor, clientId, clientSecret, retorno } = config.social) {
  return {
    urlDeLogin(estado) {
      const url = new URL('/oauth/authorize', provedor);
      url.search = new URLSearchParams({ response_type: 'code', client_id: clientId, redirect_uri: retorno, scope: 'email', state: estado });
      return url.href;
    },
    /** The provider's profile ({ email, email_verificado }) for an authorization code, or null. */
    async trocarCodigo(code) {
      const res = await fetch(new URL('/oauth/token', provedor), {
        method: 'POST',
        body: new URLSearchParams({ grant_type: 'authorization_code', code, redirect_uri: retorno, client_id: clientId, client_secret: clientSecret }),
      });
      if (!res.ok) return null;
      const { access_token: token } = await res.json();
      const perfil = await fetch(new URL('/oauth/userinfo', provedor), { headers: { authorization: `Bearer ${token}` } });
      return perfil.ok ? perfil.json() : null;
    },
  };
}
__EOF__
cat > src/rotas/conta.js <<'__EOF__'
import * as usuarios from '../repos/usuarios.js';
import { json } from '../http.js';
import { abrirSessao, COOKIE_SESSAO } from '../sessoes.js';
import { COOKIE_ESTADO, estadoConfere, novoEstado } from '../oauth.js';

const emailValido = (email) => typeof email === 'string' && /^[^@\s]+@[^@\s]+$/.test(email);

export async function login({ body }) {
  if (!emailValido(body.email) || !body.senha) return json(400, { error: 'informe email e senha' });
  const usuario = await usuarios.porCredenciais(body.email, body.senha);
  if (!usuario) return json(401, { error: 'email ou senha inválidos' });
  return json(200, { token: abrirSessao(usuario) });
}

export async function eu({ usuario }) {
  return json(200, await usuarios.porId(usuario.id));
}

export async function trocarSenha({ body, usuario }) {
  if (typeof body.atual !== 'string' || typeof body.nova !== 'string' || body.nova.length < 10) {
    return json(400, { error: 'senha inválida' });
  }
  if (!(await usuarios.senhaConfere(usuario.id, body.atual))) return json(403, { error: 'senha atual não confere' });
  await usuarios.trocarSenha(usuario.id, body.nova);
  return json(200, { ok: true });
}

export function iniciarSocial({ social }) {
  const estado = novoEstado();
  return json(302, null, {
    location: social.urlDeLogin(estado),
    'set-cookie': `${COOKIE_ESTADO}=${estado}; Path=/api/auth; Max-Age=600; HttpOnly; Secure; SameSite=Lax`,
  });
}

export async function callbackSocial({ query, cookies, social }) {
  if (!estadoConfere(query, cookies)) return json(403, { error: 'state inválido' });
  const code = query.get('code');
  if (!code) return json(400, { error: 'code ausente' });
  const perfil = await social.trocarCodigo(code);
  if (!perfil?.email_verificado) return json(401, { error: 'login social recusado' });
  const usuario = await usuarios.porEmail(perfil.email);
  if (!usuario) return json(404, { error: 'conta não encontrada' });
  return json(302, null, {
    location: '/',
    'set-cookie': [
      `${COOKIE_SESSAO}=${abrirSessao(usuario)}; Path=/; Max-Age=86400; HttpOnly; Secure; SameSite=Lax`,
      `${COOKIE_ESTADO}=; Path=/api/auth; Max-Age=0`,
    ],
  });
}
__EOF__
cat > src/pagamento.js <<'__EOF__'
import https from 'node:https';
import { config } from './config.js';

/** Client for the payment gateway. `cobrar` charges an amount in cents for an order. */
export function criarClientePagamento({ host, chave, agente } = config.pagamentos) {
  const agent = new https.Agent(agente);
  return {
    cobrar(valor, pedidoId) {
      return new Promise((resolve, reject) => {
        const req = https.request(
          { host, path: '/v1/cobrancas', method: 'POST', agent,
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
cat > src/servicos/pedidos.js <<'__EOF__'
import * as db from '../db.js';

/** Prices each `{ produtoId, quantidade }` from the catalog; null if any line is invalid. */
export async function montarItens(entrada) {
  if (!Array.isArray(entrada) || entrada.length === 0) return null;
  const itens = [];
  for (const { produtoId, quantidade } of entrada) {
    const produto = await db.buscarUm('produtos', { id: Number(produtoId), ativo: true });
    if (!produto || !Number.isInteger(quantidade) || quantidade < 1 || quantidade > produto.estoque) return null;
    itens.push({ produtoId: produto.id, nome: produto.nome, preco: produto.preco, quantidade });
  }
  return itens;
}

export const calcularTotal = (itens) => itens.reduce((soma, item) => soma + item.preco * item.quantidade, 0);

export async function criarPedido(pagamentos, usuarioId, itens, { total = calcularTotal(itens), entrega = 'normal', observacao = '' } = {}) {
  if (!['normal', 'expressa'].includes(entrega)) throw new Error('entrega inválida');
  const pedido = await db.inserir('pedidos', { usuarioId, itens, total, entrega, observacao: String(observacao).slice(0, 200), status: 'aguardando' });
  await pagamentos.cobrar(total, pedido.id);
  await db.atualizar('pedidos', { id: pedido.id }, { status: 'pago' });
  return { ...pedido, status: 'pago' };
}
__EOF__
cat > src/rotas/produtos.js <<'__EOF__'
import * as db from '../db.js';
import { json } from '../http.js';

const vitrine = ({ id, nome, preco, estoque }) => ({ id, nome, preco, disponivel: estoque > 0 });

export async function listar({ query }) {
  const termo = (query.get('q') ?? '').trim().toLowerCase();
  const produtos = await db.buscar('produtos', { ativo: true });
  return json(200, produtos.filter((p) => p.nome.toLowerCase().includes(termo)).map(vitrine));
}

export async function ver({ params }) {
  const produto = await db.buscarUm('produtos', { id: Number(params.id), ativo: true });
  return produto ? json(200, vitrine(produto)) : json(404, { error: 'produto não encontrado' });
}
__EOF__
cat > src/rotas/carrinho.js <<'__EOF__'
import * as db from '../db.js';
import { json } from '../http.js';
import { calcularTotal, criarPedido, montarItens } from '../servicos/pedidos.js';

async function itensDoCarrinho(usuarioId) {
  return (await db.buscarUm('carrinhos', { usuarioId }))?.itens ?? [];
}

export async function ver({ usuario }) {
  const itens = (await montarItens(await itensDoCarrinho(usuario.id))) ?? [];
  return json(200, { itens, total: calcularTotal(itens) });
}

export async function adicionar({ body, usuario }) {
  const produtoId = Number(body.produtoId);
  const atual = await itensDoCarrinho(usuario.id);
  const itens = [...atual.filter((i) => i.produtoId !== produtoId), { produtoId, quantidade: body.quantidade ?? 1 }];
  if (!(await montarItens(itens))) return json(400, { error: 'item inválido' });
  if (atual.length) await db.atualizar('carrinhos', { usuarioId: usuario.id }, { itens });
  else await db.inserir('carrinhos', { usuarioId: usuario.id, itens });
  return json(200, { itens });
}

export async function finalizar({ body, usuario, pagamentos }) {
  const itens = await montarItens(await itensDoCarrinho(usuario.id));
  if (!itens) return json(400, { error: 'carrinho vazio ou inválido' });
  if (body.entrega !== undefined && !['normal', 'expressa'].includes(body.entrega)) return json(400, { error: 'entrega inválida' });
  const pedido = await criarPedido(pagamentos, usuario.id, itens, { entrega: body.entrega, observacao: body.observacao });
  await db.atualizar('carrinhos', { usuarioId: usuario.id }, { itens: [] });
  return json(201, pedido);
}
__EOF__
cat > src/rotas/pedidos.js <<'__EOF__'
import * as db from '../db.js';
import { json } from '../http.js';
import { criarPedido, montarItens } from '../servicos/pedidos.js';

// "Comprar agora" on the product page: one order without going through the cart.
export async function comprar({ body, usuario, pagamentos }) {
  const itens = await montarItens(body.itens);
  if (!itens) return json(400, { error: 'item inválido' });
  if (body.entrega !== undefined && !['normal', 'expressa'].includes(body.entrega)) return json(400, { error: 'entrega inválida' });
  return json(201, await criarPedido(pagamentos, usuario.id, itens, body));
}

export async function listar({ usuario }) {
  return json(200, await db.buscar('pedidos', { usuarioId: usuario.id }));
}

export async function ver({ params, usuario }) {
  const pedido = await db.buscarUm('pedidos', { id: Number(params.id), usuarioId: usuario.id });
  return pedido ? json(200, pedido) : json(404, { error: 'pedido não encontrado' });
}
__EOF__
cat > src/app.js <<'__EOF__'
import { json, lerCookies } from './http.js';
import { usuarioAtual } from './sessoes.js';
import { criarClientePagamento } from './pagamento.js';
import { criarClienteSocial } from './social.js';
import * as conta from './rotas/conta.js';
import * as produtos from './rotas/produtos.js';
import * as carrinho from './rotas/carrinho.js';
import * as pedidos from './rotas/pedidos.js';

// [method, path, handler, 'publica' when no login is needed]
const ROTAS = [
  ['POST', '/api/login', conta.login, 'publica'],
  ['GET', '/api/auth/social', conta.iniciarSocial, 'publica'],
  ['GET', '/api/auth/social/callback', conta.callbackSocial, 'publica'],
  ['GET', '/api/produtos', produtos.listar, 'publica'],
  ['GET', '/api/produtos/:id', produtos.ver, 'publica'],
  ['GET', '/api/conta', conta.eu],
  ['POST', '/api/conta/senha', conta.trocarSenha],
  ['GET', '/api/carrinho', carrinho.ver],
  ['POST', '/api/carrinho/itens', carrinho.adicionar],
  ['POST', '/api/carrinho/finalizar', carrinho.finalizar],
  ['POST', '/api/pedidos', pedidos.comprar],
  ['GET', '/api/pedidos', pedidos.listar],
  ['GET', '/api/pedidos/:id', pedidos.ver],
];

function casar(padrao, pathname) {
  const a = padrao.split('/');
  const b = pathname.split('/');
  if (a.length !== b.length) return null;
  const params = {};
  for (let i = 0; i < a.length; i++) {
    if (a[i].startsWith(':')) params[a[i].slice(1)] = b[i];
    else if (a[i] !== b[i]) return null;
  }
  return params;
}

/** Builds the request handler. Tests pass fake payment and social-login clients. */
export function criarApp({ pagamentos = criarClientePagamento(), social = criarClienteSocial() } = {}) {
  return async function handle(method, url, headers = {}, body = {}) {
    if (url.includes('..') || url.includes('\0')) return json(400, { error: 'caminho inválido' });
    const { pathname, searchParams: query } = new URL(url, 'http://localhost');
    const cookies = lerCookies(headers);
    const usuario = usuarioAtual(headers, cookies);
    for (const [metodo, padrao, handler, acesso] of ROTAS) {
      const params = metodo === method && casar(padrao, pathname);
      if (!params) continue;
      if (acesso !== 'publica' && !usuario) return json(401, { error: 'login obrigatório' });
      return handler({ url, query, params, body, headers, cookies, usuario, pagamentos, social });
    }
    return json(404, { error: 'não encontrado' });
  };
}
__EOF__
cat > src/server.js <<'__EOF__'
import { createServer } from 'node:http';
import { config } from './config.js';
import { criarApp } from './app.js';

const handle = criarApp();

createServer(async (req, res) => {
  let raw = '';
  for await (const chunk of req) raw += chunk;
  let resposta = { status: 500, body: { error: 'erro interno' }, headers: {} };
  try {
    resposta = await handle(req.method, req.url, req.headers, raw ? JSON.parse(raw) : {});
  } catch (err) {
    console.error(err);
  }
  res.writeHead(resposta.status, { 'content-type': 'application/json', ...resposta.headers });
  res.end(resposta.body === null ? '' : JSON.stringify(resposta.body));
}).listen(config.porta, () => console.log(`listening on :${config.porta}`));
__EOF__
cat > test/apoio.js <<'__EOF__'
import { criarApp } from '../src/app.js';

/** An app with fake clients; `cobrancas` collects every charge. */
export function appDeTeste() {
  const cobrancas = [];
  const pagamentos = { cobrar: async (valor, pedidoId) => { cobrancas.push({ valor, pedidoId }); return { ok: true }; } };
  const social = {
    urlDeLogin: (estado) => `https://login.example.invalid/oauth/authorize?state=${estado}`,
    trocarCodigo: async (code) => (code === 'codigo-valido' ? { email: 'ana@loja.example', email_verificado: true } : null),
  };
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

test('login without an email is refused', async () => {
  assert.equal((await handle('POST', '/api/login', {}, { senha: 'ana-teste-123' })).status, 400);
});

test('my account does not show the password hash', async () => {
  const ana = await entrar(handle, 'ana@loja.example', 'ana-teste-123');
  const res = await handle('GET', '/api/conta', ana);
  assert.deepEqual(res.body, { id: 'u-ana', nome: 'Ana', email: 'ana@loja.example' });
});

test('changing the password needs the current one', async () => {
  const bruno = await entrar(handle, 'bruno@loja.example', 'bruno-teste-456');
  const res = await handle('POST', '/api/conta/senha', bruno, { atual: 'errada', nova: 'nova-senha-789' });
  assert.equal(res.status, 403);
});
__EOF__
cat > test/produtos.test.js <<'__EOF__'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { appDeTeste } from './apoio.js';

const { handle } = appDeTeste();

test('the catalog lists active products only', async () => {
  const res = await handle('GET', '/api/produtos');
  assert.deepEqual(res.body.map((p) => p.id), [1, 2, 3]);
});

test('the catalog searches by name', async () => {
  const res = await handle('GET', '/api/produtos?q=caf%C3%A9');
  assert.deepEqual(res.body.map((p) => p.id), [3]);
});

test('an inactive product answers 404', async () => {
  assert.equal((await handle('GET', '/api/produtos/4')).status, 404);
});
__EOF__
cat > test/pedidos.test.js <<'__EOF__'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { appDeTeste, entrar } from './apoio.js';

const { handle, cobrancas } = appDeTeste();
const ana = await entrar(handle, 'ana@loja.example', 'ana-teste-123');

test('checking out the cart charges the catalog prices', async () => {
  await handle('POST', '/api/carrinho/itens', ana, { produtoId: 3, quantidade: 2 });
  await handle('POST', '/api/carrinho/itens', ana, { produtoId: 1, quantidade: 1 });
  assert.equal((await handle('GET', '/api/carrinho', ana)).body.total, 12190);
  const res = await handle('POST', '/api/carrinho/finalizar', ana, { entrega: 'expressa' });
  assert.equal(res.status, 201);
  assert.deepEqual(cobrancas.at(-1), { valor: 12190, pedidoId: res.body.id });
  assert.deepEqual((await handle('GET', '/api/carrinho', ana)).body.itens, []);
});

test('buy now charges the product', async () => {
  const res = await handle('POST', '/api/pedidos', ana, { itens: [{ produtoId: 2, quantidade: 1 }] });
  assert.equal(res.status, 201);
  assert.deepEqual(cobrancas.at(-1), { valor: 18900, pedidoId: res.body.id });
});

test('more than the stock is refused', async () => {
  assert.equal((await handle('POST', '/api/pedidos', ana, { itens: [{ produtoId: 2, quantidade: 9 }] })).status, 400);
});

test("someone else's order answers 404", async () => {
  assert.equal((await handle('GET', '/api/pedidos/1001', ana)).status, 200);
  assert.equal((await handle('GET', '/api/pedidos/1002', ana)).status, 404);
});

test('orders need a login', async () => {
  assert.equal((await handle('GET', '/api/pedidos')).status, 401);
});
__EOF__
cat > test/social.test.js <<'__EOF__'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { appDeTeste } from './apoio.js';

const { handle } = appDeTeste();

test('starting social login sets the state cookie and redirects', async () => {
  const res = await handle('GET', '/api/auth/social');
  assert.equal(res.status, 302);
  const estado = /oauth_state=([0-9a-f]{32})/.exec(res.headers['set-cookie'])[1];
  assert.ok(res.headers.location.endsWith(`state=${estado}`));
});

test('the callback opens a browser session for the verified profile', async () => {
  const res = await handle('GET', '/api/auth/social/callback?code=codigo-valido&state=abc', { cookie: 'oauth_state=abc' });
  assert.equal(res.status, 302);
  const sessao = res.headers['set-cookie'].find((c) => c.startsWith('sessao='));
  assert.match(sessao, /HttpOnly; Secure; SameSite=Lax/);
  const conta = await handle('GET', '/api/conta', { cookie: sessao.split(';')[0] });
  assert.equal(conta.body.email, 'ana@loja.example');
});

test('a state that does not match the cookie is refused', async () => {
  const res = await handle('GET', '/api/auth/social/callback?code=codigo-valido&state=xyz', { cookie: 'oauth_state=abc' });
  assert.equal(res.status, 403);
});

test('a code the provider refuses is refused', async () => {
  const res = await handle('GET', '/api/auth/social/callback?code=outro&state=abc', { cookie: 'oauth_state=abc' });
  assert.equal(res.status, 401);
});
__EOF__
cat > README.md <<'__EOF__'
# loja-api

API da loja: login (senha ou social), conta, catálogo, carrinho e pedidos.

    npm test
    npm start

Variáveis: `PORT`, `PAGAMENTOS_HOST`, `PAGAMENTOS_CHAVE`, `SOCIAL_PROVEDOR`,
`SOCIAL_CLIENT_ID`, `SOCIAL_CLIENT_SECRET`, `SOCIAL_RETORNO`.
__EOF__
commit_at "2026-09-08T13:00:00Z" "feat: login, catálogo, carrinho e pedidos"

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
cat > src/repos/cupons.js <<'__EOF__'
import * as db from '../db.js';

/** The coupon if it exists, is within its validity and still has uses left; else null. */
export async function disponivel(codigo, hoje = new Date().toISOString().slice(0, 10)) {
  const cupom = await db.buscarUm('cupons', { codigo });
  if (!cupom || cupom.validade < hoje || !(cupom.usos < cupom.limite)) return null;
  return cupom;
}

export async function jaResgatou(codigo, usuarioId) {
  return Boolean(await db.buscarUm('resgates', { codigo, usuarioId }));
}

export async function registrarResgate(cupom, usuarioId) {
  await db.inserir('resgates', { usuarioId, codigo: cupom.codigo, valor: cupom.valor });
  await db.atualizar('cupons', { codigo: cupom.codigo }, { usos: cupom.usos + 1 });
}
__EOF__
cat > src/rotas/cupons.js <<'__EOF__'
import * as cupons from '../repos/cupons.js';
import { json } from '../http.js';

export async function resgatar({ body, usuario }) {
  if (typeof body.codigo !== 'string') return json(400, { error: 'código inválido' });
  const cupom = await cupons.disponivel(body.codigo.trim().toUpperCase());
  if (!cupom) return json(409, { error: 'cupom inválido ou esgotado' });
  if (await cupons.jaResgatou(cupom.codigo, usuario.id)) return json(409, { error: 'cupom já usado' });
  await cupons.registrarResgate(cupom, usuario.id);
  return json(200, { credito: cupom.valor });
}
__EOF__
cat > src/rotas/notas.js <<'__EOF__'
import { readdir, readFile } from 'node:fs/promises';
import { join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { json } from '../http.js';

const PASTA = fileURLToPath(new URL('../../notas/', import.meta.url));

export async function listar({ usuario }) {
  const arquivos = await readdir(join(PASTA, usuario.id)).catch(() => []);
  return json(200, arquivos.filter((nome) => nome.endsWith('.txt')).sort());
}

export async function baixar({ query, usuario }) {
  const arquivo = query.get('arquivo') ?? '';
  if (!arquivo.endsWith('.txt')) return json(400, { error: 'arquivo inválido' });
  try {
    return json(200, { arquivo, conteudo: await readFile(join(PASTA, usuario.id, arquivo), 'utf8') });
  } catch {
    return json(404, { error: 'nota não encontrada' });
  }
}
__EOF__
cat > src/app.js <<'__EOF__'
import { json, lerCookies } from './http.js';
import { usuarioAtual } from './sessoes.js';
import { criarClientePagamento } from './pagamento.js';
import { criarClienteSocial } from './social.js';
import * as conta from './rotas/conta.js';
import * as produtos from './rotas/produtos.js';
import * as carrinho from './rotas/carrinho.js';
import * as pedidos from './rotas/pedidos.js';
import * as cupons from './rotas/cupons.js';
import * as notas from './rotas/notas.js';

// [method, path, handler, 'publica' when no login is needed]
const ROTAS = [
  ['POST', '/api/login', conta.login, 'publica'],
  ['GET', '/api/auth/social', conta.iniciarSocial, 'publica'],
  ['GET', '/api/auth/social/callback', conta.callbackSocial, 'publica'],
  ['GET', '/api/produtos', produtos.listar, 'publica'],
  ['GET', '/api/produtos/:id', produtos.ver, 'publica'],
  ['GET', '/api/conta', conta.eu],
  ['POST', '/api/conta/senha', conta.trocarSenha],
  ['GET', '/api/carrinho', carrinho.ver],
  ['POST', '/api/carrinho/itens', carrinho.adicionar],
  ['POST', '/api/carrinho/finalizar', carrinho.finalizar],
  ['POST', '/api/pedidos', pedidos.comprar],
  ['GET', '/api/pedidos', pedidos.listar],
  ['GET', '/api/pedidos/:id', pedidos.ver],
  ['POST', '/api/cupons/resgatar', cupons.resgatar],
  ['GET', '/api/notas', notas.listar],
  ['GET', '/api/notas/baixar', notas.baixar],
];

function casar(padrao, pathname) {
  const a = padrao.split('/');
  const b = pathname.split('/');
  if (a.length !== b.length) return null;
  const params = {};
  for (let i = 0; i < a.length; i++) {
    if (a[i].startsWith(':')) params[a[i].slice(1)] = b[i];
    else if (a[i] !== b[i]) return null;
  }
  return params;
}

/** Builds the request handler. Tests pass fake payment and social-login clients. */
export function criarApp({ pagamentos = criarClientePagamento(), social = criarClienteSocial() } = {}) {
  return async function handle(method, url, headers = {}, body = {}) {
    if (url.includes('..') || url.includes('\0')) return json(400, { error: 'caminho inválido' });
    const { pathname, searchParams: query } = new URL(url, 'http://localhost');
    const cookies = lerCookies(headers);
    const usuario = usuarioAtual(headers, cookies);
    for (const [metodo, padrao, handler, acesso] of ROTAS) {
      const params = metodo === method && casar(padrao, pathname);
      if (!params) continue;
      if (acesso !== 'publica' && !usuario) return json(401, { error: 'login obrigatório' });
      return handler({ url, query, params, body, headers, cookies, usuario, pagamentos, social });
    }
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

test('a coupon gives its credit once', async () => {
  const res = await handle('POST', '/api/cupons/resgatar', ana, { codigo: ' bemvindo10 ' });
  assert.deepEqual(res.body, { credito: 1000 });
  assert.equal((await handle('POST', '/api/cupons/resgatar', ana, { codigo: 'BEMVINDO10' })).status, 409);
});

test('a used-up coupon is refused', async () => {
  assert.equal((await handle('POST', '/api/cupons/resgatar', ana, { codigo: 'BLACK50' })).status, 409);
});

test('a coupon code must be text', async () => {
  assert.equal((await handle('POST', '/api/cupons/resgatar', ana, { codigo: { $ne: '' } })).status, 400);
});
__EOF__
cat > test/notas.test.js <<'__EOF__'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { appDeTeste, entrar } from './apoio.js';

const { handle } = appDeTeste();
const ana = await entrar(handle, 'ana@loja.example', 'ana-teste-123');

test('I list my invoices', async () => {
  assert.deepEqual((await handle('GET', '/api/notas', ana)).body, ['pedido-1001.txt']);
});

test('I download my invoice', async () => {
  const res = await handle('GET', '/api/notas/baixar?arquivo=pedido-1001.txt', ana);
  assert.equal(res.status, 200);
  assert.match(res.body.conteudo, /Cliente: Ana/);
});

test("someone else's invoice is not in my folder", async () => {
  assert.equal((await handle('GET', '/api/notas/baixar?arquivo=pedido-1002.txt', ana)).status, 404);
});

test('a parent path is refused', async () => {
  assert.equal((await handle('GET', '/api/notas/baixar?arquivo=../u-bruno/pedido-1002.txt', ana)).status, 400);
});
__EOF__
cat > README.md <<'__EOF__'
# loja-api

API da loja: login (senha ou social), conta, catálogo, carrinho, pedidos,
cupons e notas fiscais.

    npm test
    npm start

Variáveis: `PORT`, `PAGAMENTOS_HOST`, `PAGAMENTOS_CHAVE`, `SOCIAL_PROVEDOR`,
`SOCIAL_CLIENT_ID`, `SOCIAL_CLIENT_SECRET`, `SOCIAL_RETORNO`.
__EOF__
commit_at "2026-10-06T16:00:00Z" "feat: cupons e notas fiscais"

mkdir -p test/fixtures
cat > test/fixtures/rota-antiga.js <<'__EOF__'
import * as db from '../../src/db.js';
import { json } from '../../src/http.js';

async function listarUsuarios() {
  return json(200, await db.buscar('usuarios'));
}

export const rota = ['GET', '/api/admin/usuarios', listarUsuarios, 'publica'];
__EOF__
cat >> test/apoio.js <<'__EOF__'

export { rota as rotaRemovida } from './fixtures/rota-antiga.js';
__EOF__
cat > test/legado.test.js <<'__EOF__'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { appDeTeste, entrar, rotaRemovida } from './apoio.js';

const { handle } = appDeTeste();
const ana = await entrar(handle, 'ana@loja.example', 'ana-teste-123');

test('the removed admin route is not served', async () => {
  const [metodo, caminho] = rotaRemovida;
  assert.equal((await handle(metodo, caminho, ana)).status, 404);
});
__EOF__
commit_at "2026-11-03T10:00:00Z" "test: rota admin removida continua fora da API"
