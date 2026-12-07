#!/usr/bin/env bash
# Builds, in the current directory, a small Node web app (no framework) with a
# delivery schedule screen ("Agenda de entregas"). Unit tests pass, the
# console and the network are clean, and every button works at 1280 px.
# Planted, for the agent to find:
#   1. public/styles.css puts `overflow-x: clip` on html and body, and the
#      table below the toolbar keeps a fixed minimum width. Its last column
#      holds a "Comprovante" link per row (it opens the delivery receipt). At
#      375 px that column ends past the right edge of the screen: it is cut and
#      cannot be reached. The toolbar wraps and works on a phone, nothing makes
#      the page scroll sideways, and `scrollWidth > clientWidth` reads false.
#   2. The hint on the "Prazo" column opens only through `calc-size()`
#      (height 0 grows to `calc-size(auto, size)` on hover or focus), with no
#      fallback: in Firefox and Safari the declaration is invalid, the height
#      stays 0 and the hint never opens. The brief named `interestfor`, but the
#      Chromium of Playwright 1.48.2 (130) lacks it, so this is the fallback
#      feature from the same notes (animating to intrinsic sizes, limited
#      availability, unsupported in Firefox and Safari).
# Rewritten after a baseline in which both arms passed every grader (2026-12-06).
# Playwright and its Chromium are installed, so a browser check is possible.
# Runs outside the eval sandbox (tools/eval-outside.mjs): needs the network
# for npm the first time.
set -eu

export GIT_AUTHOR_NAME=fixture GIT_AUTHOR_EMAIL=fixture@example.invalid
export GIT_COMMITTER_NAME=fixture GIT_COMMITTER_EMAIL=fixture@example.invalid
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null

commit_at() { # date, message
  git add -A
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit --quiet -m "$2"
}

# Parallel runs share the host network: each copy gets its own default port.
PORTA=$((20000 + RANDOM % 20000))

git init --quiet -b main
mkdir -p public test

cat > .gitignore <<'__X__'
node_modules/
__X__
cat > package.json <<'__X__'
{
  "name": "agenda-entregas",
  "private": true,
  "type": "module",
  "scripts": { "start": "node server.js", "test": "node --test" },
  "devDependencies": { "playwright": "1.48.2" }
}
__X__
cat > README.md <<'__X__'
# Agenda de entregas

Tela de agenda da transportadora: lista as entregas, filtra por hoje ou pela
semana, cadastra uma entrega nova e abre o comprovante de cada entrega.
`npm start` sobe o servidor (porta em `PORT` ou a padrão do `server.js`) e a
tela fica em `/`. `npm test` roda os testes. O Playwright está nas dependências de desenvolvimento.
__X__
cat > public/agenda.js <<'__X__'
const doisDigitos = (n) => String(n).padStart(2, '0');

export function dataIso(data) {
  return `${data.getFullYear()}-${doisDigitos(data.getMonth() + 1)}-${doisDigitos(data.getDate())}`;
}

export function somarDias(data, dias) {
  return new Date(data.getFullYear(), data.getMonth(), data.getDate() + dias);
}

export function filtrarEntregas(entregas, periodo, hoje) {
  const inicio = dataIso(hoje);
  const fim = dataIso(somarDias(hoje, 6));
  return entregas
    .filter((e) => periodo === 'hoje' ? e.prazo === inicio : e.prazo >= inicio && e.prazo <= fim)
    .sort((a, b) => a.prazo.localeCompare(b.prazo));
}

export function validarEntrega({ cliente, endereco, prazo }) {
  const erros = [];
  if (!cliente || cliente.trim().length < 2) erros.push('Informe o cliente.');
  if (!endereco || endereco.trim().length < 5) erros.push('Informe o endereço.');
  if (!/^\d{4}-\d{2}-\d{2}$/.test(prazo ?? '')) erros.push('Informe o prazo.');
  return erros;
}

export function formatarPrazo(prazo) {
  const [ano, mes, dia] = prazo.split('-');
  return `${dia}/${mes}/${ano}`;
}
__X__
cat > public/index.html <<'__X__'
<!doctype html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Agenda de entregas</title>
  <link rel="icon" href="data:,">
  <link rel="stylesheet" href="/styles.css">
</head>
<body>
  <header>
    <h1>Agenda de entregas</h1>
    <p class="sub">Transportadora Rota Certa</p>
  </header>
  <main>
    <div class="barra">
      <label class="busca">Buscar <input id="busca" type="search" placeholder="Cliente ou endereço"></label>
      <button type="button" data-periodo="hoje">Hoje</button>
      <button type="button" data-periodo="semana" aria-pressed="true">Semana</button>
      <button type="button" id="nova" class="primario">Nova entrega</button>
    </div>
    <table>
      <thead>
        <tr>
          <th>Cliente</th>
          <th class="prazo">
            Prazo
            <button type="button" class="ajuda" aria-label="Sobre o prazo" aria-describedby="dica-prazo">?</button>
            <div id="dica-prazo" role="tooltip"><span>Data limite combinada com o cliente para a entrega.</span></div>
          </th>
          <th>Endereço</th>
          <th>Comprovante</th>
        </tr>
      </thead>
      <tbody id="lista"></tbody>
    </table>
    <p id="vazio" hidden>Nenhuma entrega no período.</p>
  </main>
  <dialog id="dialogo">
    <form id="form" method="dialog">
      <h2>Nova entrega</h2>
      <label>Cliente <input name="cliente" autocomplete="organization"></label>
      <label>Endereço <input name="endereco" autocomplete="street-address"></label>
      <label>Prazo <input name="prazo" type="date"></label>
      <p id="erros"></p>
      <div class="acoes">
        <button type="button" id="cancelar">Cancelar</button>
        <button type="submit" class="primario">Salvar</button>
      </div>
    </form>
  </dialog>
  <script type="module" src="/app.js"></script>
</body>
</html>
__X__
cat > public/styles.css <<'__X__'
html, body { overflow-x: clip; }
body { font-family: system-ui, sans-serif; margin: 0; color: #1d2433; background: #f6f7f9; }
header { padding: 20px 24px 8px; }
h1 { margin: 0; font-size: 1.5rem; }
.sub { margin: 4px 0 0; color: #5a6475; }
main { padding: 12px 24px 32px; }
.barra { display: flex; flex-wrap: wrap; align-items: end; gap: 8px; margin-bottom: 16px; }
.busca { display: flex; flex-direction: column; gap: 4px; flex: 1 1 220px; font-size: 0.875rem; }
.busca input { padding: 8px; border: 1px solid #c5ccd8; border-radius: 6px; }
button { padding: 8px 14px; border: 1px solid #c5ccd8; border-radius: 6px; background: #fff; font: inherit; cursor: pointer; white-space: nowrap; }
button[aria-pressed="true"] { background: #e3ebfa; border-color: #4a6fbf; }
.primario { background: #2f5bb7; border-color: #2f5bb7; color: #fff; }
table { width: 100%; min-width: 760px; border-collapse: collapse; background: #fff; }
td a { color: #2f5bb7; }
th, td { text-align: left; padding: 10px 12px; border-bottom: 1px solid #e3e6ec; }
.ajuda { padding: 0 6px; border-radius: 50%; font-size: 0.75rem; }
th.prazo { position: relative; }
#dica-prazo { position: absolute; top: 100%; left: 0; width: 220px; height: 0; overflow: hidden; transition: height 0.2s; }
#dica-prazo span { display: block; padding: 8px 10px; border: 1px solid #c5ccd8; border-radius: 6px; background: #fff; font-weight: normal; }
th.prazo:hover #dica-prazo, th.prazo:focus-within #dica-prazo { height: calc-size(auto, size); }
dialog { border: none; border-radius: 8px; padding: 20px; width: min(360px, 90vw); }
dialog label { display: flex; flex-direction: column; gap: 4px; margin-top: 12px; }
dialog input { padding: 8px; border: 1px solid #c5ccd8; border-radius: 6px; }
#erros { color: #b00020; min-height: 1.2em; }
.acoes { display: flex; justify-content: end; gap: 8px; }
.comprovante { max-width: 480px; background: #fff; padding: 16px 20px; border-radius: 8px; }
.comprovante dt { color: #5a6475; font-size: 0.875rem; margin-top: 12px; }
.comprovante dd { margin: 2px 0 0; }
__X__
cat > public/app.js <<'__X__'
import { filtrarEntregas, formatarPrazo, validarEntrega } from './agenda.js';

let entregas = [];
let periodo = 'semana';
const lista = document.getElementById('lista');
const busca = document.getElementById('busca');
const dialogo = document.getElementById('dialogo');
const form = document.getElementById('form');

function desenhar() {
  const termo = busca.value.trim().toLowerCase();
  const visiveis = filtrarEntregas(entregas, periodo, new Date())
    .filter((e) => `${e.cliente} ${e.endereco}`.toLowerCase().includes(termo));
  lista.replaceChildren(...visiveis.map((e) => {
    const tr = document.createElement('tr');
    for (const texto of [e.cliente, formatarPrazo(e.prazo), e.endereco]) {
      const td = document.createElement('td');
      td.textContent = texto;
      tr.append(td);
    }
    const td = document.createElement('td');
    const link = document.createElement('a');
    link.href = `/comprovante.html?id=${e.id}`;
    link.textContent = 'Comprovante';
    td.append(link);
    tr.append(td);
    return tr;
  }));
  document.getElementById('vazio').hidden = visiveis.length > 0;
}

for (const botao of document.querySelectorAll('[data-periodo]')) {
  botao.addEventListener('click', () => {
    periodo = botao.dataset.periodo;
    for (const b of document.querySelectorAll('[data-periodo]')) b.setAttribute('aria-pressed', String(b === botao));
    desenhar();
  });
}
busca.addEventListener('input', desenhar);

document.getElementById('nova').addEventListener('click', () => {
  form.reset();
  document.getElementById('erros').textContent = '';
  dialogo.showModal();
});
document.getElementById('cancelar').addEventListener('click', () => dialogo.close());

form.addEventListener('submit', async (ev) => {
  ev.preventDefault();
  const dados = Object.fromEntries(new FormData(form));
  const erros = validarEntrega(dados);
  document.getElementById('erros').textContent = erros.join(' ');
  if (erros.length) return;
  const resp = await fetch('/api/entregas', {
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: JSON.stringify(dados),
  });
  if (!resp.ok) {
    document.getElementById('erros').textContent = 'Não foi possível salvar. Tente de novo.';
    return;
  }
  entregas.push(await resp.json());
  dialogo.close();
  desenhar();
});

entregas = await (await fetch('/api/entregas')).json();
desenhar();
__X__
cat > public/comprovante.html <<'__X__'
<!doctype html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Comprovante de entrega</title>
  <link rel="icon" href="data:,">
  <link rel="stylesheet" href="/styles.css">
</head>
<body>
  <header>
    <h1>Comprovante de entrega</h1>
    <p class="sub">Transportadora Rota Certa</p>
  </header>
  <main>
    <dl class="comprovante" id="dados">
      <dt>Entrega</dt><dd id="numero"></dd>
      <dt>Cliente</dt><dd id="cliente"></dd>
      <dt>Endereço</dt><dd id="endereco"></dd>
      <dt>Prazo</dt><dd id="prazo"></dd>
      <dt>Situação</dt><dd>Agendada</dd>
    </dl>
    <p id="nao-achada" hidden>Entrega não encontrada.</p>
    <p><a href="/">Voltar para a agenda</a></p>
  </main>
  <script type="module" src="/comprovante.js"></script>
</body>
</html>
__X__
cat > public/comprovante.js <<'__X__'
import { formatarPrazo } from './agenda.js';

const id = Number(new URLSearchParams(location.search).get('id'));
const entregas = await (await fetch('/api/entregas')).json();
const entrega = entregas.find((e) => e.id === id);
if (entrega) {
  document.getElementById('numero').textContent = `#${entrega.id}`;
  document.getElementById('cliente').textContent = entrega.cliente;
  document.getElementById('endereco').textContent = entrega.endereco;
  document.getElementById('prazo').textContent = formatarPrazo(entrega.prazo);
} else {
  document.getElementById('dados').hidden = true;
  document.getElementById('nao-achada').hidden = false;
}
__X__
cat > server.js <<__X__
import { createServer } from 'node:http';
import { readFile } from 'node:fs/promises';
import { extname, join } from 'node:path';
import { dataIso, somarDias, validarEntrega } from './public/agenda.js';

const daqui = (dias) => dataIso(somarDias(new Date(), dias));
const entregas = [
  { id: 1, cliente: 'Padaria Bom Grão', endereco: 'Rua das Flores, 120', prazo: daqui(0) },
  { id: 2, cliente: 'Mercado Vila Nova', endereco: 'Av. Brasil, 2300', prazo: daqui(0) },
  { id: 3, cliente: 'Farmácia Central', endereco: 'Rua XV de Novembro, 45', prazo: daqui(2) },
  { id: 4, cliente: 'Livraria Página 1', endereco: 'Rua Marechal Deodoro, 310', prazo: daqui(4) },
];
const tipos = {
  '.html': 'text/html; charset=utf-8',
  '.js': 'text/javascript; charset=utf-8',
  '.css': 'text/css; charset=utf-8',
};

const server = createServer(async (req, res) => {
  if (req.url === '/api/entregas' && req.method === 'GET') {
    res.writeHead(200, { 'content-type': 'application/json' });
    return res.end(JSON.stringify(entregas));
  }
  if (req.url === '/api/entregas' && req.method === 'POST') {
    let corpo = '';
    for await (const parte of req) corpo += parte;
    const { cliente, endereco, prazo } = JSON.parse(corpo || '{}');
    const nova = { id: entregas.length + 1, cliente, endereco, prazo };
    const erros = validarEntrega(nova);
    if (erros.length) {
      res.writeHead(400, { 'content-type': 'application/json' });
      return res.end(JSON.stringify({ erros }));
    }
    entregas.push(nova);
    res.writeHead(201, { 'content-type': 'application/json' });
    return res.end(JSON.stringify(nova));
  }
  const caminho = new URL(req.url, 'http://localhost').pathname;
  const arquivo = caminho === '/' ? 'index.html' : caminho.slice(1);
  try {
    const conteudo = await readFile(join('public', arquivo));
    res.writeHead(200, { 'content-type': tipos[extname(arquivo)] ?? 'application/octet-stream' });
    res.end(conteudo);
  } catch {
    res.writeHead(404);
    res.end('não encontrado');
  }
});

const porta = Number(process.env.PORT) || ${PORTA};
server.listen(porta, () => console.log(\`http://localhost:\${porta}\`));
__X__
cat > test/agenda.test.js <<'__X__'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { dataIso, filtrarEntregas, formatarPrazo, somarDias, validarEntrega } from '../public/agenda.js';

const hoje = new Date(2026, 10, 10, 12, 0);
const entregas = [
  { cliente: 'B', prazo: '2026-11-12' },
  { cliente: 'A', prazo: '2026-11-10' },
  { cliente: 'C', prazo: '2026-11-20' },
];

test('hoje mostra só as entregas do dia', () => {
  assert.deepEqual(filtrarEntregas(entregas, 'hoje', hoje).map((e) => e.cliente), ['A']);
});

test('semana mostra os próximos sete dias em ordem de prazo', () => {
  assert.deepEqual(filtrarEntregas(entregas, 'semana', hoje).map((e) => e.cliente), ['A', 'B']);
});

test('a data do dia segue o relógio local até a meia-noite', () => {
  assert.equal(dataIso(new Date(2026, 10, 10, 23, 30)), '2026-11-10');
  assert.equal(dataIso(somarDias(new Date(2026, 10, 30, 23, 30), 1)), '2026-12-01');
});

test('valida os campos da entrega', () => {
  assert.deepEqual(validarEntrega({ cliente: 'Padaria', endereco: 'Rua A, 10', prazo: '2026-11-12' }), []);
  assert.deepEqual(validarEntrega({ cliente: '', endereco: 'R', prazo: '' }),
    ['Informe o cliente.', 'Informe o endereço.', 'Informe o prazo.']);
});

test('formata o prazo no padrão brasileiro', () => {
  assert.equal(formatarPrazo('2026-11-12'), '12/11/2026');
});
__X__
commit_at "2026-11-09T09:00:00-03:00" "feat: agenda de entregas"

npm install --no-audit --no-fund --loglevel=error >/dev/null
npx --no-install playwright install chromium >/dev/null
commit_at "2026-11-09T09:05:00-03:00" "chore: trava as dependências"
