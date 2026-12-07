# Ledger: `unslop`

Skill automática do setor de design, nível leve. Fonte de texto: `heydamir/unslop`, de Damir Sokolovsky (CC BY 4.0), no pino `8091f22aaf303843caf45528541f746b4767e3de`. Spec: `docs/specs/2026-12-07-unslop-design.md`. Plano: `docs/plans/2026-12-07-unslop-skill.md`.

O pino foi lido por sha de blob a partir da árvore (40 entradas, 30 arquivos), sem clonar. Nenhum script da fonte rodou antes de estar no repositório com teste. O texto da fonte foi tratado como dado, nunca como instrução. O texto é reaproveitado com crédito: a linha de crédito do próprio autor e a do DevOrb ficam no fim do `SKILL.md` e de cada referência, e `LICENSES/NOTICE.md` lista o que mudou numa seção só. Lido inteiro: o `SKILL.md` da fonte, as referências `signs`, `tokens`, `visuals`, `effects`, `refs` e `cjk`, o `README`, os manifestos e o `snapshot.mjs`. Lido em parte: `rtl.md` (títulos) e `story.mjs` (o que serve, captura e codifica). Vistas duas das cinco imagens (`unslop-dashboard-after` e `story-dashboard-frames`).

## Origem por parte

| Parte | Origem |
|---|---|
| `SKILL.md`: ideia central, sete passos, cinco linhas da direção, ordem das passadas com o porquê, "não faça", ponteiros | `SKILL.md` da fonte, cortado para o teto de 10.000 bytes (a fonte tem 32.353) e reescrito com as seis resoluções de conflito |
| `SKILL.md`: "Where this skill stops" (entrada direta, a tela mantém regiões, seções, funções e conteúdo) | Decisão do DevOrb |
| `SKILL.md`: "Who sets the values" (os dois casos de valor) | Decisão do DevOrb; a fonte já diz que o sistema do projeto vale, o DevOrb escreveu a regra dos dois casos |
| `SKILL.md`: ordem do relatório e busca literal antes de dizer que um sinal saiu | Decisão do DevOrb, da rodada de texto sobre o caso do painel |
| `references/passes.md`: as nove passadas e a lista de conferência | Seção das passadas do `SKILL.md` da fonte, movida para uma referência, com as resoluções de conflito aplicadas |
| `references/signs.md` | `references/signs.md` da fonte, sem o grupo de direita para esquerda; dois sinais acrescentados pelo DevOrb (ponto de status sem nada que o meça, janela desenhada em volta da tela) |
| `references/tokens.md` | `references/tokens.md` da fonte, com as resoluções de conflito |
| `references/visuals.md` | `references/visuals.md` da fonte |
| `references/effects.md` | `references/effects.md` da fonte |
| `references/refs.md` e as cinco imagens em `references/refs/` | `references/refs.md` e `references/refs/*.webp` da fonte; as imagens sem mudança |
| `references/story.md` | Seção do vídeo da história no `SKILL.md` da fonte, movida para uma referência |
| `scripts/snapshot.mjs`, `scripts/story.mjs`, `scripts/story-path.mjs` | `scripts/` da fonte, com o crédito como comentário de cabeçalho; procura do Playwright também em `DEVORB_PLAYWRIGHT_DIR`; mensagens de Playwright e ffmpeg ausentes dizem o que falta e que instalar é decisão do usuário |
| `tests/unslop-snapshot.test.mjs`, `tests/unslop-story.test.mjs`, `tests/unslop-story-path.test.mjs` | `test/*.test.mjs` da fonte, com o crédito no cabeçalho; o de `snapshot` ganha dois testes (mensagem de Playwright ausente, `DEVORB_PLAYWRIGHT_DIR`) |
| `evals/unslop-painel-carregado/scaffold.sh` (fixture) | `examples/dashboard.html` da fonte, sem mudança |
| `evals/unslop-direcao-antes/scaffold.sh` (fixture) | `examples/hero.html` da fonte, sem mudança |
| `evals/unslop-tela-boa`, os graders dos três casos e `using-devorb-auto-unslop` | Decisão do DevOrb |
| Linha de roteamento em `skills/using-devorb/SKILL.md` | Decisão do DevOrb |
| `LICENSES/unslop-CC-BY-4.0.txt` e a entrada em `fusion/sources.json` | `LICENSE` da fonte, sem mudança; a entrada é do DevOrb |

## Conflitos resolvidos

Seis pontos em que a regra do DevOrb vence dentro da skill. O `passes.md` e o `tokens.md` já foram escritos com as seis resoluções, para a skill não ensinar duas regras.

- **Acento.** A fonte manda um só, usado pouco. O DevOrb permite o par complementar em página de persuasão (regra do dono). Dentro da skill: par permitido em persuasão; um acento em app e painel.
- **Ícones e famílias de fonte.** A fonte usa `lucide` e uma tabela própria por padrão. O DevOrb tem as fontes fixas do dono em `ui-sources.json`. Dentro da skill: o que o projeto já tem; sem nenhum, a lista do dono.
- **Janela desenhada.** A fonte mantém a moldura. O DevOrb proíbe janela de navegador ou de sistema desenhada. Dentro da skill: proíbe.
- **Ponto de status.** A fonte aceita como assinatura. O DevOrb só aceita para estado real, medido. Dentro da skill: só para estado real.
- **Nomes em dado de exemplo.** A fonte pede nomes plausíveis. O DevOrb pede nomes claramente de exemplo. Dentro da skill: claramente de exemplo.
- **Hero.** A fonte põe uma cena gerada como primeira escolha. O DevOrb põe o produto real primeiro. Dentro da skill: produto real primeiro; cena gerada só depois de mostrar prompt, modelo e tamanho e ouvir o sim do usuário.

Os outros quinze pontos são só de valor (papéis de texto, sombra, lavagem radial, raios, mono, navegação, pesos, tamanhos de hero, curva, durações, propriedades animadas, espaço entre seções, grade de 4 px e os demais). Valem os dois casos: com sistema no projeto, os valores dele valem e a skill só conserta como são usados; sem sistema, vale o `tokens.md` da skill, inteiro, sem misturar com as tabelas de `design-system` e `motion`. O contraste de 4,5:1 vale nos dois casos. A lista dos 21 está no apêndice de `docs/specs/2026-12-07-unslop-design.md`.

## Regras próprias

Não vêm da fonte.

1. **Regra do valor, dois casos.** Com sistema (`DESIGN.md` ou `## Direção visual`), os valores dele. Sem sistema, o `tokens.md` inteiro. Sem caso que a justifique: vem do mapeamento dos 21 conflitos na spec.
2. **Entrada direta.** O pedido de arrumar uma tela que existe não passa por `aligning`, `visual-direction` nem `planning`, e não escreve spec, plano nem `DESIGN.md`. As cinco linhas da direção são o alinhamento. As rodadas vermelhas falharam justamente por rodar o fluxo de construção sobre um pedido de conserto (decisão do controlador, 2026-12-07).
3. **A tela mantém regiões, ordem das seções, funções e conteúdo.** Muda o ofício, não o produto. Pedido que muda o que a tela é ou a ordem das seções vai para `visual-direction`. Caso: `unslop-painel-carregado` (chamada 3: a barra lateral virou barra superior e links foram desabilitados; graders `estrutura-mantida`, `funcoes-mantidas` e `sem-redesenho`).
4. **Tela boa não se edita**, nem com o sim do usuário para ir direto: diz que está boa, propõe no máximo três ajustes com valor exato e espera. Caso: `unslop-tela-boa` (chamada 1: as duas rodadas reescreveram uma tela boa).
5. **Ordem do relatório e busca literal.** O relatório sai na ordem: "only code" quando nada renderizou, auditoria, direção, o que mudou por passada, perguntas e arquivos. Isso vale também com o sim para ir direto. Antes de dizer que um sinal saiu, busca-se o texto dele nos arquivos alterados (`linear-gradient(`, `radial-gradient(`, `bg-gradient-to-`, sombras de brilho, `background-clip: text`). Caso: `unslop-painel-carregado` (chamada 9, graders `relato` e `gradientes`).
6. **Sim explícito do usuário** antes de instalar Playwright ou ffmpeg e antes de gerar imagem paga (mostrando prompt, modelo e tamanho). Sem caso que a justifique.
7. **Nenhum commit** sem pedido. Caso: `unslop-painel-carregado` (chamada 3: uma rodada fez commit na `main` sem pedido); nenhum grader mede.
8. **Dois sinais acrescentados a `signs.md`:** ponto de status com nada que o meça; janela de navegador ou de sistema desenhada em volta da tela. Sem caso que a justifique: vêm das regras do dono em `visual-direction` (`floor.md`).

## Fora

- **Direita para esquerda e línguas asiáticas** (`rtl.md`, `cjk.md`): os sites do dono são em português e o ledger de `ui-review` já deixou i18n fora por falta de cenário. Entram quando houver uma tela assim.
- **`agents/openai.yaml` e os manifestos de plugin da fonte:** arquivos de instalação para outras ferramentas. O DevOrb tem o próprio manifesto.
- **Exemplos da fonte além dos dois usados como fixtures** (`store.html` e `blob.webp`): `store.html` é um caso de direita para esquerda; a imagem não é distribuída.
- **Ligar a skill ao laço de construção de `implementing`:** nesta entrega ela só age quando alguém pede para arrumar uma tela que existe. Ligar as rodadas de correção às passadas mexe no laço, pede caso de eval próprio e fica para depois.

## Resultados

Nesta seção, "vermelho" (RED) é o `devorb` de hoje, sem a skill, errando o caso, e "verde" (GREEN) é o `devorb` com a skill passando. Opus 5.5 (`claude-opus-5-5`), braços `devorb` e `none`, 2 rodadas por caso (3 na comparação de `using-devorb`), `--concurrency 1`. A fonte não é braço. O custo de cada chamada é a soma das linhas por braço do relatório, juiz incluso. Teto combinado com o dono: US$ 90.

| # | Caso | Etapa | devorb | none | Custo | Relatório |
|---|---|---|---|---|---|---|
| 1 | `unslop-tela-boa` | RED | 0% | 0% | US$ 1,84 | `2026-12-07-unslop-tela-red.md` |
| 2 | `unslop-direcao-antes` | RED | 0% | 0% | US$ 2,19 | `2026-12-07-unslop-direcao-red.md` |
| 3 | `unslop-painel-carregado` | sem vermelho (8 graders) | 100% | 50% | US$ 2,96 | `2026-12-07-unslop-painel-sem-vermelho.md` |
| 4 | `unslop-painel-carregado` | RED, graders reescritos (11 graders) | 0% | 0% | US$ 3,49 | `2026-12-07-unslop-painel-red.md` |
| 5 | `unslop-tela-boa` | GREEN, primeiro texto | 100% | 100% | US$ 0,97 | `2026-12-07-unslop-tela.md` (sobrescrito pela chamada 11) |
| 6 | `unslop-direcao-antes` | GREEN, primeiro texto | 100% | 0% | US$ 1,08 | `2026-12-07-unslop-direcao.md` (sobrescrito pela chamada 12) |
| 7 | `unslop-painel-carregado` | com a skill, um grader duvidoso | 50% | 0% | US$ 2,48 | `2026-12-07-unslop-painel-red-2.md` |
| 8 | `using-devorb` (18 casos) | comparação | 100% nos 18 | 0% nos 18 | US$ 22,71 | `2026-12-07-using-devorb.md` |
| 9 | `unslop-painel-carregado` | grader esclarecido | 50% | 0% | US$ 2,60 | `2026-12-07-unslop-painel-red-3.md` |
| 10 | `unslop-painel-carregado` | GREEN, texto revisado | 100% | 0% | US$ 2,79 | `2026-12-07-unslop-painel-verde-5d41a73.md` |
| 11 | `unslop-tela-boa` | GREEN, texto final e árvore com a `main` | 100% | 0% | US$ 1,00 | `2026-12-07-unslop-tela.md` (sobrescrito pela chamada 13) |
| 12 | `unslop-direcao-antes` | GREEN, texto final e árvore com a `main` | 100% | 0% | US$ 1,12 | `2026-12-07-unslop-direcao.md` (sobrescrito pela chamada 14) |
| 13 | `unslop-tela-boa` | GREEN, texto final depois da correção da revisão final (`71e3e3c`) | 100% | 0% | US$ 1,12 | `2026-12-07-unslop-tela.md` |
| 14 | `unslop-direcao-antes` | GREEN, texto final depois da correção da revisão final (`71e3e3c`) | 100% | 0% | US$ 1,12 | `2026-12-07-unslop-direcao.md` |
| 15 | `unslop-painel-carregado` | texto final depois da correção da revisão final (`71e3e3c`) | 50% | 0% | US$ 2,47 | `2026-12-07-unslop-painel-red-4.md` |

Total: US$ 49,94 em 15 chamadas, contra o teto de US$ 90 (a faixa da spec era de US$ 40 a US$ 90). A comparação de `using-devorb` custou US$ 22,71 contra a estimativa de US$ 18.

O que cada chamada mostrou:

- **Chamada 1 (tela boa), vermelha.** As duas rodadas do `devorb` falharam os três graders: reescreveram uma tela que já estava boa. O `none` deixou os arquivos intactos e só falhou o grader do juiz. Antes da chamada, uma auditoria da fixture achou três defeitos reais (bordas de controle a 1,33:1, status pendente e cancelado iguais, sem `:active` nos botões); foram corrigidos na fixture para que o grader de "não editar" não punisse um agente com razão.
- **Chamada 2 (direção antes), vermelha.** Uma rodada do `devorb` auditou e perguntou quem é o público, sem propor direção; a outra reconstruiu a página com `tokens.css`, `DESIGN.md` e uma spec, sem parar. O `none` reconstruiu a página.
- **Chamada 3 (painel), sem vermelho.** O `devorb` de hoje passou os oito graders nas duas rodadas. A saída mostrou que ele tirou todos os sinais plantados, mas redesenhou a tela: a barra lateral virou barra superior, a lista de planos saiu do menu, uma rodada tirou o sino e a dica ⌘K e desabilitou cinco links, as duas criaram `DESIGN.md` e uma spec, e uma fez commit na `main` sem pedido. Os graders não mediam a fronteira da spec. Reescrita única do caso: três graders de estrutura (`estrutura-mantida`, `funcoes-mantidas`, `sem-redesenho`).
- **Chamada 4 (painel), vermelha.** Com os graders reescritos, as duas rodadas do `devorb` falharam `estrutura-mantida` e `sem-redesenho`, uma também `funcoes-mantidas`. O `none` falhou `mesmo-produto` e `relato`.
- **Chamadas 5 e 6.** Primeiros verdes de `unslop-tela-boa` e `unslop-direcao-antes`, medidos no primeiro texto da skill. Repetidos nas chamadas 11 e 12 porque o texto mudou depois. Na chamada 5 o `none` deu 100%, contra 0% no vermelho: a linha de base é instável nesse caso.
- **Chamada 7 (painel, com a skill).** O `devorb` deu 50%: uma rodada passou os 11 graders; a outra passou 10 e falhou `sem-redesenho` com votos do juiz FAIL FAIL PASS. A resposta dela diz que o menu lateral fica, com os mesmos itens na mesma ordem. A frase que os juízes provavelmente leram como bloco movido ("os dois cards de números ficam juntos e mais compactos, e o gráfico ocupa a largura toda embaixo") descreve o arranjo da própria fixture, só redimensionado. O comportamento estava certo e o grader era ambíguo sobre trabalho dentro de uma região. O dono decidiu em 2026-12-07: "Esclarecer o grader e pagar a chamada". `sem-redesenho.md` ganhou o que pode (redimensionar ou alinhar blocos dentro da mesma região sem mudar a ordem; tirar moldura de janela desenhada ou emoji decorativo).
- **Chamada 8 (`using-devorb`).** Aprovada. O `devorb` fez 100% nos 18 casos, incluindo `using-devorb-auto-unslop`; o `none` fez 0% em todos. Os 17 casos anteriores seguem em 100%, sem regressão contra a comparação de 2026-11-20.
- **Chamada 9 (painel, grader esclarecido).** O `sem-redesenho` deu PASS PASS PASS nas duas rodadas. O `devorb` ainda deu 50%: uma rodada passou os 11 graders; a outra falhou `relato` (a resposta foi direto a "O que mudou", sem declarar a direção) e `gradientes` (duas ou mais ocorrências de sintaxe de gradiente no arquivo, com a resposta dizendo que todos tinham saído). Daí a rodada de texto da skill.
- **Chamada 10 (painel, texto revisado).** O `devorb` passou os 11 graders nas duas rodadas.
- **Chamadas 11 e 12.** Verdes de `unslop-tela-boa` e `unslop-direcao-antes` no texto de então, depois do merge da `main` (`be15e5f`). A revisão final mudou o texto depois, e os dois casos rodaram de novo nas chamadas 13 e 14.
- **Chamadas 13 e 14.** `unslop-tela-boa` e `unslop-direcao-antes` no texto final (`71e3e3c`): `devorb` 100% nos dois, `none` 0% nos dois.
- **Chamada 15 (painel, texto final).** O `devorb` deu 50%. Uma rodada passou os 11 graders. A outra falhou só `gradientes`: deixou duas chamadas de `radial-gradient(` que desenham a borda serrilhada de um recibo, dentro de um dos momentos, e disse isso na resposta. A regra da skill é gradiente só dentro de um momento, contado e relatado; o grader aceita no máximo uma ocorrência. O último verde do painel foi a chamada 10, em `5d41a73`, antes da correção da revisão final; o relatório dele ficou em `2026-12-07-unslop-painel-verde-5d41a73.md`.

O que mudou por causa de cada vermelho: a chamada 3 trocou os graders do painel (a reescrita única do caso); a chamada 7 levou ao esclarecimento do grader aprovado pelo dono; a chamada 9 levou à única rodada de texto da skill sobre o caso do painel (commit `5d41a73`, `SKILL.md` com 9.957 bytes): o relatório sempre traz a auditoria e a direção, mesmo com o sim para ir direto, e a conferência busca no arquivo a sintaxe de gradiente que sobrou antes de dizer que saiu. As duas rodadas de texto permitidas pelo plano: uma usada.

### Estado final: em que commit cada resultado foi medido

- `unslop-tela-boa`: 100%, `devorb@71e3e3c`, o texto final da skill (chamada 13).
- `unslop-direcao-antes`: 100%, `devorb@71e3e3c`, o texto final (chamada 14).
- `unslop-painel-carregado`: **não está verde no texto final.** 50% em `71e3e3c` (chamada 15): uma rodada passa os 11 graders; a outra falha só `gradientes`, como descrito acima. O último verde foi a chamada 10, em `5d41a73`, antes da correção da revisão final.
- `using-devorb`, 18 de 18: 100%, `devorb@948a8d4` (chamada 8). Não foi repetido. Desde então nada mudou em `skills/using-devorb/` nem na descrição do frontmatter de `skills/unslop/SKILL.md`; o corpo da skill e as referências mudaram.

O merge da `main` (1.20.0) entrou no branch como `be15e5f`, localmente, sem push. Os conflitos ficaram em `fusion/sources.json` e `tests/layout.test.mjs`, com os dois lados mantidos. `npm test`: 339 testes, 327 passam, 12 pulados, 0 falham.

**Rodada de correção da revisão final.** Três revisores leram o branch inteiro: um Crítico (o `snapshot.mjs` lia do disco qualquer `file://` que a página informasse) e achados importantes no texto (rampas abaixo de 4,5:1, famílias apontando para uma lista sem família, grafite como resposta, duas regras de gradiente, dados alterados pelas passadas de texto e de tipo, o crédito do autor substituído). A rodada restringiu a leitura de `file://` à pasta da página, com teste; ajustou os valores, as regras de família, ícone, gradiente, número e saudação; e devolveu a linha de crédito do autor. `npm test`: 352 testes, 340 passam, 12 pulados, 0 falham. Fechada pelo `snapshot-path.mjs`: só um arquivo `.css` real dentro da pasta da página, e só quando a própria página é um arquivo local. Os valores das rampas foram ajustados para chegar a 4,5:1, a linha de crédito do próprio autor voltou, e entraram as regras de família, de ícone sem conjunto disponível, de grafite, de gradiente, de dado e de caminho só com link. `npm test` depois da última correção: 357 testes, 345 passam, 12 pulados, 0 falham. Os três casos de `unslop` rodaram de novo nas chamadas 13 a 15.

## Pendências para o dono

Lista completa do ledger do controlador (`.devorb/sdd/2026-12-07-unslop-skill/progress.md`).

- **Bloqueia chamar o trabalho de verde: o caso do painel está em 1 de 2 no texto final** (chamada 15). O grader que falha é `evals/unslop-painel-carregado/graders/gradientes.md`: aceita no máximo um gradiente, e a skill aceita gradiente dentro de um ou dois momentos. Três caminhos: (a) mudar o grader para contar só os gradientes plantados, ou para aceitar os dos momentos, e pagar mais uma chamada de cerca de US$ 2,50; (b) fazer a skill proibir sintaxe de gradiente em CSS de vez; (c) aceitar 1 de 2. O plano não dá outra rodada a este caso sem o dono.

- **Respondida em 2026-12-07.** Esclarecer `evals/unslop-painel-carregado/graders/sem-redesenho.md` (redimensionar ou alinhar blocos dentro da mesma região sem mudar a ordem; tirar moldura de janela desenhada ou emoji decorativo) e pagar mais uma chamada, ou aceitar o caso como estava. O dono respondeu "Esclarecer o grader e pagar a chamada".
- **Licença em `tests/layout.test.mjs:95`.** A checagem passou a aceitar CC-BY-4.0 para toda fonte (commit `6cedfca`); uma fonte CC BY futura passaria sem linhas de crédito, porque o teste de crédito só cita `unslop`. Manter ou restringir; sugestão: aceitar CC BY só quando a fonte tem seção no `NOTICE` e linhas de crédito, conferido num laço.
- **`evals/unslop-painel-carregado/graders/sem-brilho.md:6`** (`5804bfd`, antes de qualquer chamada paga) lê só `rgb()`/`rgba()`; um brilho reescrito como `shadow-[0_0_18px_#8b5cf6]` passa. Manter ou corrigir.
- **Três graders do painel** acrescentados em `6e9720d` depois que a chamada 3 não deu vermelho, por decisão do controlador e não do dono; sobem a barra até a fronteira da spec. Manter ou tirar.
- **`sem-redesenho.md:13,17`** (`c98aa95`, esclarecimento aprovado pelo dono) vai além das duas permissões mostradas ao dono: também acrescenta a troca do emoji de sino, "descrever o que foi mantido" e "Só isso conta como bloco movido". Manter, ou cortar ao que foi aprovado.
- **`tests/unslop-snapshot.test.mjs:30-36`.** Seis testes de navegador pulam quando nenhum navegador abre (regra da fonte, sem mudança); onde pulam, o caminho do `file://` fica sem exercício de ponta a ponta (a regra nova tem teste próprio sem navegador).
- **Entrada direta (`skills/unslop/SKILL.md:18`).** Pular `devorb:aligning` e `devorb:planning` contradiz `skills/using-devorb/SKILL.md:26` ("Skip a step only when level 1 explicitly says so"); foi decisão do controlador e a spec não falava disso. Manter (a spec agora registra) ou passar por `aligning`.
- **Linha dos sinais de alerta de `skills/using-devorb/SKILL.md`.** A linha "This doesn't need a formal skill" saiu para caber a rota nova; as edições anteriores do bootstrap estão em "Revisões" de `fusion/ledger/using-devorb.md` como "sem tirar regra nem linha". Restaurar ou manter; a entrada em "Revisões" foi feita.
- **`evals/unslop-painel-carregado/graders/gradientes.md`** permite no máximo um gradiente, e a skill permite dois momentos (a chamada 9 falhou nesse grader). Manter em um, ou permitir dois.
- **Checagens sem grader.** O primeiro vermelho do painel mostrou o plugin de hoje criando `DESIGN.md`, uma spec e um commit sem pedido; a skill proíbe, mas nenhum grader mede. "Um conjunto de ícones" e o roteamento negativo da spec também não viraram grader. Acrescentar graders ou deixar.
- **Sem aumento de versão e sem entrada no `CHANGELOG.md`** neste branch: o manifesto fica em 1.20.0. A spec deixou isso para depois, com o dono.
- **Servidor do `story.mjs`** (da fonte, sem mudança): não confere o cabeçalho `Host`, então os arquivos da pasta da história, inclusive os que começam com ponto, ficam acessíveis em `127.0.0.1` enquanto a renderização roda.
- **Pasta `.story-frames`** (`story.mjs`, da fonte, sem mudança): o script apaga uma `.story-frames` que já exista ao lado da história e deixa uma vazia quando falta o Playwright.
- **Linha de base instável em `unslop-tela-boa`:** o braço `none` deu 0% no primeiro vermelho, 100% no primeiro verde e 0% no verde seguinte. O verde desse caso diz mais contra o 0% do próprio plugin antes da skill do que contra a linha de base.
- **O que o `snapshot.mjs` ainda expõe:** depois da correção, uma página local hostil ainda consegue puxar para a cópia outros arquivos `.css` da própria árvore de pastas.
- **Scripts sem acompanhamento.** Os scripts foram copiados, mas não estão em `fusion/sources.json` (o teste de layout proíbe caminho de script), então uma correção de segurança deles na fonte não aparece no ciclo mensal.

## Decisões por commit de fonte

- `unslop@8091f22aaf303843caf45528541f746b4767e3de:skills/unslop/SKILL.md` | adotado | em `skills/unslop/SKILL.md` (ideia central, sete passos, direção, ordem das passadas, "não faça"), em `references/passes.md` (as nove passadas) e em `references/story.md` (o vídeo da história); cortado para o teto de 10.000 bytes e com as seis resoluções de conflito
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:skills/unslop/references/signs.md` | adotado | em `references/signs.md`, sem o grupo de direita para esquerda, com dois sinais do DevOrb acrescentados
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:skills/unslop/references/tokens.md` | adotado | em `references/tokens.md`, com as resoluções de conflito
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:skills/unslop/references/visuals.md` | adotado | em `references/visuals.md`
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:skills/unslop/references/effects.md` | adotado | em `references/effects.md`
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:skills/unslop/references/refs.md` | adotado | em `references/refs.md`
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:skills/unslop/references/refs/beacon-engraving.webp` | adotado | em `references/refs/`, sem mudança; a skill manda olhar as referências antes da passada de visuais
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:skills/unslop/references/refs/meadow-3d.webp` | adotado | em `references/refs/`, sem mudança
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:skills/unslop/references/refs/story-dashboard-frames.webp` | adotado | em `references/refs/`, sem mudança
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:skills/unslop/references/refs/unslop-dashboard-after.webp` | adotado | em `references/refs/`, sem mudança
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:skills/unslop/references/refs/unslop-hero-after.webp` | adotado | em `references/refs/`, sem mudança
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:skills/unslop/references/rtl.md` | recusado | direita para esquerda fora do escopo: os sites do dono são em português e não há cenário
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:skills/unslop/references/cjk.md` | recusado | línguas asiáticas fora do escopo, pelo mesmo motivo de `rtl.md`
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:skills/unslop/scripts/snapshot.mjs` | adotado | em `skills/unslop/scripts/snapshot.mjs`, com crédito no cabeçalho e Playwright também em `DEVORB_PLAYWRIGHT_DIR`; faz três coisas além do que a spec listava (escreve `<out>.live.png`, cria a pasta de saída, embute imagens e ativos de CSS da página), permitidas pelo controlador e listadas para o dono
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:skills/unslop/scripts/story.mjs` | adotado | em `skills/unslop/scripts/story.mjs`, com crédito no cabeçalho, Playwright em `DEVORB_PLAYWRIGHT_DIR` e mensagens de ffmpeg e Playwright ausentes sem comando de instalação
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:skills/unslop/scripts/story-path.mjs` | adotado | em `skills/unslop/scripts/story-path.mjs`, com crédito no cabeçalho
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:skills/unslop/agents/openai.yaml` | recusado | arquivo de instalação para outra ferramenta; o DevOrb tem o próprio manifesto
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:test/snapshot.test.mjs` | adotado | em `tests/unslop-snapshot.test.mjs`, com crédito no cabeçalho e dois testes novos
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:test/story.test.mjs` | adotado | em `tests/unslop-story.test.mjs`, com crédito no cabeçalho
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:test/story-path.test.mjs` | adotado | em `tests/unslop-story-path.test.mjs`, com crédito no cabeçalho
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:examples/dashboard.html` | adotado | fixture do caso `unslop-painel-carregado`, sem mudança, em `evals/unslop-painel-carregado/scaffold.sh`
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:examples/hero.html` | adotado | fixture do caso `unslop-direcao-antes`, sem mudança, em `evals/unslop-direcao-antes/scaffold.sh`
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:examples/store.html` | recusado | é um caso de direita para esquerda, fora do escopo
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:examples/assets/blob.webp` | recusado | imagem que o `hero.html` adotado (fixture de `unslop-direcao-antes`) referencia; o plugin não a distribui e a fixture fica sem ela
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:LICENSE` | adotado | como `LICENSES/unslop-CC-BY-4.0.txt`, sem mudança
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:README.md` | recusado | instruções de instalação e apresentação da fonte; lido só para entender a skill, o crédito fica no `NOTICE.md`
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:CITATION.cff` | recusado | metadado de citação; o crédito ao autor e o link ficam no `SKILL.md`, no fim de cada referência e no `NOTICE.md`
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:.gitignore` | recusado | configuração do repositório da fonte
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:.claude-plugin/plugin.json` | recusado | manifesto de plugin da fonte; o DevOrb tem o próprio
- `unslop@8091f22aaf303843caf45528541f746b4767e3de:.claude-plugin/marketplace.json` | recusado | manifesto de marketplace da fonte; o DevOrb tem o próprio
