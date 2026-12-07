# `source-diff`: dizer para onde foi o caminho que sumiu

Data: 2026-12-07. Branch `claude/source-diff-destino-renomeacao`, a partir da `main` em `4c8146f` (versão 1.20.0). Mudança pequena, desenho curto, sem revisor.

## Intenção

Quando a fonte renomeia um arquivo acompanhado para fora de `paths`, `tools/source-diff.mjs` só diz que o caminho sumiu (`missingPaths`) e lista um `D`. Não diz o destino. Foi assim que `gstack` e `motion-ai-kit` ficaram parados da versão 1.18.1 até o pull request 4: alguém precisou abrir o histórico de cada fonte à mão para descobrir que os quatro arquivos tinham sido renomeados, não apagados. O tool passa a dar essa resposta junto com o aviso.

## Objetivos

1. Cada resultado ganha `movedPaths`, uma lista de `{ path, movedTo, commit }`: o caminho antigo, o caminho novo na ponta e o commit da fonte que fez a renomeação.
2. Caminho de pasta em `paths` (termina em `/`): uma entrada por arquivo renomeado que estava dentro dela.
3. `missingPaths` continua igual. O campo novo só acrescenta.

## Fora

- Mexer em `skills/evolving/` (a skill e o `references/pr-template.md`). `missingPaths` continua sendo decisão do dono, e a skill não precisa mudar para o campo novo aparecer no JSON. Ensinar a skill a usar o campo é mudança de skill, com rodada paga, e fica para outro pedido.
- Trocar o caminho em `fusion/sources.json` sozinho. O tool só informa.
- Versão, `CHANGELOG.md`, merge e push na `main`: com o dono.

## O que seria fracasso mesmo funcionando

- Apontar um destino que não existe na ponta (arquivo renomeado duas vezes, ou renomeado e depois apagado).
- Uma fonte que hoje dá resultado passar a falhar ou a demorar muito por causa da dica.
- O nome do destino, que vem de terceiro, chegar a um shell ou passar sem aviso quando tem caractere estranho.

## Abordagens

- **Escolhida: olhar só o commit que apagou o caminho.** `git log --diff-filter=D` entre o pino e a ponta acha o commit em que o caminho sumiu, sem baixar conteúdo. Nesse commit, `git diff -M` contra o pai, na árvore inteira, casa o arquivo apagado com o arquivo novo. Baixa poucos blobs, porque a detecção de renomeação só compara o que aquele commit apagou e criou.
- **Recusada: `git diff -M` do pino até a ponta na árvore inteira.** Uma chamada só, mas compara tudo que foi apagado e criado no intervalo. Em repositório grande com clone parcial, baixa muito blob e pode estourar o limite de 30 s.
- **Recusada: seguir o conteúdo por hash.** Acha só renomeação sem mudança de conteúdo. Três dos quatro casos reais mudaram junto.

## Decisões minhas

- Só roda quando `missingPaths` não está vazio e o pino existe na fonte. Fonte sem caminho sumido não ganha chamada nova de git.
- Um destino só entra se existir na ponta. Se não existir, o caminho fica só em `missingPaths`, como hoje.
- Destino fora do alfabeto seguro entra também em `oddPaths`, como já acontece com os caminhos de `files`.
- Os nomes só viajam como argumento de `execFile`, depois de `--`, com `GIT_LITERAL_PATHSPECS=1`, como no `--diff`.
- Erro do git nessa busca não derruba a fonte. O resultado sai com `movedPaths: []` e um campo a mais, `movedPathsError`, com a mensagem do erro. Nada é engolido: o erro aparece no JSON, e `missingPaths` continua avisando. Mudou em 2026-12-07, depois da revisão da branch: a primeira versão derrubava a fonte, e um commit grande de reorganização na origem faria uma fonte que hoje dá resultado passar a falhar todo mês por causa da dica, que é o fracasso descrito acima.
- Quando o mesmo caminho foi renomeado mais de uma vez no intervalo e mais de um destino existe na ponta, vale a renomeação mais nova.

## Limites conhecidos

- Caminho que já não existia no pino (nunca existiu, ou o pino andou depois da renomeação): sem destino.
- Renomeação feita dentro de um commit de merge: sem destino. `git log` não mostra o diff de merge.
- Arquivo renomeado duas vezes no intervalo: sem destino, porque o primeiro destino não existe na ponta.
- Commit com mais candidatos a renomeação que o `diff.renameLimit` do git: o git desiste de casar os pares sem avisar, e a lista sai vazia.
- Sem teto no número de commits lidos. Uma pasta esvaziada aos poucos, em muitos commits, custa uma leitura por commit.

## Pronto é

- Testes novos em `tests/source-diff.test.mjs`: arquivo renomeado para fora de `paths`; pasta renomeada; arquivo apagado de verdade (lista vazia); caminho que nunca existiu (lista vazia); destino que não existe na ponta (lista vazia); destino com nome estranho em `oddPaths`.
- `npm test` com 0 falhas e `node tools/check-skills.mjs` com saída 0.
- Com o `fusion/sources.json` de `4c8146f` (a base desta branch, de antes do merge do pull request 4 em `ff412f7`), `node tools/source-diff.mjs --json` devolve em `movedPaths` os quatro destinos que o pull request 4 achou à mão: `build-check/SKILL.md.tmpl` no `gstack` e `skills/animate/react.md`, `base-ui.md` e `SKILL.md` no `motion-ai-kit`. Depois do pull request 4, a `main` já acompanha os caminhos novos, e lá `movedPaths` fica vazio em todas as fontes.
