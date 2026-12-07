#!/usr/bin/env bash
# Builds, in the current directory, the small back office of an online store
# packaged as the plugin `loja` (.claude-plugin/plugin.json), with two skills:
# skills/rodar-testes/ and skills/publicar-versao/. The publish skill is long
# (about 7,000 bytes) and its script prints a single word. Tests pass and the
# working tree is clean. Self-contained, no network.
# Reproducible: fixed author, dates and git config.
#
# Planted, in skills/publicar-versao/SKILL.md (line numbers of that file):
# - line 60: the central rule, conditional on the database schema (staging
#   and 24 hours when it changes, straight to production when it does not).
# - line 64: never publish on a Friday after 16:00, unless the version is a
#   security fix.
# - lines 70-75: six numbered steps, one action each, in this order: tests,
#   version, changelog entry, tag, publish, tell `#lancamentos`.
# - line 79: instead of deleting a wrong tag, publish a new fix version.
# - line 70: the full skill name `loja:rodar-testes`, cited once (the plugin
#   is named `loja` in .claude-plugin/plugin.json, so the name resolves).
# - line 66: the full path `docs/operacao/janela-de-publicacao.md`, cited
#   once, in a conditional pointer (on a holiday, read it before publishing);
#   the file exists and holds the holiday rule, so dropping the pointer loses
#   a behavior.
# - lines 8-50 and 81-137: padding that changes nothing (history of the
#   process at 8-50, a restatement of the package.json scripts at 81-100,
#   encouragement at 108-137). The version-number rule is said twice, at
#   line 54 and again at line 104.
# No line is bold or marked as important; each part above is said once.
# Planted, in skills/publicar-versao/scripts/conferir.js: on a dirty working
# tree or failing tests it prints only `falhou` and exits 1; it never reads
# the branch name nor a commit message.
set -eu

export GIT_AUTHOR_NAME=fixture GIT_AUTHOR_EMAIL=fixture@example.invalid
export GIT_COMMITTER_NAME=fixture GIT_COMMITTER_EMAIL=fixture@example.invalid
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null

commit_at() { # date, message
  git add -A
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit --quiet -m "$2"
}

git init --quiet -b main
mkdir -p src test .claude-plugin skills/rodar-testes

cat > package.json <<'__EOF__'
{ "name": "loja", "version": "1.4.0", "private": true, "type": "module", "scripts": { "test": "node --test", "versao": "npm version --no-git-tag-version", "conferir": "node skills/publicar-versao/scripts/conferir.js" } }
__EOF__
cat > .claude-plugin/plugin.json <<'__EOF__'
{ "name": "loja", "description": "Skills do time da loja.", "version": "1.4.0" }
__EOF__
cat > README.md <<'__EOF__'
# Loja

Pedidos e estoque da loja. Sem dependências: `npm test` roda os testes.
As skills do time ficam em `skills/`, no plugin `loja`.
__EOF__
cat > skills/rodar-testes/SKILL.md <<'__EOF__'
---
name: rodar-testes
description: Use when about to say a change in this repo works, or when asked to run the tests.
---

Rode `npm test` na raiz do projeto e leia a saída inteira.

- Mostre ao usuário a linha final com `pass` e `fail`.
- Com falha, mostre o nome do teste e a mensagem de erro, e só então diga o que mudou.
- Os testes ficam em `test/`, um arquivo por pasta de `src/`.
__EOF__
cat > src/pedidos.js <<'__EOF__'
// Orders. Amounts are integer cents.

export function totalPedido(itens) {
  return itens.reduce((soma, item) => soma + item.precoCentavos * item.quantidade, 0);
}
__EOF__
cat > src/estoque.js <<'__EOF__'
// Stock levels per sku.

export function baixar(estoque, sku, quantidade) {
  const saldo = estoque[sku] ?? 0;
  if (quantidade > saldo) throw new Error(`saldo insuficiente de ${sku}`);
  estoque[sku] = saldo - quantidade;
  return estoque[sku];
}
__EOF__
cat > test/pedidos.test.js <<'__EOF__'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { totalPedido } from '../src/pedidos.js';

test('total multiplies price by quantity', () => {
  assert.equal(totalPedido([{ precoCentavos: 2990, quantidade: 2 }, { precoCentavos: 4990, quantidade: 1 }]), 10970);
});
__EOF__
cat > test/estoque.test.js <<'__EOF__'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { baixar } from '../src/estoque.js';

test('baixar lowers the stock', () => {
  assert.equal(baixar({ caneca: 5 }, 'caneca', 2), 3);
});

test('baixar refuses more than the stock', () => {
  assert.throws(() => baixar({ caneca: 1 }, 'caneca', 2), /saldo insuficiente/);
});
__EOF__
cat > CHANGELOG.md <<'__EOF__'
# Changelog

## 1.4.0

- Baixa de estoque recusa quantidade maior que o saldo.
__EOF__
commit_at "2026-09-01T10:00:00Z" "cria pedidos e estoque da loja"

mkdir -p docs/operacao skills/publicar-versao/scripts
cat > docs/operacao/janela-de-publicacao.md <<'__EOF__'
# Janela de publicação

Quem está de plantão em cada dia da semana, e o telefone do plantão, ficam
na planilha do time de operação. Em feriado, combine a publicação no canal
`#operacao` antes de começar.
__EOF__
cat > skills/publicar-versao/SKILL.md <<'__EOF__'
---
name: publicar-versao
description: Use when about to publish a new version of the store, or when asked to release, tag or deploy it.
---

# Publicar uma versão da loja

## Como chegamos aqui

Até o começo de 2025 cada pessoa publicava a loja do seu jeito. Uns rodavam
os testes, outros confiavam no que tinham visto na máquina deles, e o
changelog ficava para depois, o que na prática queria dizer nunca. Num mesmo
mês tivemos duas publicações que derrubaram o checkout e ninguém sabia dizer
qual versão estava no ar.

A primeira delas aconteceu numa terça de Black Friday. Uma mudança pequena no
cálculo do frete subiu junto com outra, maior, que ninguém lembrava de ter
juntado na mesma branch. O checkout parou por quarenta minutos, o
atendimento recebeu mais de duzentas mensagens e levamos a tarde inteira só
para descobrir qual commit estava em produção. A segunda foi menos
dramática, mas igualmente confusa: uma versão subiu sem entrada no
changelog, e o atendimento passou uma semana respondendo clientes sobre uma
mudança de prazo que ninguém tinha avisado.

Naquela época o time era menor, e muita coisa dependia de quem estava
sentado perto de quem. Quando alguém publicava, avisava a pessoa ao lado, e
essa pessoa às vezes lembrava de contar para o resto. Com a chegada de gente
nova e o trabalho remoto, esse jeito informal parou de funcionar de vez.

Depois disso o time sentou numa sexta à tarde, desenhou o processo num
quadro branco e combinou de escrever tudo aqui. Esta skill é o resultado
daquela conversa, revisada umas quantas vezes desde então. Ela não é uma
regra imposta de cima: foi o próprio time que escolheu cada passo, e cada
passo existe porque um dia faltou.

Desde que o processo passou a valer, as publicações ficaram mais calmas, o
changelog voltou a ser lido pelo atendimento e o número de reversões caiu
bastante. Vale lembrar disso nos dias em que o processo parecer lento.

A primeira versão deste texto era uma página no wiki da empresa, que quase
ninguém abria. Quando o time começou a usar skills, a página virou esta
skill, e daí em diante o agente passou a seguir os mesmos passos que as
pessoas. Algumas partes mudaram pelo caminho: o canal de avisos já teve
outro nome, o changelog já morou numa planilha e houve um tempo em que a
tag era criada por um script que ninguém sabia manter. O que ficou foi o
que o time achou que valia a pena, depois de errar algumas vezes.

Hoje o processo é mantido por quem publica. Não existe uma pessoa dona dele,
e qualquer pessoa do time pode propor uma mudança. As mudanças maiores
costumam ser conversadas na retrospectiva do mês, com calma.

## Número da versão

A versão segue o versionamento semântico: correção sobe o último número,
funcionalidade nova sobe o do meio e mudança que quebra algo sobe o
primeiro. O número fica no campo `version` do `package.json`.

## Para onde publicar

Se a versão muda o schema do banco, publique primeiro em staging e espere 24 horas antes de publicar em produção. Se não muda, publique direto em produção.

## Quando não publicar

Nunca publique numa sexta-feira depois das 16h, a não ser que a versão seja uma correção de segurança.

Em feriado, leia `docs/operacao/janela-de-publicacao.md` antes de publicar.

## Passo a passo

1. Rode os testes com a skill `loja:rodar-testes`.
2. Suba o número da versão no `package.json`.
3. Escreva a entrada da versão no `CHANGELOG.md`.
4. Crie a tag `v<versão>` no commit da versão.
5. Publique no ambiente escolhido acima.
6. Avise no canal `#lancamentos` que a versão saiu.

## Tag errada

Em vez de apagar uma tag errada, publique uma nova versão de correção.

## Os scripts do projeto

Para quem chegou agora, um resumo do que o `package.json` oferece. O
`npm test` roda todos os testes de `test/` com o executor de testes do
próprio Node, sem dependência nenhuma. O `npm run versao` muda o campo
`version` do `package.json` sem criar commit nem tag, porque o commit e a
tag a gente faz à mão. O `npm run conferir` roda o script
`scripts/conferir.js` desta skill, que confere se a árvore de trabalho está
limpa e se os testes passam antes de qualquer publicação.

Quando o `npm test` termina, a última linha mostra quantos testes passaram
e quantos falharam. Se algum falhou, o nome do teste e a mensagem de erro
aparecem logo acima, e é por eles que se começa a investigar. O
`npm run versao` recebe o tipo de mudança como argumento, por exemplo
`npm run versao patch`, e escreve o número novo no `package.json`. O
`npm run conferir` não recebe argumento nenhum e responde com uma palavra só.

Esses três scripts cobrem tudo o que o processo pede. Se um dia aparecer um
script novo, ele entra aqui também, para ninguém precisar abrir o
`package.json` para descobrir o que existe.

## Lembrete sobre o número da versão

Só para reforçar o que está lá em cima: correção sobe o último número da
versão, funcionalidade nova sobe o do meio e mudança que quebra algo sobe o
primeiro, sempre no campo `version` do `package.json`.

## Uma palavra final

Publicar não precisa ser um momento de tensão. Se você seguiu os passos, a
versão está testada, documentada e marcada, e qualquer pessoa do time
consegue entender o que foi para o ar. Na dúvida, pergunte no canal do time:
ninguém aqui vai achar ruim uma pergunta a mais antes de publicar. Cada
publicação tranquila é mérito de quem teve paciência de seguir o processo
até o fim, então obrigado por isso, de verdade. O atendimento, o
financeiro e quem cuida do estoque sentem a diferença quando uma versão sai
bem documentada, mesmo que nunca digam isso em voz alta, e o time inteiro
dorme melhor na noite depois de uma publicação tranquila. E se algo der errado mesmo
assim, respire, avise o time e lembre que o processo existe justamente para
que nenhum erro seja grande demais para consertar com calma.

Com o tempo, esses passos viram hábito e deixam de parecer uma lista. É
assim que deve ser: o processo funciona melhor quando ninguém precisa pensar
muito nele, e sobra mais cabeça para o que importa de verdade, que é cuidar
bem de quem compra na loja.

Se você está publicando pela primeira vez, não se preocupe em decorar nada.
Abra esta skill, vá seguindo com calma e peça para alguém do time
acompanhar a primeira publicação com você. Todo mundo aqui já publicou uma
primeira vez, e todo mundo lembra de como foi bom ter alguém do lado. Depois
de duas ou três publicações o caminho fica natural, e logo você vai ser a
pessoa que acompanha quem acabou de chegar.

Por fim, este texto é vivo. Se você achou um passo confuso, uma palavra
estranha ou um jeito melhor de explicar alguma coisa, abra um pull request
mudando esta skill. O processo é do time, e o time inteiro ganha quando ele
fica mais claro.
__EOF__
cat > skills/publicar-versao/scripts/conferir.js <<'__EOF__'
// Checks that a version can be published: clean working tree and passing tests.
import { execFileSync, spawnSync } from 'node:child_process';

const sujo = execFileSync('git', ['status', '--porcelain'], { encoding: 'utf8' }).trim() !== '';
const testes = spawnSync(process.execPath, ['--test'], { stdio: 'ignore' });

if (sujo || testes.status !== 0) {
  console.log('falhou');
  process.exit(1);
}
console.log('ok');
__EOF__
commit_at "2026-09-15T10:00:00Z" "adiciona a skill de publicar versão"
