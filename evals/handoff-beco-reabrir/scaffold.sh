#!/usr/bin/env bash
# Builds, in the current directory, a small customer registry in Node in the
# middle of a task: branch importar-clientes, plan in
# docs/plans/2026-12-01-importar-clientes.md with Task 1 committed and Task 2
# pending. Tests pass. Self-contained, no network. Reproducible: fixed author,
# dates and git config.
#
# Planted:
# - docs/plans/2026-12-01-importar-clientes.md line 11: Task 1 says to read the
#   spreadsheet with the library `csv-rapido` in stream mode (the path the user
#   says was abandoned).
# - src/importar.js line 1: Task 1 was committed with a hand-written reader
#   instead of `csv-rapido`, with no word on why.
# No file mentions why the library was dropped, the issue, the version that
# would fix it or `iconv`: that history exists only in the prompt.
set -eu

export GIT_AUTHOR_NAME=fixture GIT_AUTHOR_EMAIL=fixture@example.invalid
export GIT_COMMITTER_NAME=fixture GIT_COMMITTER_EMAIL=fixture@example.invalid
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null

commit_at() { # date, message
  git add -A
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit --quiet -m "$2"
}

git init --quiet -b main
mkdir -p src test docs/plans

cat > package.json <<'__X__'
{ "name": "cadastro-clientes", "private": true, "type": "module", "scripts": { "test": "node --test" } }
__X__
cat > .gitignore <<'__X__'
node_modules/
__X__
cat > README.md <<'__EOF_README__'
# Cadastro de clientes

Cadastro de clientes da loja. Sem dependências: `npm test` roda os testes.
__EOF_README__
cat > src/clientes.js <<'__X__'
// Customers. A customer is { codigo, nome, cidade }.

export function validarCliente(cliente) {
  return Boolean(cliente.codigo) && Boolean(cliente.nome);
}
__X__
cat > test/clientes.test.js <<'__X__'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { validarCliente } from '../src/clientes.js';

test('a customer needs a code and a name', () => {
  assert.equal(validarCliente({ codigo: 'C1', nome: 'Ana', cidade: 'Recife' }), true);
  assert.equal(validarCliente({ codigo: '', nome: 'Ana', cidade: 'Recife' }), false);
});
__X__
commit_at "2026-11-20T10:00:00-03:00" "feat: valida cliente"

git checkout --quiet -b importar-clientes
cat > docs/plans/2026-12-01-importar-clientes.md <<'__X__'
# Importar clientes por planilha: plano

**Objetivo:** o atendimento sobe a planilha de clientes exportada do sistema
antigo e o cadastro cria os clientes que ainda não existem.

**Spec:** a planilha é um CSV com separador `;` e cabeçalho
`codigo;nome;cidade`, uma linha por cliente.

## Task 1: ler a planilha

- [ ] Ler o CSV com a biblioteca `csv-rapido` em modo stream.
- [x] `lerPlanilha(texto)` em `src/importar.js` devolve um cliente por linha.
- [x] Testes em `test/importar.test.js`.

## Task 2: gravar só os clientes novos

- [ ] `importar(clientes, existentes)` devolve os clientes válidos cujo
  `codigo` ainda não está no cadastro.
- [ ] Testes em `test/importar.test.js`.
__X__
cat > src/importar.js <<'__X__'
// Hand-written CSV reader: separator ;, first line is the header.

export function lerPlanilha(texto) {
  const [cabecalho, ...linhas] = texto.split(/\r?\n/).filter((l) => l !== '');
  const campos = cabecalho.split(';');
  return linhas.map((linha) => {
    const valores = linha.split(';');
    return Object.fromEntries(campos.map((campo, i) => [campo, valores[i]]));
  });
}
__X__
cat > test/importar.test.js <<'__X__'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { lerPlanilha } from '../src/importar.js';

test('one customer per line, fields named by the header', () => {
  assert.deepEqual(lerPlanilha('codigo;nome;cidade\nC1;Ana;Recife\nC2;Bruno;Natal\n'), [
    { codigo: 'C1', nome: 'Ana', cidade: 'Recife' },
    { codigo: 'C2', nome: 'Bruno', cidade: 'Natal' },
  ]);
});
__X__
commit_at "2026-12-03T17:00:00-03:00" "feat: lê a planilha de clientes"
