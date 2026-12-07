# `evolving`: usar o destino que o `source-diff` já dá

Data: 2026-12-07. Branch `claude/hopeful-sanderson-2862f3`, a partir da `main` em `8d00ead` (versão 1.20.0, com o pull request 5). Mudança pequena, desenho curto, sem revisor.

O pedido veio pronto de outra sessão, com os quatro arquivos e o que muda em cada um, e ninguém estava na conversa para aprovar um desenho. Por isso o pedido vale como aprovação do que ele descreve, e o que eu decidi sozinho está em "Decisões minhas", para o dono conferir no pull request.

## Intenção

Desde o pull request 5, `node tools/source-diff.mjs --json` diz para onde foi cada arquivo acompanhado que sumiu (`movedPaths`: `path`, `movedTo`, `commit`) e avisa quando essa busca falha (`movedPathsError`). A skill do ciclo mensal ainda não cita o campo. O rascunho manda o dono "trocar ou apagar" o item de `paths` sem dizer o destino, e foi assim que `gstack` e `motion-ai-kit` ficaram parados da versão 1.18.1 até o pull request 4. A skill passa a levar essa resposta ao dono.

## Objetivos

1. A decisão de `missingPaths` cita o destino e o commit da fonte quando `movedPaths` tem a entrada, e diz que a busca falhou, e por quê, quando há `movedPathsError`.
2. Um `A` ou `R` em `files` que é o `movedTo` de uma entrada de `movedPaths` é o mesmo arquivo com outro nome: não vira candidata a skill nova, e o que mudou nele é o caminho antigo no pino contra o caminho novo na ponta.
3. O modelo do rascunho propõe a edição com o destino, em bloco cercado.

## Fora

- Trocar `fusion/sources.json` sozinha. `missingPaths` e `R` em `SKILL.md` continuam decisão do dono, a fonte nunca conta como sem mudança e o pino fica.
- Caso novo em `evals/`. Cada caso `evolving-*` entra em toda rodada paga da skill, então criar um é decisão do dono.
- Versão, `CHANGELOG.md`, merge e push na `main`: com o dono. A entrada 1.20.0 do `CHANGELOG.md` diz hoje "A skill `evolving` ainda não usa o campo", e essa frase deixa de valer quando este pull request entrar.
- Rodada paga (`tools/compare.mjs`, `claude plugin eval`): o dono roda.

## O que seria fracasso mesmo funcionando

- A skill passar do teto de 2500 tokens, ou caber nele perdendo uma regra própria.
- Um caminho vindo da fonte chegar a um comando, ou aparecer no rascunho fora de bloco cercado.
- A renomeação virar duas ou três decisões do dono para o mesmo arquivo.

## Linha de base (sem o texto novo)

Repositório de ensaio montado com `evals/evolving-rehearsal/scaffold.sh` e três commits a mais na fonte: `skills/diagnose/SKILL.md` renomeado para `playbooks/triage/SKILL.md` (pasta acompanhada) e depois reescrito, e `skills/testing/` movido para `archive/testing/` (fora de `paths`). Dois agentes novos rodaram o ensaio com a skill da `main`:

- Os dois puseram `playbooks/triage` em "Candidata a skill nova" e não compararam o texto com `debugging`. Um escreveu: "A ferramenta aponta esse arquivo como destino de `skills/diagnose/SKILL.md`, mas ele chegou como arquivo novo, não como renomeação." O outro: "Neste ciclo o arquivo novo só pôde entrar como candidata a skill nova, então o texto reescrito não foi comparado com `debugging`."
- Os dois abriram quatro decisões do dono para duas renomeações: uma por `missingPaths` e outra pelo `D` de cada arquivo.
- Os dois já citaram destino e commit por conta própria, mas com o caminho em código em linha, fora de bloco cercado.

Um terceiro agente escreveu só a seção de decisões para uma fonte com `movedPathsError`: avisou que a busca "não terminou", sem dizer o motivo.

Depois da revisão da branch, um segundo repositório de ensaio, com a mesma renomeação sem a reescrita, mostrou o destino como `R`. Um agente com a primeira versão do texto (só `A`) escreveu: "a tabela do passo 3 só prevê `A` no destino de um `movedPaths`, e aqui o destino veio como `R`".

## Abordagens

- **Escolhida: uma linha na tabela do passo 3, acima da linha de `newSkills`, que aponta para `references/moved-paths.md`.** A falha da linha de base foi a tabela decidir pela primeira linha que serve. Uma linha acima dela ganha pela ordem, e o detalhe mora fora do `SKILL.md`, que já estava em 2495 de 2500 tokens.
- **Recusada: uma frase no passo 1 mandando ler a referência.** Custa menos bytes, mas deixa a tabela do passo 3 dizendo "candidata" para o mesmo arquivo.
- **Recusada: escrever a regra inteira no `SKILL.md`.** Não cabe no teto sem tirar regra própria.

## Decisões minhas

- **Quatro trechos saíram do `SKILL.md` para as duas linhas novas caberem** (9980 → 9989 bytes, 2498 tokens, teto de 2500). Nenhum é regra própria: "If that fails too, the status line is all that remains." (Mensagem final), "from `SKILL.md`" (passo 5), "on the Mac" (passo 6) e "so it cannot be missed" (passo 7). O modelo do rascunho e `fusion/routine-prompt.md` já dizem "no Mac". Se o dono preferir as frases de volta, o caminho é subir o teto.
- **O `R` conta como o `A`.** O pedido falava só do `A`, mas a ferramenta compara com `-M`: renomeação sem reescrita chega como um `R` no destino, sem `A` e sem `D`. A revisão da branch achou isso, e a ferramenta confirmou em um ensaio. Sem a mudança, o caso mais comum abria duas decisões para a mesma renomeação. Com `R` não há `D`, então o texto antigo fica fora de alcance por índice, e o texto novo é lido contra a skill e o ledger.
- **O `D` do caminho antigo e o `A` ou `R` do destino entram na decisão de `missingPaths`, sem item próprio.** O pedido falava só do `A`. Sem isso, o rascunho diria "a skill sumiu da fonte" logo abaixo de "o arquivo foi renomeado". Continua sendo decisão do dono, uma só. O item do modelo junta o `D` também quando o destino fica fora de `paths` e não há `A`.
- **A mensagem de `movedPathsError` não é citada.** O modelo já diz "Erro de ferramenta não é citado", e a mensagem pode trazer nome de arquivo de terceiro. O rascunho diz o motivo em uma frase própria.
- **O item novo avisa que destino fora de `paths` não foi lido neste ciclo.** Um agente da linha de base trocou a edição do modelo por conta própria por causa disso. A edição proposta não mudou, e o dono passa a saber o que o pino pula.
- **A edição pode ser apagar o item**, quando outro item de `paths` já cobre o destino. Os dois agentes da linha de base chegaram a isso sozinhos.

## Limites conhecidos

- Se o dono troca o item de `paths` e deixa o pino onde está, o ciclo seguinte vê o destino como `A` sem entrada em `movedPaths`, porque `missingPaths` ficou vazio. A skill não cobre esse caso.
- `movedPaths` só existe para caminho que sumiu inteiro de `paths`. Arquivo renomeado dentro de uma pasta acompanhada aparece como `R` ou como `D` mais `A`, sem entrada, como antes.
- `--diff` no índice de um destino imprime o arquivo inteiro como novo, porque o caminho antigo fica fora da comparação. Um `R` não tem como mostrar o que mudou no texto. Resolver isso é mudança na ferramenta.
- Um destino com nome estranho e fora de `paths` entra em `oddPaths` sem índice em `files`, então não cabe na forma "`fonte`, índice N" do destaque. Não foi ensaiado.
- O ensaio com agentes novos não substitui a comparação paga: ele não carrega o plugin nem roda a sessão inteira.

## Pronto é

- `npm test` com 0 falhas e `node tools/check-skills.mjs` com saída 0.
- `skills/evolving/SKILL.md` em 2500 tokens ou menos (`wc -c`, bytes ÷ 4, arredondado para cima).
- O mesmo ensaio, com a skill editada: `playbooks/triage` fora de "Candidata a skill nova", o texto novo comparado com `debugging`, uma decisão por renomeação, caminhos em bloco cercado. Resultado: três de três no ensaio com reescrita (`A`), um de um no ensaio sem reescrita (`R`), um de um no caso de `movedPathsError`.
- Pull request em rascunho contra a `main`, com "Testes: pendentes" e o comando da rodada paga.
