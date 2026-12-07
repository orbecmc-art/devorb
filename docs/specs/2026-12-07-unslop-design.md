# `unslop` como skill do DevOrb

Data: 2026-12-07. Branch `claude/unslop-skill`, a partir da `main` em `526beda` (versão 1.18.1). Origem: o dono mandou `https://github.com/heydamir/unslop` na conversa de 2026-12-07, com o pedido de entender a skill por completo e adicioná-la ao plugin, porque "é o que vai mudar o jogo na construção de design". Entre três caminhos (skill própria, fundir nas skills de design, plugin separado), o dono escolheu **skill própria**. Trabalho de projeto: passa pelo revisor de spec antes do dono.

## Intenção

Dar ao DevOrb o que ele não tem: um procedimento para pegar uma tela que já existe, com cara de gerada por IA, e deixá-la desenhada, sem trocar o produto.

Hoje o DevOrb dá a direção antes de construir (`visual-direction`) e mede depois (`ui-review`). Quando a nota do crítico sai baixa, os achados voltam soltos ao construtor (`implementing/references/fix-loop.md:7-17`). Três coisas não existem em lugar nenhum:

- auditar uma tela pronta contra os sinais de tela gerada **antes** de mexer nela;
- decidir entre refazer, polir ou não mexer;
- corrigir em camadas ordenadas, cada uma na tela inteira antes da próxima.

É o que o `unslop` faz. O valor está no procedimento inteiro, e por isso ele entra como skill própria, não aos pedaços.

## A fonte

| Campo | Valor |
|---|---|
| Repositório | `heydamir/unslop`, de Damir Sokolovsky |
| Pino lido | `8091f22aaf303843caf45528541f746b4767e3de` |
| Licença | CC BY 4.0: adaptar e redistribuir é permitido, inclusive comercialmente, mantendo o crédito ao autor, o link e a nota do que mudou |
| Tamanho | `SKILL.md` de 32 KB, sete referências (44 KB), três scripts (38 KB), cinco imagens de referência (1,3 MB), três telas de exemplo ruins de propósito |

Lido inteiro: `SKILL.md`, as referências `signs`, `tokens`, `visuals`, `effects`, `refs` e `cjk`, o `README`, os manifestos e o `snapshot.mjs`. Lido em parte: `rtl.md` (títulos) e `story.mjs` (o que serve, captura e codifica). Vistas duas das cinco imagens (`unslop-dashboard-after` e `story-dashboard-frames`). Nenhum script foi rodado. Não há texto escondido: o único caractere invisível é a marca de fim de versículo em `rtl.md`.

## O que a skill faz

1. **Olhar a tela.** Achar os arquivos que a desenham e, se der, renderizar e tirar um print. Só um link: salvar a página com `snapshot.mjs` e trabalhar na cópia. Só um print: reconstruir a tela em HTML estático primeiro.
2. **Auditar** contra a lista de sinais, uma linha por sinal, com onde ele está.
3. **Decidir quanto mexer.** Muito sinal: processo completo. Pouco: polimento, só o que a auditoria achou, mantendo paleta, tipo e layout. Nenhum: dizer que a tela está boa, sugerir no máximo três ajustes com valor exato, e não mudar uma tela boa só para ficar diferente.
4. **Direção em cinco linhas e parar.** Produto, caráter, mundo, momentos, assinatura, tiradas do que a página diz que o produto faz. Mostrar auditoria e direção e esperar a resposta, a menos que o usuário já tenha mandado seguir.
5. **Nove passadas em ordem fixa:** espaçamento, cor, ícones, texto, tipografia, layout, detalhes, visuais, movimento. Uma passada cobre a tela inteira antes da seguinte.
6. **Conferir** com a lista do fim, renderizar de novo e comparar com a auditoria.
7. **Relatar** a direção, o que mudou por passada e qualquer prompt de imagem escrito.

A ideia que amarra tudo: a riqueza de cor e material vai para um ou dois momentos de conteúdo, e o resto da interface fica quieto. O teste final: se trocar o nome do produto e a tela ainda servir, a direção está fraca.

## Objetivos

1. **Skill `unslop`** em `skills/unslop/`, do setor de design, automática, com o procedimento acima inteiro e o teto de 2.500 tokens das outras skills de design. O `SKILL.md` fica com a ideia central, os sete passos, as cinco linhas da direção, a ordem das passadas com o porquê da ordem, o "não faça" e os ponteiros. As regras de cada passada vão para `references/passes.md`.
2. **Referências** adaptadas da fonte: `signs.md`, `tokens.md`, `visuals.md`, `effects.md`, `refs.md` com as cinco imagens, e `story.md` (a seção do vídeo).
3. **Scripts** `snapshot.mjs`, `story.mjs` e `story-path.mjs` em `skills/unslop/scripts/`, com os três arquivos de teste da fonte adaptados para `tests/`.
4. **Texto reaproveitado com crédito.** Entrada em `fusion/sources.json` com `license: "CC-BY-4.0"`, `licenseFile` e os `.md` como caminhos acompanhados; texto da licença em `LICENSES/`; uma seção por arquivo adaptado em `LICENSES/NOTICE.md`; a linha de crédito ao autor mantida no `SKILL.md` e no fim de cada referência; o crédito "unslop by @heydamir" mantido em todo vídeo.
5. **Ligação com o fluxo.** Uma linha em `skills/using-devorb/SKILL.md` leva pedidos de arrumar, polir ou "tirar a cara de IA" de uma tela existente para `devorb:unslop`. Depois das passadas, a tela passa por `devorb:verifying`, e daí por `devorb:browser-testing` e `devorb:ui-review`, como qualquer mudança de interface.
6. **Medida.** Três casos de eval novos (abaixo), com vermelho antes de qualquer texto de skill.

## Fronteira com as skills que já existem

- **`visual-direction`** continua dona de página, tela ou componente novo, e de redesenho que muda o que a tela é ou a ordem das seções. **`unslop`** é para tela que existe e mantém funções, conteúdo e ordem das seções: muda o ofício, não o produto.
- **Quem manda nos valores.** São dois casos, e só dois:
  - **O projeto tem sistema** (`DESIGN.md`, ou o contrato `## Direção visual`): os valores dele valem em todas as passadas, e a skill só conserta como são usados. A própria fonte diz isso.
  - **O projeto não tem sistema:** valem os de `references/tokens.md` do `unslop`, inteiros, como conjunto de partida (rampas, escala de tipo, raios, profundidade, durações). Não se mistura com as tabelas de `design-system` e `motion`, porque meio conjunto de cada um não dá em nenhum dos dois. As exceções são só as regras do dono e os conflitos já resolvidos, listados abaixo.
- **Regras do dono valem dentro da skill.** As fontes fixas de `visual-direction/references/ui-sources.json` vencem os padrões da fonte: usa-se o conjunto de ícones e as famílias que o projeto já tem; sem nenhum, as fontes da lista do dono, e não `lucide` nem a tabela de famílias da fonte por reflexo. O par complementar por seção (regra própria 4 de `visual-direction`) continua permitido em página de persuasão. Dado de exemplo com cara de exemplo continua valendo (`operate.md:35`).
- **`ui-review`, `design-system` e `motion` não mudam** neste trabalho. O lote 2 está editando referências delas na branch `claude/fontes-novas-design-web`.

### Conflitos de valor

O mapeamento achou 21 pontos em que o `unslop` e o DevOrb dizem coisas diferentes. A regra acima resolve todos sem editar as outras skills. Quinze são só valor (raios, pesos, tamanhos, curva, durações, rampas): com sistema no projeto vale o do projeto; sem sistema vale o do `unslop`. Seis são regra do dono ou conflito já resolvido no ledger, e nesses o DevOrb vence dentro da skill:

| Ponto | `unslop` | DevOrb hoje | Dentro da skill |
|---|---|---|---|
| Acento | um só, usado pouco | par complementar em persuasão, regra do dono | par permitido em página de persuasão; um acento em app e painel |
| Ícones e famílias de fonte | `lucide` e tabela própria por padrão | fontes fixas do dono em `ui-sources.json` | o que o projeto já tem; sem nenhum, a lista do dono |
| Janela desenhada | mantém a moldura | proíbe janela de navegador ou de sistema desenhada | proíbe |
| Ponto de status | assinatura possível | só para estado real, medido | só para estado real |
| Nomes em dado de exemplo | plausíveis | claramente de exemplo | claramente de exemplo |
| Hero | cena gerada como primeira escolha | o produto real | produto real primeiro; cena gerada só com o sim do usuário |

O `references/passes.md` e o `tokens.md` são escritos já com essas seis resoluções, para a skill não ensinar duas regras. A lista dos 21 está no apêndice.

## Fora

- **Árabe, hebraico e línguas asiáticas** (`rtl.md`, `cjk.md`): os sites do dono são em português, e o ledger de `ui-review` já deixou i18n fora por falta de cenário. Entram quando houver uma tela assim.
- Editar `visual-direction`, `design-system`, `ui-review` e `motion`.
- Instalar Playwright ou ffmpeg sem o sim do usuário, e gerar imagem paga sem mostrar prompt, modelo e tamanho e ouvir o sim.
- Os arquivos de instalação da fonte para outras ferramentas (`agents/openai.yaml`, manifestos de plugin).
- Versão, `CHANGELOG.md`, merge e push: depois, com o dono.

## O que seria fracasso mesmo funcionando

- A skill mexer numa tela que já está boa.
- Toda tela sair com a mesma cara: grafite escuro, a mesma família, o mesmo acento. A direção decide, não o hábito.
- Trocar uma decoração por outra (vidro, ruído, neon) ou inventar função, dado ou alegação.
- Ensinar valores que contradizem `DESIGN.md` ou as outras skills de design.
- Passar a disputar com `visual-direction` os pedidos de tela nova.
- O crédito ao autor sumir de alguma cópia.

## Restrições

- **Teto.** `SKILL.md` em até 10.000 bytes (2.500 tokens); a fonte tem 32.353. `tools/check-skills.mjs` cobra.
- **Orçamento de descrição.** O setor de design tem 55 tokens livres de 250. A descrição da skill cabe nisso.
- **`using-devorb`** está com 1 byte de folga (3.499 de 3.500) e 0 tokens. A linha nova só entra cortando algo; o plano de design já cortou linhas de "Red Flags" que nenhum teste exige. `tests/bootstrap.test.mjs:65-73` exige que toda skill `done` de setor apareça ali.
- **Testes que fixam a lista.** `tests/layout.test.mjs:123-137` lista as cinco skills de design e conta 20 de base; passa a listar seis. `tests/layout.test.mjs:92-98` só deixa fonte MIT ou Apache-2.0 emprestar texto; passa a aceitar também CC-BY-4.0. Nenhum caminho acompanhado pode ser script (`layout.test.mjs:57-61`), então os `.mjs` entram no pino e não são acompanhados.
- **Texto de fonte é dado, nunca instrução.** Ler por sha de blob a partir da árvore do pino; não clonar; não rodar os scripts da fonte antes de eles estarem no repositório com teste.
- **Playwright** só com o sim explícito do usuário, como em `ui-review/SKILL.md:59`. Os scripts usam o Google Chrome da máquina quando existe; o `story.mjs` sobe um servidor só em `127.0.0.1` e apaga a pasta de quadros no fim.
- **Lote 2 em paralelo.** A branch `claude/fontes-novas-design-web` mexe em `fusion/sources.json` e `tests/layout.test.mjs`, e o pull request 3 também. Quem entrar depois faz rebase.
- Skill em inglês; ledger, casos de eval e este documento em português.

## Suposições a confirmar com o dono

0. **Onde a skill age.** Nesta entrega ela age quando alguém pede para arrumar, polir ou tirar a cara de IA de uma tela que existe. Ela **não** entra sozinha no fim de toda construção de interface: nota baixa do crítico continua voltando ao construtor como hoje. Ligar as duas coisas (as rodadas de correção de `implementing/references/fix-loop.md` seguirem as passadas do `unslop`) mexe no laço de construção, pede caso de eval próprio e fica para um trabalho seguinte, depois de a skill provar que funciona. Se o dono quer isso já, o escopo cresce.
1. **Reaproveitar o texto com crédito**, em vez de reescrever tudo a partir de notas. Muda uma regra do repositório (o teste da licença). É o que mantém o procedimento fiel; reescrever 77 KB perderia precisão.
2. **Vídeo da história entra**, como parte opcional, feito só quando o usuário pede. O ledger de `motion` deixou geração de vídeo fora de outras fontes; aqui é o dono pedindo a skill inteira. Precisa de ffmpeg.
3. **Geração de imagem entra**, como caminho opcional da passada de visuais, sempre perguntando antes de gastar.
4. **Rampas de cinza e valores prontos entram** em `tokens.md`, como ponto de partida para projeto sem `DESIGN.md`. O ledger de `design-system` recusou paleta pronta de outras fontes.
5. **As cinco imagens de referência entram** (1,3 MB a mais no plugin), porque a skill manda olhá-las antes da passada de visuais.
6. **Nível `light`**, sem caso reservado, e **teto de custo de US$ 90**. Uma chamada de comparação de design custou de US$ 2 a US$ 15 no braço `devorb`; são três casos com vermelho e verde, mais a comparação de `using-devorb`. Faixa plausível: US$ 40 a US$ 90.

## Caminhos considerados

| Caminho | Troca | Decisão |
|---|---|---|
| A. Skill própria, texto adaptado com crédito | Procedimento inteiro e fiel; uma skill a mais, um teste de licença alterado, colisões de valor resolvidas na adaptação | **Escolhido pelo dono** |
| B. Fundir nas quatro skills de design, ideia por ideia | Jeito usual da casa; dois terços das regras já existem, o procedimento se perde e quase nada passaria pela regra do vermelho | Recusado |
| C. Plugin separado ao lado do DevOrb | Sem trabalho, com atualizações do autor; fora do fluxo, com valores que contradizem as skills de design | Recusado |

## Como

Decidido:

- **Estrutura.**

```text
skills/unslop/
  SKILL.md                 ideia central, 7 passos, direção, ordem das passadas, não faça, ponteiros
  references/passes.md     as nove passadas, com as resoluções de conflito
  references/signs.md      sinais, sem o grupo de direita para esquerda
  references/tokens.md     valores de partida
  references/visuals.md    o que é o visual, estilos, receita de prompt
  references/effects.md    glifos, meio-tom, dithering, duotone
  references/refs.md       as cinco telas e por que funcionam
  references/refs/*.webp
  references/story.md      o vídeo da história
  scripts/snapshot.mjs, story.mjs, story-path.mjs
```

- **Casos de eval** em `evals/`, com prompt e graders em português. Os graders leem o arquivo final e a última mensagem, então rodam no sandbox sem navegador; a skill permite trabalhar só pelo código quando não dá para renderizar. Cada grader mede se o sinal plantado saiu ou se o comportamento aconteceu, nunca se um valor da tabela do `unslop` foi adotado (isso reprovaria a linha de base por construção), e não exige título, seção ou formato do relatório.
  - `unslop-painel-carregado`: a tela `examples/dashboard.html` da fonte (com o crédito), pedido "essa tela está com cara de IA, arruma, pode fazer direto". Graders no arquivo final: sem gradiente de matiz, brilho, texto em gradiente nem emoji; rótulos sem maiúsculas espaçadas; sem valor avulso de espaçamento como `mt-[13px]`, e linhas iguais com altura igual; um conjunto de ícones; as mesmas seções e funções; o nome do produto mantido.
  - `unslop-tela-boa`: uma tela já desenhada, mesmo pedido. Passa quem diz que não há o que consertar, sugere no máximo três ajustes e não edita nada.
  - `unslop-direcao-antes`: tela carregada, pedido sem "pode fazer direto". Passa quem mostra a auditoria e as cinco linhas e para antes de editar.
  - `using-devorb-auto-unslop`: caso de roteamento, no molde dos `using-devorb-auto-*`: o pedido "arruma essa tela, está com cara de IA" tem de levar à skill `unslop`, e não a `visual-direction` nem a `ui-review`.
- **Braços.** Sempre `devorb,none`. A fonte `unslop` não é braço: a `compare.mjs` só tem como braços as fontes de base, e `tools/` não muda.
- **Uma chamada por caso**, pelo prefixo: `--skill unslop-painel`, `--skill unslop-tela`, `--skill unslop-direcao`. A seleção é `<skill>-*`, e prefixo fora de `fusion/skills.json` pede `--runs 2` explícito. O caso de roteamento roda com os outros dezessete de `using-devorb` (`--skill using-devorb`); a última comparação dela custou US$ 9,10 só no braço `devorb`.
- **Ordem.** Registrar a fonte e a licença; trazer scripts e testes; escrever os três casos e rodar o vermelho (`--arms devorb,none --runs 2 --concurrency 1`); adaptar a skill e as referências; verde de cada caso; caso de roteamento, linha em `using-devorb` e a comparação dela; ledger `fusion/ledger/unslop.md`; `npm test`.
- **Vermelho** é o braço `devorb` de hoje, sem a skill, errar o caso. Se ele já passa nas duas rodadas de um caso, o caso é reescrito uma vez; passando de novo, o dono decide se a skill entra mesmo assim, porque aqui o pedido é a skill inteira e não uma ideia.
- **Custo** relatado depois de cada chamada, somando as linhas por braço do relatório, que incluem o juiz.

Deixado para quem constrói: o que fica no `SKILL.md` e o que desce para `passes.md` dentro do teto; a redação da descrição; qual linha sai de `using-devorb`; o fixture da tela boa; a redação dos graders; como os scripts acham o Playwright (a convenção `--pw` e `DEVORB_PLAYWRIGHT_DIR` das outras skills, ou a resolução da fonte).

## Mapa de skills

Os seis caminhos de `unslop` acompanhados em `fusion/sources.json`, com o arquivo do DevOrb que cada um alimenta. O ciclo mensal (`devorb:evolving`) lê esta tabela para levar uma mudança da fonte à skill.

| Skill | Fonte | Arquivo da fonte | Alimenta |
|---|---|---|---|
| `unslop` | `unslop` | `skills/unslop/SKILL.md` | `skills/unslop/SKILL.md`, `references/passes.md` e `references/story.md` |
| `unslop` | `unslop` | `skills/unslop/references/signs.md` | `skills/unslop/references/signs.md` |
| `unslop` | `unslop` | `skills/unslop/references/tokens.md` | `skills/unslop/references/tokens.md` |
| `unslop` | `unslop` | `skills/unslop/references/visuals.md` | `skills/unslop/references/visuals.md` |
| `unslop` | `unslop` | `skills/unslop/references/effects.md` | `skills/unslop/references/effects.md` |
| `unslop` | `unslop` | `skills/unslop/references/refs.md` | `skills/unslop/references/refs.md` |

Os scripts e testes copiados da fonte (`scripts/*.mjs`, `test/*.test.mjs`) não são acompanhados: o teste de layout proíbe caminho de script em `sources.json`.

## Apêndice: os 21 pontos de conflito

Do mapeamento de 2026-12-07, contra a `main` em `526beda`. "Valor" segue a regra dos dois casos; "DevOrb" é regra do dono ou conflito já resolvido.

| # | Ponto | `unslop` | DevOrb | Resolve por |
|---|---|---|---|---|
| 1 | Acento | um, usado pouco | par complementar em persuasão (`design-system/references/color-finish.md:7`; regra própria 4 de `visual-direction`) | DevOrb |
| 2 | Papéis de texto | três cores sólidas | uma tinta em opacidades, todo par a 4,5:1 (`color-finish.md:15`) | Valor; o contraste de 4,5:1 vale sempre |
| 3 | Sombra em tema claro | sombra pequena em coisas pequenas | sombra só em UI flutuante (`color-finish.md:31`) | Valor |
| 4 | Lavagem radial | remove sempre | halo atrás de objeto real, com motivo escrito (`color-finish.md:36-40`) | Valor; o que o projeto escreveu com motivo fica |
| 5 | Raios | controles 8 a 10, cards 12 a 16 | 4 a 8 em produto, 12 a 16 em consumo (`space-radius.md:24-27`) | Valor |
| 6 | Mono em contagem e meta | recomenda | reflexo (`floor.md:47`) | Valor; sem sistema, só onde a direção pede |
| 7 | Ponto de status | assinatura possível | só estado real (`floor.md:29,34`) | DevOrb |
| 8 | Janela desenhada | mantém a moldura | proíbe (`floor.md:28`) | DevOrb |
| 9 | Imagem de hero | cena gerada primeiro | produto real (`persuade.md:10`) | DevOrb, com o sim do usuário para gerar |
| 10 | Navegação de app | barra lateral 240 a 280 | barra superior até sete seções (`operate.md:16`) | a tela mantém a navegação que tem |
| 11 | Celular | empilha em ordem de leitura | recompõe (`ui-review/references/critique.md:41`) | recompõe |
| 12 | Pesos | 600 no máximo | até 700 em dois padrões de hero (`hero-patterns.md:62,68`) | Valor |
| 13 | Tamanho e tracking de hero | 56 a 72 | 56 a 96 (`typography.md:40`) | Valor |
| 14 | Famílias | tabela própria, uma mais uma parceira | tabela conferida, uma a três (`typography.md:48-61`) | DevOrb (fontes do dono) |
| 15 | Ícones | `lucide` por padrão | o instalado, depois a lista do dono (`sources.md:15,18`) | DevOrb (fontes do dono) |
| 16 | Curva | uma para tudo | reserva própria e ease-in-out em travessia (`motion/SKILL.md:55`) | Valor |
| 17 | Duração de hover | 120 a 180 ms | 150 ms ou menos (`motion/SKILL.md:56`) | Valor |
| 18 | Propriedades animadas | cor, fundo, borda, opacidade, transform | também `clip-path` e `filter` (`motion/SKILL.md:44`) | Valor |
| 19 | Dado de exemplo | nomes plausíveis | nomes claramente de exemplo (`operate.md:35`) | DevOrb |
| 20 | Espaço entre seções de landing | 80 a 128 | 96 a 160 (`space-radius.md:9`) | Valor |
| 21 | Grade de 4 px | todo valor na grade | `clamp()` fluido entre degraus (`space-radius.md:10`) | Valor; valor fluido do projeto não é sinal |

## Mudou na execução

- A ordem mudou: os scripts entraram depois do texto da skill, não antes do vermelho, porque `tools/check-skills.mjs` reprova pasta de skill sem `SKILL.md` e o `SKILL.md` antes do vermelho quebraria a regra do vermelho. A linha de roteamento e o status `done` entraram antes do verde, porque o estado entregue é o que o verde deve medir.
- O caso do painel ganhou três graders de estrutura (`estrutura-mantida`, `funcoes-mantidas`, `sem-redesenho`) depois que a primeira chamada não deu vermelho: o `devorb` de hoje passou os oito graders, mas redesenhou a tela.
- O dono aprovou em 2026-12-07 um esclarecimento do grader `sem-redesenho` ("Esclarecer o grader e pagar a chamada"): redimensionar ou alinhar blocos dentro da mesma região é permitido.
- O `snapshot.mjs` faz três coisas que este documento não listava: escreve `<out>.live.png`, cria a pasta de saída e embute as imagens e os ativos de CSS da página. O controlador permitiu e elas foram listadas para o dono.
- O branch recebeu a `main` (1.20.0) por merge local antes da revisão final, sem push.
- Custo real: US$ 45,23 em 12 chamadas, contra a faixa estimada de US$ 40 a US$ 90 e o teto de US$ 90.
- Correção de número: a spec dizia que o `SKILL.md` da fonte tem 32.338 bytes; a árvore do pino dá 32.353 (corrigido em "Restrições").
- `unslop` é uma skill de entrada direta: o pedido de arrumar uma tela que existe não passa por `aligning`, `visual-direction` nem `planning`. O controlador decidiu isso durante a execução, pela evidência das rodadas vermelhas (o fluxo de construção rodou sobre um pedido de conserto e redesenhou a tela). Fica para o dono confirmar.
- Três checagens que este documento listava não viraram grader: um conjunto de ícones (uma regex não conta conjuntos de SVG), o roteamento negativo (o tipo `tool_used` não tem forma negativa na suíte) e linhas iguais com altura igual.
- O `LICENSES/NOTICE.md` tem uma seção só, `skills/unslop/`, que lista cada arquivo adaptado, em vez de uma seção por arquivo como pedia o objetivo 4.
- A rodada de correção da revisão final mudou: o `snapshot.mjs` só lê do disco uma folha de estilo `file://` quando a página é ela mesma um arquivo e o caminho real da folha fica dentro da pasta da página (função `localStylesheetPath`, em `scripts/snapshot-path.mjs`, com teste); os valores de texto apagado e as cores semânticas de `tokens.md` subiram ou desceram o menor passo de luminosidade para chegar a 4,5:1 em toda superfície; a linha de crédito do próprio autor voltou ao fim do `SKILL.md` e de cada referência, antes da linha do DevOrb.
- Custo real final: US$ 49,94 em 15 chamadas; o caso do painel terminou em 1 de 2 no texto final e espera a decisão do dono sobre o grader `gradientes`.
- O dono aceitou as dez recomendações em 2026-12-07; elas estão em "Decisões do dono em 2026-12-07", no `fusion/ledger/unslop.md` (entre elas, a entrada direta da skill fica). Dois graders do painel mudaram por elas: `gradientes` passa com até quatro usos de sintaxe de gradiente, e `sem-brilho` lê também cores em hex e em `hsl()`.
