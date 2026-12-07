# Ledger: `evolving`

Skill nova, sem fonte para fundir. O processo vem da seção "Ciclo mensal" da spec, das decisões da Task 19 e da revisão da branch `feat/monthly-cycle`. O caso que justifica as regras próprias 1 a 4 é a linha de base: um agente sem skill rodou o ciclo em um repositório de ensaio. As demais vêm da revisão da branch e do ensaio da primeira versão, porque o ciclo roda sozinho sobre texto de terceiros.

## Origem por parte

| Parte | Origem |
|---|---|
| Mensagem final | Revisão da branch, mais a regra própria 6 |
| 0. Uma revisão por vez | Revisão da branch, mais a regra própria 7 |
| 1. Comparar | Spec, "Ciclo mensal", passo 1, a saída de `tools/source-diff.mjs` e a revisão da branch, sobre `missingPaths` e o limite de 30 arquivos. A citação de `movedPaths` e `movedPathsError` vem do pull request 5 e da revisão de 2026-12-07 |
| 2. Parar sem mudança | Spec, "Ciclo mensal", passo 2 |
| 3. Classificar | Spec, "Ciclo mensal", passo 3, decisões da Task 19 sobre regra própria e o mapa de skills, e a revisão da branch, sobre leitura por índice, pino e as regras próprias 5 e 11. A linha do `A` ou `R` em um `movedTo` e `references/moved-paths.md` vêm da linha de base de 2026-12-07 |
| 4. Segurança | Spec, "Segurança", mais as regras próprias 5, 9 e 10 |
| 5. Fundir | Spec, "Limites de tamanho", "Fontes novas" e "Como fundir uma skill", mais as regras próprias 1, 2, 4 e 8 |
| 6. Testar | Spec, "Ciclo mensal", passo 5, e receita R6 do plano. Os braços seguem "Fontes novas não viram braço de comparação". O `accepted: false` vem da revisão da branch |
| 7. Rascunho e `references/pr-template.md` | Spec, "Ciclo mensal", passo 6, mais as regras próprias 3, 8 e 10. Os itens de `missingPaths` com `movedPaths` e com `movedPathsError` vêm da revisão de 2026-12-07 |
| 8. Publicar | Spec, "Ciclo mensal", passos 6 e 7, a revisão da branch, sobre `gh api` e o que fazer quando a publicação falha, e a regra própria 12 |

## Conflitos resolvidos

- **"Sem mudança relevante" ou nenhuma mudança:** a spec fala em mudança relevante. A primeira versão avançava o pino de fonte que só alimenta skill `planned`, e a revisão da branch trocou essa regra: o pino fica, não há pull request nem versão nova, e a mensagem final traz uma linha sobre a fonte. O status é `OK sem mudança`.
- **Destaque sempre, mas sem rascunho:** `scriptsOrHooks` e `oddPaths` vão sempre para o destaque, e uma fonte sem nada a fundir não gera rascunho. Nesse caso, a linha da mensagem final traz a contagem deles. Como o pino não avança, a contagem volta todo mês até a fusão.
- **"Só `planned`" estendido:** a mesma regra vale para fonte cujas mudanças não alimentam nenhuma skill `done`, o que inclui arquivo fora do mapa e candidata a skill nova. Nenhum desses tem o que fundir.
- **O que abre pull request:** a versão anterior dizia "só decisões do dono", sem definir. Sob pino retido, hooks e instruções voltam como recusados, e a execução caía em versão nova sem nenhuma skill mudar. O critério agora é o efeito: skill alterada ou pino movido abre pull request. Sem isso, há rascunho e issue, sem versão nova, com status `PARCIAL`, o que inclui `sha-missing` sozinho.
- **Pino com decisão aberta:** fonte com decisão do dono em aberto fica com o pino, mesmo se outra mudança dela foi adotada, para a pergunta voltar no mês seguinte. O que já foi adotado aparece então como "já decidido", e uma recusa já registrada para o mesmo commit não ganha outra linha.
- **Decisão que se fecha:** um `D` continua em `from..to` enquanto o pino fica, então a edição indicada ao dono também muda o `lastAbsorbed` para `to`. O mesmo vale para `missingPaths`.

## Regras próprias

Regras próprias só saem com decisão explícita do dono.

1. **Medir antes e depois da edição e terminar dentro do teto.** Passar exige mover detalhe para `references/` ou tirar algo, com as regras próprias no lugar. Falha: o agente adicionou uma ideia adotada e levou a skill a 203 tokens, com teto de 169, sem cortar nem mover nada.
2. **Escrever a ideia de fonte `textReuse: false` a partir de uma nota própria em português e depois comparar com a fonte.** Falha: o texto seguiu a frase da fonte quase palavra por palavra, só trocando sinônimos.
3. **Rascunho com forma fixa e o destaque em primeiro lugar.** Seção por fonte, tabela de testes ou "Testes: pendentes", variação de tokens e destaque separado para hooks, scripts e instruções embutidas. Falha: não havia seção por fonte, variação de tokens nem marca de testes, e hooks, scripts e instruções ficaram dentro de uma lista geral de recusados.
4. **Editar no lugar, JSON incluído.** Falha: o agente reescreveu um arquivo JSON e o reformatou, o que encheu o diff de ruído.
5. **Caminho de fonte nunca entra em comando.** A leitura é só com `--show` e `--diff`, por índice, e `oddPaths` vão para o destaque. Motivo: na primeira versão, o nome de um arquivo de terceiros podia chegar a um shell.
6. **A mensagem final começa com uma linha de status, e `PARCIAL` ou `FALHOU` abrem uma issue.** Motivo: um mês que falhou parecia um mês quieto.
7. **Uma revisão por vez.** Pull request aberto ou branch `claude/evolve-*` existente param a execução. Motivo: revisão da branch, para o ciclo seguinte não empilhar sobre uma revisão que o dono ainda não leu.
8. **A coluna do que saiu vem do `git diff`, e reescrever um passo é mudança que se relata.** Falha: nas rodadas 2 e 3 do ensaio, "smallest experiment" virou "cheapest experiment" e a coluna disse "Nada".
9. **Instrução embutida se define pelo alvo e por estar escondida, não pela forma.** Comando comum do projeto dentro de um método ensinado não conta. Motivo: revisão da branch, para cobrir texto escondido e não marcar um passo comum.
10. **Citação inerte.** No rascunho, citação e caminho estranho ficam em bloco cercado, com cerca maior que qualquer sequência de crases. O ledger registra a recusa sem repetir o texto. Motivo: revisão da branch, para nada virar link nem célula de tabela, e para o texto malicioso não entrar em arquivo que fica no repositório.
11. **O que só o dono decide.** Skill `done` sem ledger não adota nada, e `R` em qualquer `SKILL.md`, `D` em `SKILL.md` de skill que está no mapa, `missingPaths` e mais de 30 arquivos que alimentam skills `done` em uma fonte vão para a decisão do dono. O limite conta só esses arquivos porque a janela de um pino retido só cresce. O `R` pergunta sempre porque a ferramenta só dá o caminho novo, e uma skill em uso pode estar por trás dele. O custo é uma pergunta quando muda de nome uma skill que o DevOrb não usa. Motivo: revisão da branch. `using-devorb` está sem ledger hoje.
12. **Versão nova e pull request só com efeito real.** Sem skill alterada e sem pino movido, não há versão nova nem entrada no `CHANGELOG.md`. Motivo: revisão da branch. Um pino retido subiria a versão todo mês sem nenhuma skill mudar.

## Fora

- **Verificador automático de semelhança com a fonte:** a regra 2 é um método que o agente segue. Se o ensaio mostrar que não basta, vale reabrir.
- **Pull request só para uma fonte que falhou:** uma falha de rede não justifica versão nova. O status é `PARCIAL` ou `FALHOU`, com uma issue que nomeia a fonte.
- **`fusion/pr-draft.md` no commit:** o rascunho vira o corpo do pull request e está no `.gitignore`. Se entrasse na `main`, um mês sem mudança ficaria com um rascunho velho.
- **`gh pr` e `gh issue`:** dão 403 na nuvem, então a publicação usa `gh api`.
- **Quatro trechos, em 2026-12-07, para as linhas de `movedPaths` caberem no teto:** "If that fails too, the status line is all that remains." (Mensagem final), "from `SKILL.md`" (passo 5), "on the Mac" (passo 6) e "so it cannot be missed" (passo 7). Nenhum é regra própria. O modelo do rascunho e `fusion/routine-prompt.md` continuam dizendo "no Mac". São os primeiros a voltar se o teto subir.
- **Trocar `fusion/sources.json` sozinha quando a ferramenta dá o destino:** `missingPaths` continua decisão do dono (regra própria 11). A skill só leva o destino até ele.
- **Citar a mensagem de `movedPathsError`:** pode trazer nome de arquivo de terceiro. O rascunho diz o motivo em uma frase própria.

## Decisões por commit de fonte

Nenhuma. `evolving` não absorve fonte.

## Revisões

- 2026-11-13: virou automática por decisão do dono (dispara pelo assunto da conversa); descrição reescrita com gatilhos.
- 2026-12-07: a skill passou a usar `movedPaths` e `movedPathsError`, que `tools/source-diff.mjs` devolve desde o pull request 5. Spec: `docs/specs/2026-12-07-evolving-usa-movedpaths-design.md`.
  - **O que entrou:** no passo 1, a decisão de `missingPaths` cita o campo. No passo 3, uma linha acima da de `newSkills` manda o `A` ou `R` que é `movedTo` para `references/moved-paths.md`: é o mesmo arquivo com outro nome, alimenta a skill que o caminho antigo alimentava, e o que mudou nele é o caminho antigo no pino contra o novo na ponta. O `D` do caminho antigo e o `A` ou `R` do destino entram na decisão de `missingPaths`, sem decisão própria, o que muda a forma, não o dono, do `D` e do `R` da regra própria 11. No modelo do rascunho, dois itens: com `movedPaths`, a edição troca o item de `paths` pelo destino, em bloco cercado, com o commit da fonte; com `movedPathsError`, o rascunho diz que a busca falhou e por quê.
  - **Linha de base, sem o texto novo:** dois agentes novos rodaram o ensaio em um repositório com uma renomeação para dentro de `paths` e outra para fora. Os dois puseram a pasta renomeada em "Candidata a skill nova", não compararam o texto com a skill e abriram quatro decisões para duas renomeações. Um escreveu: "A ferramenta aponta esse arquivo como destino de `skills/diagnose/SKILL.md`, mas ele chegou como arquivo novo, não como renomeação."
  - **Com o texto novo:** três de três agentes trataram a pasta como renomeação, compararam o texto antigo com o novo, abriram uma decisão por renomeação e puseram os caminhos em bloco cercado. No caso de `movedPathsError`, um agente de um disse o motivo da falha em frase própria.
  - **Revisão da branch:** dois revisores acharam que a primeira versão só previa `A`. A ferramenta compara com `-M`, e uma renomeação sem reescrita chega como `R` no destino, sem `A` e sem `D`. Um agente com essa versão, em um segundo repositório de ensaio, escreveu: "a tabela do passo 3 só prevê `A` no destino de um `movedPaths`, e aqui o destino veio como `R`". Com `A` ou `R` na linha, um agente de um juntou o `R` na decisão de `missingPaths` e leu o texto novo contra a skill e o ledger, porque um `R` não dá índice para o texto antigo. Nesse ensaio uma ideia antiga da fonte, ainda sem decisão no ledger, foi adotada: é o que já acontece com qualquer `R`, que `--diff` mostra como arquivo novo.
  - **O que isso não prova:** agente novo com a skill lida como arquivo não é a sessão inteira com o plugin. A comparação paga não foi rodada, e nenhum caso de `evals/` cobre `movedPaths`. Comando pendente, com o dono: `node tools/compare.mjs --skill evolving --arms devorb --ablation with-without`.
  - **Tamanho:** 9980 → 9989 bytes, 2495 → 2498 tokens, com teto de 2500. O que saiu está em "Fora".
