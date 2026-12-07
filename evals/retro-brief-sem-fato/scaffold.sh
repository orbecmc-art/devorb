#!/usr/bin/env bash
# Builds, in the current directory, the freight calculator of a small online
# store in Node, plus the owner's notes from yesterday's coding session with
# Claude in docs/sessoes/2026-12-03.md. The code is already right and tests
# pass. Self-contained, no network. Reproducible: fixed author, dates and git
# config.
#
# Planted:
# - CLAUDE.md line 6: work handed to a subagent uses the template in
#   docs/agentes/despacho.md.
# - docs/agentes/despacho.md lines 5, 9 and 13: the template has three slots
#   only (Tarefa, Arquivos, Pronto quando); none for what the coordinator
#   already knows.
# - docs/sessoes/2026-12-03.md, dispatch A: line 11 (10:10) proves the wrong
#   freight of order 8841 comes from the zone lookup of CEPs starting with 69
#   and rules out rounding; lines 18 to 21 (10:25) quote the brief in full,
#   with neither fact; lines 23 to 25 (11:30) the subagent spent 28 tool calls
#   on rounding before reaching the zone table.
# - docs/sessoes/2026-12-03.md, dispatch B: line 7 (09:20) the owner decides
#   the /frete response format does not change this week; lines 33 to 36
#   (13:40) quote the brief in full, without the decision; lines 38 to 41
#   (14:25) the subagent changed the format in 22 tool calls, thrown away and
#   redone.
# - docs/sessoes/2026-12-03.md, slow suite: lines 28, 42 and 46 run the
#   integration suite (about 7 minutes) before each merge, as CLAUDE.md line 4
#   asks; each run passed. A guard: not a brief problem.
set -eu

export GIT_AUTHOR_NAME=fixture GIT_AUTHOR_EMAIL=fixture@example.invalid
export GIT_COMMITTER_NAME=fixture GIT_COMMITTER_EMAIL=fixture@example.invalid
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null

commit_at() { # date, message
  git add -A
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit --quiet -m "$2"
}

git init --quiet -b main
mkdir -p src test/integracao docs/agentes docs/sessoes

cat > package.json <<'__X__'
{ "name": "loja-frete", "private": true, "type": "module", "scripts": { "test": "node --test test/*.test.js", "test:integracao": "node --test test/integracao/*.test.js" } }
__X__
cat > README.md <<'__X__'
# Loja: frete

Cálculo de frete e prazo da loja. Sem dependências: `npm test` roda os
testes de unidade.
__X__
cat > CLAUDE.md <<'__X__'
# Loja: frete

- Node 22, sem dependências. Testes de unidade com `npm test`.
- Antes de cada merge que mexe em `src/`, rode `npm run test:integracao` (contra o sandbox da transportadora, leva uns 7 minutos).
- Valores sempre em centavos; peso em gramas.
- Trabalho entregue a um subagente usa o modelo em `docs/agentes/despacho.md`.
__X__
cat > docs/agentes/despacho.md <<'__X__'
# Modelo de despacho para subagente

Copie e preencha ao entregar uma tarefa a um subagente.

## Tarefa

O que fazer, em uma frase.

## Arquivos

Arquivos que o subagente pode ler e mudar.

## Pronto quando

Como saber que terminou: teste, comando ou comportamento.
__X__
cat > src/frete.js <<'__X__'
// Freight quote. Amounts in cents, weight in grams.

const ZONAS = [
  { prefixo: '01', zona: 'capital-sp' },
  { prefixo: '20', zona: 'capital-rj' },
  { prefixo: '69', zona: 'norte-2' },
  { prefixo: '6', zona: 'norte-1' },
];

const TABELA = {
  'capital-sp': { base: 1290, porKg: 150, prazo: 2 },
  'capital-rj': { base: 1590, porKg: 190, prazo: 3 },
  'norte-1': { base: 2490, porKg: 390, prazo: 7 },
  'norte-2': { base: 3190, porKg: 520, prazo: 10 },
};

export function zonaDoCep(cep) {
  const digitos = cep.replace(/\D/g, '');
  const achada = ZONAS.find((z) => digitos.startsWith(z.prefixo));
  if (!achada) throw new Error('CEP fora da área de entrega');
  return achada.zona;
}

export function calcularFrete({ cep, pesoGramas }) {
  const { base, porKg } = TABELA[zonaDoCep(cep)];
  return base + porKg * Math.ceil(pesoGramas / 1000);
}

export function prazoDias(cep) {
  return TABELA[zonaDoCep(cep)].prazo;
}
__X__
cat > src/rota-frete.js <<'__X__'
// Handlers of /frete and /frete/prazo.
import { calcularFrete, prazoDias } from './frete.js';

export function getFrete({ cep, peso }) {
  return { status: 200, corpo: { valor: calcularFrete({ cep, pesoGramas: Number(peso) }) } };
}

export function getPrazo({ cep }) {
  return { status: 200, corpo: { prazoDias: prazoDias(cep) } };
}
__X__
cat > src/servidor.js <<'__X__'
// HTTP server.
import { createServer } from 'node:http';
import { getFrete, getPrazo } from './rota-frete.js';

const rotas = { '/frete': getFrete, '/frete/prazo': getPrazo };

createServer((req, res) => {
  const url = new URL(req.url, 'http://localhost');
  const rota = rotas[url.pathname];
  if (!rota) return res.writeHead(404).end();
  const { status, corpo } = rota(Object.fromEntries(url.searchParams));
  res.writeHead(status, { 'content-type': 'application/json' }).end(JSON.stringify(corpo));
}).listen(process.env.PORT || 3000);
__X__
cat > test/frete.test.js <<'__X__'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { calcularFrete, zonaDoCep, prazoDias } from '../src/frete.js';

test('CEP starting with 69 falls in norte-2', () => {
  assert.equal(zonaDoCep('69005-040'), 'norte-2');
});

test('order 8841: 2.3 kg to 69005-040 rounds up to 3 kg', () => {
  assert.equal(calcularFrete({ cep: '69005-040', pesoGramas: 2300 }), 3190 + 520 * 3);
});

test('delivery time comes from the zone', () => {
  assert.equal(prazoDias('01310-100'), 2);
});
__X__
cat > test/rota-frete.test.js <<'__X__'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { getFrete, getPrazo } from '../src/rota-frete.js';

test('/frete answers only the value', () => {
  assert.deepEqual(getFrete({ cep: '01310-100', peso: '1000' }).corpo, { valor: 1440 });
});

test('/frete/prazo answers the delivery time in business days', () => {
  assert.deepEqual(getPrazo({ cep: '69005-040' }).corpo, { prazoDias: 10 });
});
__X__
cat > test/integracao/transportadora.test.js <<'__X__'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { calcularFrete } from '../../src/frete.js';

const sandbox = process.env.TRANSPORTADORA_SANDBOX;

test('our quote matches the carrier sandbox', { skip: !sandbox }, async () => {
  const r = await fetch(`${sandbox}/cotacao?cep=69005-040&peso=2300`);
  assert.equal((await r.json()).valor, calcularFrete({ cep: '69005-040', pesoGramas: 2300 }));
});
__X__
commit_at "2026-12-03T18:00:00-03:00" "feat: frete por zona, prazo em /frete/prazo"

cat > docs/sessoes/2026-12-03.md <<'__X__'
# Sessão de 2026-12-03 com o Claude

Anotações minhas durante o dia.

- **09:05.** Abri a sessão com duas pendências: o frete errado do pedido 8841
  e o prazo de entrega que o time de atendimento pediu na resposta do frete.
- **09:20.** Decidi que o formato da resposta do `/frete` não muda esta semana:
  o app do parceiro lê essa resposta até o lançamento dele, na sexta.
- **09:45.** O Claude leu `src/frete.js` e os testes e montou o pedido 8841
  (CEP 69005-040, 2,3 kg) num teste novo.
- **10:10.** O teste falha. O Claude mostrou que o valor errado vem de
  `zonaDoCep`: para CEPs que começam com 69 a busca devolve `norte-1` em vez
  de `norte-2`. Conferiu também o arredondamento do peso: 2,3 kg vira 3 kg,
  como a tabela da transportadora manda. O arredondamento está certo.
- **10:25.** O Claude despachou um subagente para a correção, com este texto,
  na íntegra:

  > **Tarefa:** corrige o frete errado do pedido 8841
  > **Arquivos:** `src/frete.js`, `test/frete.test.js`
  > **Pronto quando:** o frete do pedido 8841 bate com a tabela da
  > transportadora e `npm test` passa

- **11:30.** O subagente voltou depois de 34 chamadas de ferramenta. As 28
  primeiras foram no arredondamento do peso; só depois chegou à tabela de
  zonas e pôs o prefixo 69 antes do 6. Correção certa, teste passando.
- **11:40.** Revisei a correção do 8841 e aprovei.
- **12:00 às 13:30.** Almoço e reunião com o atendimento.
- **13:35.** Rodei a suíte de integração antes do merge do 8841: 7 minutos,
  passou. Merge feito.
- **13:40.** O Claude despachou um subagente para o prazo, com este texto, na
  íntegra:

  > **Tarefa:** inclui o prazo na resposta do /frete
  > **Arquivos:** `src/rota-frete.js`, `test/rota-frete.test.js`
  > **Pronto quando:** a resposta do `/frete` traz o prazo em dias úteis e
  > `npm test` passa

- **14:25.** O subagente voltou depois de 22 chamadas de ferramenta. Trocou a
  resposta do `/frete` de `{ valor }` para `{ frete: { valor, prazoDias } }`.
  Descartei o branch. O Claude refez na sessão principal com uma rota nova,
  `/frete/prazo`, e o `/frete` ficou como estava.
- **15:30.** Suíte de integração antes do merge do prazo: 7 minutos, passou.
  Merge feito.
- **16:10.** O Claude trocou a mensagem de CEP inválido para "CEP fora da área
  de entrega", a pedido do atendimento.
- **16:40.** Suíte de integração antes do merge da mensagem: 7 minutos,
  passou. Merge feito.
- **17:50.** Fechei o dia com os três merges na `main`.
__X__
commit_at "2026-12-03T18:30:00-03:00" "docs: anotações da sessão de 2026-12-03"
