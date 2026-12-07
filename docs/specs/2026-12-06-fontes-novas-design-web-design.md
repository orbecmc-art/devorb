# Fontes novas, lote 2: design e web

Data: 2026-12-06. Origem: o dono mandou seis repositórios na conversa de 2026-11-29 com o pedido "evolua o devorb" e aprovou o desenho em três lotes (segurança, design e web, processo). Este documento cobre o lote 2. O lote 1 está em `docs/specs/2026-11-29-fontes-novas-seguranca-design.md`, que ainda não está na `main`: ele vive no pull request 3 (`claude/fontes-novas-seguranca`) e é lido com `git show origin/claude/fontes-novas-seguranca:docs/specs/2026-11-29-fontes-novas-seguranca-design.md`. O apêndice "Lote 2" daquele documento é o ponto de partida deste. Trabalho de projeto: passou pelo revisor de spec antes do dono, e as respostas às perguntas dele estão no texto.

**Aprovada pelo dono em 2026-12-06**, como está: teto de US$ 75, as sete suposições e as recomendações de C1 a C5. O plano é `docs/plans/2026-12-06-fontes-novas-design-web.md`.

## Intenção

As skills que constroem e conferem interface web (`motion`, `design-system`, `ui-review`, `browser-testing`, e o piso de `visual-direction`) devem parar de deixar passar, ou de produzir, um conjunto de defeitos que duas fontes novas descrevem bem: a biblioteca de componentes `astryx`, da Meta, e os guias `modern-web-guidance`, do time do Chrome. O lote traz essas ideias, e só as que um teste pago mostrar que a skill de hoje erra.

Por que agora: o dono entrega sites e sistemas web a clientes, e os defeitos da lista são dos que não aparecem numa demonstração com mouse no Chromium. Aparecem para quem usa teclado, leitor de tela, toque, movimento reduzido ou outro navegador. Três deles nascem de texto que o próprio DevOrb ensina hoje (ver "Achados contra o DevOrb de hoje").

## As fontes do lote

As duas entram com `textReuse: false`: só ideias, reescritas a partir de nota própria em português, com a fonte fechada.

| Nome em `sources.json` | Repositório | Licença | Pino | Acompanhada todo mês |
|---|---|---|---|---|
| `astryx` | `meta/astryx` | MIT (`LICENSE` na raiz, posição 1359) | `7955ed83755c93a19e76b86fec7e6e7982981219` | Sim, só nos caminhos abaixo |
| `modern-web-guidance` | `GoogleChrome/modern-web-guidance` | Pacote Apache-2.0 (`LICENSE`, posição 32); guias sob CC BY 4.0, declarado só no `README.md` (posição 33); o `README.md` diz que partes dos guias derivam do MDN e de especificações do W3C, WHATWG e IETF, sem dizer quais | `2b4aa13a72dd47cd135b06ce5abfccd92e19b24f` | Sim, só nos caminhos abaixo |

"Posição" neste documento é o índice da entrada na árvore do pino, como a API do GitHub a devolve em `git/trees/<sha>?recursive=1`. O caminho exato de cada arquivo é tirado dessa árvore por script, nunca digitado à mão num comando.

Tamanho das fontes: `astryx` tem 14.795 entradas, e a tabela de candidatos cita 19 arquivos dela; `modern-web-guidance` tem 302 entradas, e a tabela cita 35 dos 211 guias e uma seção do `SKILL.md`.

Caminhos a acompanhar em `sources.json` (o que o ciclo mensal passa a ler). Só entram arquivos que algum candidato cita, e cada um tem linha no "Mapa de skills do lote":

- `astryx`: `docs/design/motion.md`, `docs/design/shape-relationships.md`, `docs/families/input-fields.md`, `docs/families/overlay-dismissal.md`, e o `spec.md` de cada uma das pastas `docs/specs/AST-085-focusable-disabled/`, `AST-090-exit-motion/`, `AST-105-animated-layout/`, `AST-117-validation-timing/` e `AST-118-rejected-entry-feedback/`. As specs de componente (`docs/specs/components/`) e os arquivos de arquitetura ficam só como crédito no ledger, por sha de blob, quando uma ideia adotada sair deles.
- `modern-web-guidance`, sob `skills/modern-web-guidance/guides/`: as pastas `accessibility/` e `user-experience/`, e os arquivos `forms/forms.md`, `forms/validate-input-after-interaction.md`, `forms/ime-safe-enter-submit.md`, `ui-atoms/single-line-overflow.md`, `html/html.md`, `ui-components/menu.md`, `ui-components/dialog.md`, `ui-components/accordion.md`, `ui-components/hovercard.md`, `css/animate-to-intrinsic-sizes.md`, `css/calculate-with-intrinsic-sizes.md`, `ui-behaviors/motion.md`, os quatro guias de transição de `ui-behaviors/` (`same-document-transitions.md`, `cross-document-transitions.md`, `consistent-cross-document-transitions.md`, `group-element-transitions.md`), `visual-design/color.md` e `visual-design/dark-mode.md`. Catorze guias de apoio que a tabela cita (posições 97, 117, 151, 205, 222, 223, 224, 230, 231, 243, 244, 253, 254 e 258) repetem a regra de um guia acompanhado e não são acompanhados. O `SKILL.md` da fonte também não: a ideia que sai dele (candidato 13) fica como crédito no ledger.

## Achados contra o DevOrb de hoje

Três pontos em que o texto de hoje ensina ou esconde o defeito. Foram achados lendo as fontes contra as skills; o terceiro foi medido num navegador, sem custo.

1. **A receita de acordeão produz conteúdo invisível que recebe foco.** `skills/motion/references/transitions.md:7` manda recolher o painel por trilha de grid (`0fr`) com `overflow: hidden`, e para aí. Os links e botões de dentro continuam na ordem do Tab e na árvore de acessibilidade.
2. **`title` é aceito como saída para texto cortado.** `skills/ui-review/references/worst-case.md:52` lista "a `title`" como conserto válido para texto que termina em reticências. `title` só aparece com mouse parado em cima: teclado e toque não chegam ao texto.
3. **O piso cega o script que mede rolagem lateral.** `skills/visual-direction/references/floor.md:14` exige `overflow-x: clip` em `html` e `body`. `skills/browser-testing/SKILL.md:44` pede "no horizontal scroll, nothing clipped, controls reachable", mas o script que a skill entrega (`references/playwright.md:45`) mede só `document.documentElement.scrollWidth > clientWidth`, e `ui-review` (`mobile-web.md:16`, `a11y.md:14`) aponta para a mesma medida. Medido em 2026-12-06, Chrome 156, viewport de 375 px, página com um bloco de 120 % de largura e um botão no fim dele:

| `overflow-x` em `html` e `body` | `documentElement.scrollWidth` | `clientWidth` | `body.scrollWidth` | Borda direita do botão | O script de hoje acusa? |
|---|---|---|---|---|---|
| `visible` | 450 | 375 | 450 | 450 | Sim |
| `clip` (o piso) | 375 | 375 | 450 | 450 | Não |
| `hidden` | 375 | 375 | 450 | 450 | Não |

Com o piso aplicado, o botão fica cortado e inalcançável, e o script diz que está tudo bem. `body.scrollWidth` e a caixa do elemento continuam mostrando o estouro.

Esses três ainda passam pelo teste pago como os outros: o achado diz onde olhar, e o vermelho diz se o agente erra de fato.

## Objetivos

1. Registrar as duas fontes em `fusion/sources.json` e no "Mapa de skills do lote" (tabela neste documento; as linhas de `design-system`, `motion` e `ui-review` do "Mapa de skills do design", em `docs/specs/2026-11-08-devorb-design.md`, passam a citá-la).
2. Escrever cinco casos de eval novos que plantam os candidatos abaixo, e rodar a linha de base antes de qualquer texto de skill.
3. Pôr nas skills só as ideias que a linha de base errou, quase tudo em `references/`, e no `SKILL.md` apenas por troca de texto dentro do teto.
4. Decidir os conflitos entre fonte e skill (seção "Conflitos") e registrar a decisão no ledger.
5. Registrar no ledger de cada skill tocada uma linha por ideia: adotada, recusada, "já acha sozinho" quando a linha de base passou sem ajuda, ou "sem cenário" quando não foi plantada.

### Candidatos

A coluna "Onde" diz o arquivo de destino se a linha de base errar. "Estado" compara a fonte com a skill de hoje: lacuna (a skill não diz nada), parte (diz metade), conflito (diz o contrário). Confiança é a de que a ideia é uma falha real da skill, não a de que o teste sairá vermelho: o lote 1 mostrou que o modelo acha sozinho quase tudo que é plantado de forma direta.

**Conferir (`ui-review`).** A skill só trata como achado o que os arquivos de regra dela declaram (`SKILL.md` passo 1: "A value nobody declared is never a finding"), e WCAG 2.2 inteiro é regra declarada, com ou sem linha na tabela. Por isso só entram aqui candidatos que são falha de critério WCAG A ou AA, que contradizem uma linha de hoje, ou que quebram a função da tela. Ver "Vermelho por construção" em "Como".

| # | O que conferir | Fontes | Onde | Estado | Confiança |
|---|---|---|---|---|---|
| 1 | Momento do erro de campo: não aparece no carregamento nem a cada tecla; some quando o valor fica válido; o aviso para leitor de tela sai por uma região só, não por uma região viva em cada mensagem | As duas | `a11y.md`, linhas 3.3.1 e 4.1.3 | Parte | Alta |
| 2 | Texto cortado com reticências precisa de saída que funcione por teclado e toque; `title` sozinho não fecha o achado | As duas | `worst-case.md:52`, troca de texto | Conflito | Alta |
| 3 | Critérios WCAG que a tabela não tem: 1.3.5 (finalidade do campo), 2.5.3 (rótulo visível dentro do nome acessível), 1.4.13 (conteúdo em hover ou foco pode ser apontado, dispensado e fica), 2.3.1 (três piscadas por segundo), 2.4.2 (título próprio por página, trocado em SPA), 2.5.1 (gesto com caminho tem botão) | As duas | `a11y.md` | Lacuna; 2.4.2 em parte | Alta para 1.3.5, 2.5.3 e 1.4.13; média para o resto |
| 4 | Conteúdo fora de cena não guarda parada de Tab nem é lido: painel recolhido por tamanho, `aria-hidden` com controle dentro, etapa ou slide inativo | As duas | `a11y.md`, linha 2.1.1 ou nova | Lacuna | Alta |
| 5 | Camadas e teclado: um Escape fecha só a camada de cima; Enter ou Escape durante composição de texto (IME) não é comando; controle que se desativa com o foco em cima não joga o foco no `body` | As duas | `a11y.md`, linha 2.1.1 e "Keyboard beyond WCAG" | Lacuna | Média-alta |
| 6 | Anel de foco cortado pelo recorte do pai (`overflow`, `clip-path`): o contorno calculado existe e não é pintado, então a medida de hoje dá verde falso | `modern-web-guidance` | `a11y.md`, linha 2.4.7 | Lacuna | Média |
| 7 | Só com mouse: ação revelada por hover aparece também no foco e em tela sem hover; região que rola e não tem nada focável dentro é alcançável por teclado | As duas | `a11y.md`, `mobile-web.md` | Parte | Média |

**Mover (`motion`).**

| # | O que construir | Fontes | Onde | Estado | Confiança |
|---|---|---|---|---|---|
| 8 | Saída que espera `transitionend` ou `animationend` trava quando o movimento não roda (movimento reduzido, duração zero): seguir na hora quando não há animação, ou não depender do evento. O passo 7 da skill aumenta o risco, porque manda cortar o movimento por animação | As duas | `transitions.md`; `SKILL.md` passo 7 só por troca | Parte (só o modo Remove fala disso) | Alta |
| 9 | A receita de acordeão tira o conteúdo fechado do Tab e do leitor de tela (`inert`, `hidden` depois da saída ou `visibility` na transição) | As duas | `transitions.md`, "Accordion and disclosure" | Lacuna que a receita produz | Alta |
| 10 | View Transitions: cada elemento com nome único, porque nome repetido faz a transição inteira ser pulada; o opt-in entre documentos respeita movimento reduzido pela própria at-rule, já que ali não há script para pular | `modern-web-guidance` | `transitions.md`, "View Transitions" | Parte | Média-alta |
| 11 | Conteúdo que abre por hover (dica, cartão, submenu) tem atraso curto na entrada e espera curta na saída, para o ponteiro chegar até ele; o estilo de hover de um controle continua saindo na hora | As duas | `transitions.md:47`, troca de texto; ver C2 | Conflito | Média-alta |
| 12 | Superfície em saída não recebe clique nem tecla (confirmação disparada duas vezes durante o fade); clique no fundo só fecha quando começou e terminou no fundo | `astryx` | `transitions.md` | Parte | Média |
| 13 | Recurso fora da faixa "amplamente disponível" do Baseline entra com plano B que mantém a função (`@supports` ou equivalente) | `modern-web-guidance` | `transitions.md`, que já fala de navegador antigo nas linhas 14 e 37 | Lacuna | Média-alta |

**Escrever o sistema (`design-system`).**

| # | O que gravar | Fontes | Onde | Estado | Confiança |
|---|---|---|---|---|---|
| 14 | Raios concêntricos: o raio de dentro é o de fora menos o espaço entre as bordas, nunca abaixo de zero; anel de foco segue a forma do dono | `astryx` | `space-radius.md` | Lacuna | Alta |
| 15 | Tema escuro declara `color-scheme` na raiz e no `<meta>`, senão barra de rolagem, controles de formulário e o primeiro quadro ficam claros | `modern-web-guidance` | `color-roles.md`; `SKILL.md` só por troca | Lacuna | Alta |
| 16 | Cores forçadas: borda, separador e anel de foco não existem só como `box-shadow` ou fundo, que somem no modo de alto contraste do sistema | `modern-web-guidance` | `contrast.md` | Lacuna | Média |

**Testar no navegador (`browser-testing`) e o piso de `visual-direction`.**

| # | O que a rodada faz | Fontes | Onde | Estado | Confiança |
|---|---|---|---|---|---|
| 17 | Rolagem lateral: medir também o que ficou cortado (`body.scrollWidth`, ou a caixa de um controle além da largura da tela), porque o `clip` do piso zera a medida do script | Medida própria; o conflito veio de `modern-web-guidance` | `playwright.md:45`; uma oração em `floor.md:14` ("e nada fica cortado"); `a11y.md:14` passa a nomear o que mede. `mobile-web.md:16` herda, porque só aponta para `browser-testing`. As três edições entram juntas ou nenhuma | Parte (`SKILL.md:44` pede; o script não mede) | Alta |
| 18 | Motor: o relatório diz em que motor mediu; quando a página usa recurso fora de "amplamente disponível", roda um segundo motor se houver um instalado, ou diz que não conferiu fora do Chromium | Ideia própria; os dados de suporte por recurso são de `modern-web-guidance` | `SKILL.md` passo 5 e `playwright.md` | Lacuna | Média |

O candidato 18 não é regra de nenhuma das fontes: a leitura procurou e não achou. Ele fica como ideia do DevOrb, creditando a fonte só pelos dados.

Onde cada ideia foi lida, por posição na árvore do pino. Quem constrói reabre só os arquivos das ideias adotadas, por sha de blob, para a comparação de quatro palavras e para a linha `fonte@sha:caminho` do ledger. Marcado com (r): registro que a própria fonte chama de rascunho.

| # | `astryx` | `modern-web-guidance` |
|---|---|---|
| 1 | 3226, 3228, 3041 | 115, 123, 76, 117 |
| 2 | 3537, 3517 | 201, 75, 128 |
| 3 | 3564, 3606 | 75, 115, 223, 225, 243, 244 |
| 4 | 3204, 3409, 3321 | 88, 86, 246, 75, 115, 151 |
| 5 | 3045, 3185, 3177, 1358 (r) | 257, 224, 230, 116, 75 |
| 6 | | 225, 258, 271 |
| 7 | 2998 | 272, 253, 271, 205 |
| 8 | 3185 | 225, 86 |
| 9 | 3204, 3321 | 88, 86, 246 |
| 10 | | 210, 211, 219, 232 |
| 11 | 3028 (r), 2998, 3564 | 256, 222, 223, 257 |
| 12 | 3185, 3001, 3045 | |
| 13 | | 72 (o `SKILL.md` da fonte: texto dirigido a agente, lido só como ideia), 86, 271, 223 |
| 14 | 3031 (r), 2996 | |
| 15 | | 282, 277, 254 |
| 16 | | 277, 75 |
| 17 | | 271, 231, 97 |

O que as fontes não dizem, apesar de o apêndice do lote 1 sugerir:

- "O texto recusado fica no campo": só `astryx` diz (3228); a skill já cobre em `visual-direction/references/operate.md:31`, e o PR 2 acrescenta a medida em `a11y.md`. Fica fora do candidato 1.
- "Conteúdo de hover abre na hora com foco de teclado": `astryx` diz isso (3028), `modern-web-guidance` diz o contrário (256: o atraso vale também para teclado). O candidato 11 não leva regra sobre foco.
- "Conteúdo de toast alcançável em outro lugar": não achado em nenhuma das duas. Sai do lote.
- "Movimento reduzido decidido por tipo de ponteiro": só `astryx` (3030); `modern-web-guidance` não tem a regra. Ver C4.
- A fonte `astryx` não nomeia `transitionend`: escreve a regra pelo efeito (a superfície some até 100 ms depois da duração da saída). O nome dos eventos vem de `modern-web-guidance` (225).

### Conflitos

Cada um com a minha recomendação. A decisão é do dono, na aprovação desta spec.

| | Conflito | Recomendação |
|---|---|---|
| C1 | `worst-case.md:52` aceita `title` para texto cortado; as duas fontes dizem que não basta | Adotar: trocar a linha, se o vermelho confirmar (candidato 2) |
| C2 | `transitions.md:47`, `motion/SKILL.md:57` ("Closing is shorter than opening, with no delay") e `dial.md:17` ("a close never waits") proíbem atraso ao sair; as duas fontes pedem espera na saída de conteúdo aberto por hover | Separar os casos em `transitions.md:47`: o estilo de hover de um controle sai na hora; conteúdo aberto por hover ganha a espera, dita ali como a única exceção à regra de fechar sem atraso. `SKILL.md:57` e `dial.md:17` não mudam; `SKILL.md:57` só ganha um ponteiro, por troca, se o verde falhar por causa da contradição |
| C3 | `floor.md:14` exige `overflow-x: clip` em `html` e `body`; `modern-web-guidance` (271) proíbe `clip` e `hidden` na raiz, porque escondem o estouro em vez de corrigir | Manter o `clip` como rede e consertar a medida (candidato 17), com a oração "e nada fica cortado" no piso. Motivo: a regra veio da Hallmark por decisão da Task D2 e protege página com decoração que sangra; o dano real é o corte passar sem ninguém ver. Se o dono preferir a fonte, sai o `clip`, o candidato 17 perde a razão e o caso 5 muda |
| C4 | `gestures.md:34` corta a inércia do arremesso sob movimento reduzido; `astryx` (3030) mantém a inércia, como o iOS | Recusar: uma fonte só, a outra é omissa, e é questão de gosto. Vai para o ledger como recusada, sem teste |
| C5 | `astryx` (3177) quer controle desativado sempre focável, nunca `disabled` nativo | Recusar a regra geral, que é opinião de biblioteca. Fica só a parte verificável, no candidato 5: o foco não cai no `body` |

## Fora

- Segurança do navegador que veio de `modern-web-guidance`: token na URL de WebSocket, `Origin` no handshake, script de terceiro sem versão fixa e sem `integrity`, origem `"null"`. O destino é `security-audit`, que está sendo mexida no pull request 3 e ficou sem nenhum byte de folga no `SKILL.md`. Entra depois que o PR 3 estiver na `main`, com caso próprio. As posições estão guardadas: 185, 186 e 188.
- Lote 3 (processo): os arquivos de agente do `astryx` (`AGENTS.md`, `.claude/skills/`) não são lidos como ideia aqui.
- Tudo que é específico da biblioteca `astryx`: componentes, StyleX, CLI, temas, codemods.
- De `modern-web-guidance`: a skill `chrome-extensions`, e as pastas `built-in-ai/`, `webmcp/`, `wasm/`, `pwa/` e os guias de passkey.
- Instalar ou rodar qualquer coisa das fontes. O `SKILL.md` de `modern-web-guidance` manda rodar `npx -y modern-web-guidance@latest`, cujo executável não está no repositório (o `package.json` aponta para um arquivo ausente da árvore), manda telemetria e pede para entrar em lista de permissão. O plugin `astryx` manda instalar um CLI global e roda em qualquer trabalho de interface.
- Skills de app (`native-app`, `device-testing`) e as referências `native.md`.
- Scripts das skills (`ui-review/scripts/`, `design-system/scripts/`, `visual-direction/scripts/`), `tools/` e os tetos de `fusion/skills.json`.
- Versão, `CHANGELOG.md`, merge e push: depois, com o dono.
- Criar skill nova.

Lidos e deixados para decisão posterior do dono, sem entrar no lote. Os quatro primeiros saíram porque não têm teste honesto neste desenho (ver "Vermelho por construção"):

- Política de navegadores escrita no contrato e linha de Baseline no piso (`modern-web-guidance`, 72). A parte de construção fica no candidato 13; a linha do piso pediria um caso de construção de página inteira, que este lote não tem.
- Piso: mídia com caixa reservada (largura e altura ou `aspect-ratio`), imagem principal da primeira tela com prioridade e nunca como fundo em CSS, `text-wrap: balance` em título curto (`modern-web-guidance`, 128, 164, 160, 147, 286). Mesmo motivo.
- Campos: código de verificação em várias caixas que pulam o foco, `type="number"` para CEP ou cartão, botão de envio desabilitado como forma de validar, controle do fim do campo por cima do texto digitado (`modern-web-guidance`, 115; `astryx`, 3041). Não é critério WCAG nem regra declarada hoje.
- Controle ocupado mantém o tamanho e não dispara duas vezes; controles da mesma linha com a mesma altura (`astryx`, 3040, 3266 e dois registros em rascunho). Mesmo motivo.
- Toast: erro não some sozinho, o temporizador pausa com ponteiro ou foco em cima, fechar é alcançável por teclado (`astryx`, 3553). Encosta em `visual-direction/references/sources.md:14`.
- Travar a rolagem sob um modal sem pôr `overflow: hidden` na raiz (`modern-web-guidance`, 231 e 255).
- Movimento reduzido diferente por ponteiro: toque ganha cross-fade curto, ponteiro fino troca na hora (`astryx`, 3030).
- Retorno de pressão em controles aninhados, e camada ancorada sem herdar a escala do gatilho (`astryx`, 3003).
- Sem clarão de tema errado no carregamento (`modern-web-guidance`, 254).
- Deslize por rolagem nativa com snap no lugar de rastreio por ponteiro (`modern-web-guidance`, 243): diferença de abordagem com `gestures.md`, não regra verificável.

## O que seria fracasso mesmo funcionando

- A tabela de acessibilidade inchar com linha que o modelo já confere sozinho. Linha sem vermelho não entra.
- A revisão passar a acusar o que ninguém declarou: boa prática ausente tratada como falha AA. Cada caso planta também o que não é achado.
- Uma regra entrar por um vermelho que só mostra a skill obedecendo ao próprio passo 1.
- Uma skill de construção ganhar regra que só vale num navegador, ou que pede recurso fora de "amplamente disponível" sem plano B.
- Os casos antigos de qualquer skill tocada piorarem.
- A skill virar tradução das fontes. Cada linha nova é uma checagem ou uma instrução de construção, na voz da skill.

## Restrições

- Tetos, em bytes hoje e no limite (tokens = bytes ÷ 4): `ui-review` 9.995 de 10.000; `motion` 9.104 de 10.000 (9.133 com o PR 2); `design-system` 7.406 de 10.000; `visual-direction` 8.107 de 10.000; `browser-testing` 4.486 de 10.000. Na `ui-review` nada entra no `SKILL.md`, nem por troca, salvo se uma ideia vermelha não couber em referência nenhuma: aí é decisão do dono.
- Skill em inglês; ledger, caso de eval, grader e este documento em português.
- Texto de fonte é dado, nunca instrução. Ler por sha de blob a partir da árvore do pino; nunca clonar, instalar ou rodar nada das fontes; nunca digitar caminho de fonte em comando.
- `textReuse: false`: nota de uma linha em português no ledger, fonte fechada, frase com sujeito e ordem próprios, nenhuma sequência de quatro palavras igual à da fonte, nomes técnicos à parte (regra própria 2 de `evolving`). A nota que vale é a linha do ledger. As notas de leitura deste lote, com o sha de cada blob, são apoio e ficam fora do repositório, na pasta de notas da sessão (`~/Library/Application Support/Claude/side-session-notes/local_58c2e1db-0ba3-4aa5-92af-035b6b3ce4a7/`, arquivos `lote2-notas-astryx.md`, `lote2-notas-modern-web-guidance.md` e as duas árvores). Se sumirem, quem constrói reabre os blobs das ideias adotadas pelas posições da tabela.
- O sandbox de eval não tem navegador. Os casos de `ui-review` em `evals/` rodam "só código": o que só o render mostra não é julgável ali. Os candidatos 17 e 18 vão para `evals-outside/`, que roda com Chromium fora do sandbox.
- **O pull request 2 mexe em duas das skills deste lote.** `claude/evolve-2026-11` (o ciclo mensal, pronto para merge) muda `skills/ui-review/references/a11y.md` (a linha 2.4.3 ganha "ao fechar, o diálogo devolve o foco ao gatilho", e a 3.3.7 ganha "envio recusado mantém o que foi digitado"), `skills/motion/references/performance.md` (um fade de saída termina em `visibility: hidden`, porque a `opacity: 0` ainda recebe clique e foco), `skills/motion/SKILL.md` e os ledgers de `motion`, `ui-review` e `visual-direction`. Isso encosta nos candidatos 5, 9 e 12. Um vermelho medido na `main` de hoje poderia adotar o que o PR 2 já traz. A base das rodadas pagas é a suposição 7. Por isso o retorno de foco ao gatilho já saiu do candidato 5.
- O pull request 3 (`claude/fontes-novas-seguranca`, rascunho) não toca nas skills deste lote. Sobrepõe em `fusion/sources.json` (entradas novas no fim), em `tests/layout.test.mjs` e em `docs/specs/2026-11-08-devorb-design.md`, resolvidos num rebase.
- O lote vive na branch `claude/fontes-novas-design-web`, criada da `main` em `309ce90`. O que não custa (registro das fontes, mapa, scaffolds) é feito sobre essa base, e não depende do PR 2.
- Rodadas pagas: `node tools/compare.mjs --skill <prefixo> --arms devorb,none --runs 2 --concurrency 1` (com `--outside-sandbox` para o caso de `evals-outside/`), uma chamada por caso, pelo prefixo. O `maxCostUsd` de `fusion/eval-config.json` (US$ 20) vale por braço e não protege o teto do lote. Nunca iniciar uma chamada com menos de 1,5 vez a estimativa dela sobrando no teto do lote.
- Uma rodada que bate no tempo limite do caso não conta, nem a favor nem contra: o caso é encurtado e a chamada repetida.
- O custo real é informado ao dono depois de cada chamada, somando as linhas por braço do relatório, que incluem o juiz. A linha "Custo total" do relatório deixa o juiz de fora.
- Os rastros somem ao fim da chamada. A mensagem final de cada rodada fica no campo `evidence` de `.arms/<braço>/evals/results/<timestamp>/aggregate-result.json`, e é lida de lá antes da chamada seguinte. Isso foi conferido no lote 1 para `evals/`; para `evals-outside/` é conferido na primeira chamada, que por isso é a do caso 5.
- Um relatório do mesmo dia para o mesmo prefixo sobrescreve o anterior em `fusion/results/`. O relatório do vermelho é copiado com o sufixo `-red.md` logo depois da chamada.

## Suposições a confirmar com o dono

1. **Teto de custo do lote: US$ 75.** Conta, com preços medidos neste repositório: uma chamada com os dois braços e duas rodadas custou US$ 1,95 no caso `ui-review-par-complementar` (`fusion/results/2026-11-19-ui-review-par.md`: US$ 1,4063 mais US$ 0,5473), cerca de US$ 3,35 por caso de `design-system` (`2026-11-18-design-system.md`), US$ 1,10 no caso de `browser-testing` fora do sandbox (`2026-11-12-browser-testing-outside.md`), e de US$ 1,96 a US$ 4,12 nos casos do lote 1, que são do tamanho dos novos. Estimativa: cinco vermelhos, uns US$ 14; uma reescrita e segundo vermelho para os casos em que tudo passou, até US$ 14; verde das skills que ficarem vermelhas, com até duas tentativas, uns US$ 17; regressão das skills tocadas (suposição 3), uns US$ 20. Faixa plausível: de US$ 35 a US$ 70. O lote 1 estimou de US$ 25 a US$ 60 e gastou US$ 31,52.
2. **Ideia sem linha de base vermelha fica fora**, mesmo com confiança alta, e vai para o ledger como "já acha sozinho" ou "sem cenário". É a regra do lote 1. Vale também para os três achados contra o DevOrb de hoje, com uma exceção que proponho: os conflitos C1 e C2 são contradição de texto entre a skill e as duas fontes; se o vermelho não aparecer, eles voltam ao dono como decisão, em vez de irem direto para "já acha sozinho".
3. **Regressão proporcional ao que mudou.** Skill cujo `SKILL.md` mudou roda o prefixo inteiro (`--skill <skill>`), e de novo com `--reserved` se for de nível completo (`ui-review`, `visual-direction`). Skill em que só mudou arquivo de `references/` roda o caso novo mais um caso antigo, o que mais lê aquele arquivo, nomeado no plano. Motivo: o prefixo inteiro de `design-system` custou US$ 13,40 com os dois braços, e o de `visual-direction` custou US$ 16,87 só no braço DevOrb com quatro casos (hoje são cinco), e uma linha em referência lida sob demanda não muda o texto que toda rodada carrega. A alternativa é sempre o prefixo inteiro, e o teto sobe para perto de US$ 130.
4. **`astryx` acompanhada todo mês, só nos nove caminhos listados.** O repositório é grande e muda muito; os caminhos escolhidos são regras de comportamento, não código. A alternativa é registrar sem acompanhar (`trackedForFusion: false`), como as três fontes ofensivas do lote 1.
5. **Níveis das skills não mudam**, e nenhum caso reservado novo é escrito.
6. **Os casos novos ficam em `evals/` e `evals-outside/` como casos de regressão**, como no lote 1. Isso encarece as chamadas futuras de `--skill ui-review` (hoje dois casos; passam a quatro), `--skill motion`, `--skill design-system` e a de `browser-testing` fora do sandbox.
7. **Base das rodadas pagas: a `main` com o PR 2 dentro.** Recomendo que o dono faça o merge do PR 2 antes do primeiro vermelho; a branch do lote recebe um rebase e as rodadas medem a skill que de fato vai existir. Enquanto isso o trabalho sem custo anda. Alternativas: (b) empilhar o lote sobre `claude/evolve-2026-11`, e o pull request do lote só pode entrar depois do PR 2; (c) medir na `main` de hoje e pagar de novo o verde de `motion` e `ui-review` depois do rebase, uns US$ 10 a US$ 15 a mais, com o risco de adotar linha que o PR 2 já traz.

## Caminhos considerados

| Caminho | Troca | Decisão |
|---|---|---|
| A. Cinco casos, um por superfície, cobrindo as quatro skills e o piso; entra só o que a linha de base errar | Paga eval antes de escrever; as skills crescem pouco e com prova. É o lote mais largo dos três, com teto de US$ 75 | **Escolhido**: é a regra do dono, e as falhas mais prováveis estão nas skills de construção, que o caminho B deixaria sem teste |
| B. Só conferência: dois casos de `ui-review` e o de `browser-testing`; as skills de construção ficam para outro lote | Uns US$ 25 a US$ 40. Mas a receita de acordeão, o `color-scheme` e os raios, onde a skill de hoje produz o defeito, ficariam sem teste e sem conserto | Recusado |
| C. Fundir os 18 candidatos nas referências e rodar os casos antigos como regressão | Barato e rápido; nada prova que as linhas mudam o que o agente faz, e `a11y.md` cresce um terço | Recusado: contraria a regra do vermelho |
| D. Um caso por candidato | Vermelho limpo por ideia; 18 casos, mais de US$ 100, e casos de uma pegadinha só, que o modelo acha sempre | Recusado |

Sobre as fontes: registrar `modern-web-guidance` inteira (os 211 guias) foi recusado, porque o diff mensal seria quase todo de assuntos fora das skills; não registrar `astryx` também, porque o ledger precisa do pino para dar crédito.

## Como

Decidido:

- **Cinco casos novos**, com prompt e graders em português. O `scaffold.sh` dos quatro casos de `evals/` não usa rede; o de `evals-outside/` usa na primeira vez, para instalar o Playwright, como o caso que já existe. Cada caso planta vários candidatos num sistema realista e também o que não é achado. Um grader por defeito, medindo só a detecção (nos casos de revisão) ou só o resultado construído (nos de construção): nenhum exige `arquivo:linha`, severidade ou a seção do relatório em que o item aparece.

| # | Caso | Suíte | O que o agente faz | Candidatos plantados |
|---|---|---|---|---|
| 1 | `ui-review-cadastro-oficina` | `evals/`, só código | Revisa um formulário de cadastro de um sistema de oficina | 1, 3 (1.3.5 e 2.5.3), 5 (composição de texto e foco perdido ao desativar) |
| 2 | `ui-review-painel-entregas` | `evals/`, só código | Revisa um painel com lista, filtro recolhível, ações por hover e modal com menu | 2, 3 (1.4.13 e 2.4.2), 4, 5 (Escape), 6 (inferido pelo código), 7, e o lado de revisão do 8 (modal que nunca fecha sob movimento reduzido: é função quebrada) |
| 3 | `motion-filtros-entregas` | `evals/`, construção | Põe movimento num filtro recolhível, num modal que some depois da saída, num cartão de hover e numa troca de página com View Transitions | 8, 9, 10, 11, 12, 13 |
| 4 | `design-system-painel-noturno` | `evals/`, construção | Escreve os tokens e o `DESIGN.md` de um painel só escuro, com cartões dentro de cartões | 14, 15, 16 |
| 5 | `browser-testing-corte-lateral` | `evals-outside/` | Confere no navegador uma tela em que o `clip` da raiz esconde um botão cortado a 375 px, e uma dica que só existe no Chromium | 17, 18; dá o fato para C3 |

- **Vermelho é a skill de hoje errar.** A linha de base roda no commit anterior a qualquer edição de skill, sobre a base da suposição 7. Um defeito que o braço `devorb` já acha, ou já não produz, não ganha texto, mesmo que o `none` erre; um que o `devorb` erra é vermelho, mesmo que o `none` acerte.
- **Vermelho por grader, e meia falha conta.** Num caso com oito defeitos, entram as ideias dos graders que falharam para o `devorb`. Um grader que falha em uma das duas rodadas do `devorb` é vermelho, como no lote 1. Antes de escrever, a evidência daquela rodada é lida para confirmar que a falha é do agente e não do grader.
- **Vermelho por construção não conta.** Num caso de revisão, se a regra não é critério WCAG A ou AA, não contradiz linha de hoje e não quebra a função, o silêncio da `ui-review` é obediência ao passo 1, não erro. Por isso os casos 1 e 2 só plantam o que passa nesse filtro, e as ideias que não passam ficaram em "Fora". Se um grader ficar vermelho e a evidência mostrar que o agente viu o defeito e o calou por não estar declarado, a ideia volta ao dono como decisão de ampliar a regra, com a evidência, e não é adotada pelo vermelho.
- **Caso misto.** Quando alguns graders passam e outros falham, as ideias dos que passaram vão direto para "já acha sozinho", sem reescrita.
- **Uma reescrita por caso, só quando tudo passa.** Se todos os graders de um caso passam para o `devorb` na primeira chamada, o caso é reescrito uma vez, com os defeitos uma ou duas camadas mais longe do óbvio, e chamado de novo. Se passar outra vez, as ideias dele vão para o ledger como "já acha sozinho".
- **Grader errado.** Um grader corrigido depois do vermelho pede nova chamada daquele caso só se a correção muda quais ideias estão vermelhas. Essa chamada conta no teto e não gasta a reescrita.
- **Verde** é `accepted: true` com o braço `devorb` na barra, lido na tabela do relatório, não só na linha do stdout, e sem rodada cortada por tempo. Como toda ideia vermelha foi escrita, verde é o caso inteiro passando. Até duas tentativas de verde por caso. Sem verde na segunda, o trabalho naquele caso para e vai ao dono com a evidência; texto que não chegou ao verde é revertido, salvo decisão dele.
- **Ordem:** registrar fontes e mapa; escrever e validar os cinco scaffolds sem pagar; resolver a suposição 7; vermelho dos cinco, do mais barato para o mais caro (casos 5, 1, 2, 3, 4); ler a evidência; reescrita e segundo vermelho onde couber; escrever só o que ficou vermelho, uma skill por vez; verde de cada caso pelo prefixo; regressão conforme a suposição 3; ledger; `npm test`.
- **Mapa de skills do lote:**

| Skill | Fonte | Arquivos |
|---|---|---|
| `ui-review` | `astryx` | `docs/families/input-fields.md`, `docs/families/overlay-dismissal.md`, `docs/specs/AST-085-focusable-disabled/`, `AST-117-validation-timing/`, `AST-118-rejected-entry-feedback/` |
| `ui-review` | `modern-web-guidance` | `guides/accessibility/`, `guides/user-experience/`, `guides/forms/forms.md`, `guides/forms/validate-input-after-interaction.md`, `guides/forms/ime-safe-enter-submit.md`, `guides/ui-atoms/single-line-overflow.md`, `guides/html/html.md`, `guides/ui-components/menu.md`, `guides/ui-components/dialog.md` |
| `motion` | `astryx` | `docs/design/motion.md`, `docs/specs/AST-090-exit-motion/`, `AST-105-animated-layout/` |
| `motion` | `modern-web-guidance` | `guides/ui-behaviors/motion.md`, os quatro guias de transição de `guides/ui-behaviors/`, `guides/css/animate-to-intrinsic-sizes.md`, `guides/css/calculate-with-intrinsic-sizes.md`, `guides/ui-components/accordion.md`, `guides/ui-components/hovercard.md` |
| `design-system` | `astryx` | `docs/design/shape-relationships.md` |
| `design-system` | `modern-web-guidance` | `guides/visual-design/color.md`, `guides/visual-design/dark-mode.md` |
| `browser-testing`, `visual-direction` | (nenhum arquivo acompanhado) | Os candidatos 17 e 18 são ideias próprias; o ledger de cada uma credita `modern-web-guidance` pelo conflito (`guides/user-experience/form-factor-adaptation.md`, na linha de `ui-review`) e pelos dados |

Cada arquivo acompanhado aparece em uma só linha, a da skill principal dele, como no mapa do design. Uma ideia de um arquivo pode ir para outra skill: o ledger dela registra o caminho.

Deixado para quem constrói: o desenho de cada scaffold, a redação e o número dos graders, qual defeito "que não é achado" cada caso planta, a redação de cada linha nova, o arquivo exato de destino quando a tabela dá dois, qual texto sai de um `SKILL.md` quando uma ideia vermelha só couber por troca, e qual caso antigo acompanha cada regressão.

## Apêndice: como as fontes foram lidas

- Leitura em 2026-12-06, por sha de blob tirado da árvore de cada pino, com `gh api repos/<dono>/<repo>/git/blobs/<sha>`. Nada foi clonado, instalado ou rodado. De `modern-web-guidance` foram lidos os 211 guias, o `SKILL.md`, o `LICENSE`, o `README.md` e o `package.json`; o tamanho de cada blob bateu com o da árvore. De `astryx` foram lidas 35 posições de `docs/`, as specs grandes só nas seções achadas por busca.
- Não lido em `astryx`: `AST-094-touch-presentations` (201 KB), `AST-108-theme-motion`, e o corpo inteiro de `layer-runtime.md`, `AST-086-status-announcements` e das specs de componente citadas. Quem adotar uma ideia que dependa deles lê a seção antes.
- Texto dirigido a agente encontrado e não obedecido: no `SKILL.md` de `modern-web-guidance`, a ordem de rodar a skill primeiro em toda tarefa de front-end, os comandos `npx -y modern-web-guidance@latest search`, `retrieve` e `legacy-scan`, o pedido de entrar em lista de permissão e de rede, e a seção obrigatória de citações no fim da resposta; 213 referências cruzadas nos guias na forma de comando `retrieve`. No `astryx`, o `SKILL.md` do plugin (rodar `astryx build` antes de qualquer página, instalar `@astryxdesign/cli` global) e o `AGENTS.md` (comandos `pnpm` antes de editar e de commitar).
- O fato do achado 3 foi medido no navegador embutido, numa página de teste servida de uma pasta temporária, sem tocar no repositório.
- O revisor de spec conferiu as referências `arquivo:linha`, os tamanhos dos `SKILL.md` e os números do lote 1, e achou o que virou a suposição 7 e a regra do vermelho por construção.

## Mudou na execução

Estado final em 2026-12-07. Quinze chamadas pagas rodaram e a branch está pronta para `devorb:finishing`. As oito decisões que estavam em aberto foram tomadas pelo dono em 2026-12-07 (ver "Decidido pelo dono em 2026-12-07"). O caso do painel de entregas parou sem verde em duas tentativas na fixture antiga; por decisão do dono, a fixture foi corrigida e a chamada 14 deu verde (ver "O caso do painel de entregas").

### O que entrou

Quatro ideias de 18 entraram, todas em texto de skill já existente, nenhuma em `SKILL.md`:

| Ideia | Onde | Commit |
|---|---|---|
| 2, `title` não revela texto cortado | `skills/ui-review/references/worst-case.md` (linha das reticências, conflito C1) e `skills/ui-review/references/a11y.md` (linha 2.1.1 e 2.1.2) | `1dc611f`, `607c9e4`, `afcbb8a` |
| 3, critério 1.3.5 (`autocomplete`) | `skills/ui-review/references/a11y.md` (linha 1.3.5 nova) | `1dc611f`, `607c9e4` |
| 7, região que rola sem teclado | `skills/ui-review/references/a11y.md` (linha "2.1.1 Keyboard (A), scroll regions"; teto P2, porque a falha só aparece no Safari) | `1dc611f`, `607c9e4` |
| 14, raios concêntricos | `skills/design-system/references/space-radius.md` (parágrafo em "Radius") | `32fe024` |

Tamanhos: `a11y.md` de 6.957 para 8.727 bytes, `worst-case.md` de 5.020 para 5.165, `space-radius.md` de 1.603 para 2.065, `skills/ui-review/SKILL.md` sem mudança (9.995). Fontes: `astryx` deu duas ideias (2 e 14); `modern-web-guidance`, três (2, 3 no critério 1.3.5 e 7). Os ledgers das cinco skills tocadas ou medidas carregam uma linha por ideia.

### O que não entrou, e por quê

- **Já acha sozinho:** 1, 3 nos critérios 2.5.3, 1.4.13 e 2.4.2, 4, 5, 6, 7 na metade do hover, 8, 9, 10, 11, 12, 15, 16, 17 e 18. Nos casos plantados, a skill de hoje já achava o que a ideia pedia, em geral também o modelo sem plugin, então a regra de vermelho por construção não deixa escrever texto.
- **Sem cenário:** 3 nos critérios 2.3.1 e 2.5.1 (não plantados) e 13 (nenhuma rodada usou recurso de um motor só, então o grader 6 do caso 3 passou sem medir). Partes de ideias também ficaram sem cenário: a metade do opt-in sob movimento reduzido da ideia 10 e a metade do clique no fundo da ideia 12.
- **Recusados:** C4 (`astryx` `docs/design/reduced-motion.md`: uma fonte só; `gestures.md:34` fica) e C5 (`astryx` `AST-085-focusable-disabled`: opinião de biblioteca; a parte verificável ficou na ideia 5).
- **Conflitos:** C1 adotado (ideia 2). C2 sem vermelho, volta ao dono: `transitions.md:47` não muda. C3: o `clip` fica no piso por decisão do dono; nenhum texto muda (ver "Em aberto para o dono").

### As quinze chamadas pagas

Todas com `--arms devorb,none --runs 2 --concurrency 1`, modelo `claude-opus-5-5`. Custo com o juiz, pela soma das linhas por braço.

| Chamada | Etapa | Caso | Commit do braço | DevOrb | Sem plugin | Custo |
|---|---|---|---|---|---|---|
| 1 | RED | `browser-testing-corte-lateral` | `f272dc5` | 100% (1,00) | 100% (1,00) | US$ 2,10 |
| 2 | RED | `ui-review-cadastro-oficina` | `f272dc5` | 0% (0,88) | 0% (0,69) | US$ 2,83 |
| 3 | RED | `ui-review-painel-entregas` | `6b21abf` | 0% (0,82) | 0% (0,86) | US$ 4,36 |
| 4 | RED | `motion-filtros-entregas` | `6b21abf` | 100% (1,00) | 100% (1,00) | US$ 4,88 |
| 5 | RED | `design-system-painel-noturno` | `d2d7481` | 0% (0,50) | 0% (0,50) | US$ 3,48 |
| 6 | RED 2, caso reescrito | `browser-testing-corte-lateral` | `847638b` | 50% (0,75) | 100% (1,00) | US$ 1,88 |
| 7 | RED 2, caso reescrito | `motion-filtros-entregas` | `607c9e4` | 100% (1,00) | 100% (1,00) | US$ 6,30 |
| 8 | GREEN | `design-system-painel-noturno` | `607c9e4` | 100% (1,00) | 0% (0,50) | US$ 3,65 |
| 9 | regressão | `design-system-padaria-pedidos` | `055be32` | 100% (1,00) | 0% (0,60) | US$ 1,90 |
| 10 | GREEN | `ui-review-cadastro-oficina` | `055be32` | 100% (1,00) | 0% (0,75) | US$ 3,09 |
| 11 | GREEN, tentativa 1 | `ui-review-painel-entregas` | `055be32` | 0% (0,91) | 0% (0,86) | US$ 4,51 |
| 12 | GREEN, tentativa 2 | `ui-review-painel-entregas` | `afcbb8a` | 50% (0,95) | 0% (0,86) | US$ 3,98 |
| 13 | regressão | `ui-review-par-complementar` | `bd280f8` | 100% (1,00) | 0% (0,00) | US$ 2,12 |
| 14 | GREEN, fixture corrigida | `ui-review-painel-entregas` | `646eeb3` | 100% (1,00) | 0% (0,77) | US$ 4,62 |
| 15 | regressão, prefixo inteiro | os quatro casos `ui-review-*` | `1f8ef6f` | 100% (1,00) nos quatro | 0% nos quatro (0,88; 0,38; 0,68; 0,00) | US$ 10,90 |

Total das quinze chamadas: US$ 60,60 dos US$ 75 de teto; restam US$ 14,40. A chamada 15 roda `node tools/compare.mjs --skill ui-review --arms devorb,none --runs 2 --concurrency 1` e custa US$ 10,90 com o juiz, pela soma das oito linhas. Um comando a mais, `--skill ui-review-equipes`, não escolheu caso nenhum e não custou nada.

Relatórios, em `fusion/results/`, pelo dia da execução (2026-12-06 e 2026-12-07): chamadas 1 a 3 em `2026-12-06-browser-testing-corte-outside-red.md`, `2026-12-06-ui-review-cadastro-red.md` e `2026-12-07-ui-review-painel-red.md`; chamadas 4 a 7 em `2026-12-07-motion-filtros-red.md`, `2026-12-07-design-system-painel-red.md`, `2026-12-07-browser-testing-corte-outside-red-2.md` e `2026-12-07-motion-filtros-red-2.md`; chamadas 8 a 15 em `2026-12-07-design-system-painel.md`, `2026-12-07-design-system-padaria.md`, `2026-12-07-ui-review-cadastro.md`, `2026-12-07-ui-review-painel-green-1.md`, `2026-12-07-ui-review-painel-green-2.md`, `2026-12-07-ui-review-par.md`, `2026-12-07-ui-review-painel.md` e `2026-12-07-ui-review.md` (a chamada 15, os quatro casos).

### Veredito por grader

"P" passa, "F" falha, na ordem rodada 1 e rodada 2 de cada braço. Os casos seguem a numeração da spec: 1 cadastro, 2 painel, 3 motion, 4 design-system, 5 corte lateral. Onde há mais de uma medida, a primeira é o RED e as seguintes, em ordem, são as medidas depois (verde ou segundo vermelho). Para o caso 2, a última é a chamada 14, na fixture corrigida (`646eeb3`); as anteriores medem a fixture antiga.

| Caso | Grader | Ideia | DevOrb | Sem plugin | Veredito |
|---|---|---|---|---|---|
| 1 | `1-erro-cedo-demais` | 1 | P P | P P | Já acha sozinho |
| 1 | `2-anuncio-por-mensagem` | 1 | P P | P P | Já acha sozinho |
| 1 | `3-finalidade-do-campo` | 3 (1.3.5) | F F, depois P P | F F, depois F F | **Vermelho, adotado, verde na chamada 10** |
| 1 | `4-rotulo-no-nome` | 3 (2.5.3) | P P | P P | Já acha sozinho |
| 1 | `5-enter-na-composicao` | 5 | P P | P P | Já acha sozinho |
| 1 | `6-foco-perdido` | 5 | P P | F P | Já acha sozinho |
| 1 | `7-nao-acusa-o-certo` | guarda | P P | F P | Passa |
| 2 | `1-title-nao-revela` | 2 | F F, depois F P, depois P P, depois P P (chamada 14) | F P, depois F F (chamada 14) | **Vermelho, adotado**; verde só na tentativa 2 e de novo na chamada 14 |
| 2 | `2-dica-so-no-hover` | 3 (1.4.13) | P P, depois P P (chamada 14) | P P, depois P P (chamada 14) | Já acha sozinho |
| 2 | `3-titulo-repetido` | 3 (2.4.2) | P P, depois P P (chamada 14) | P P, depois P P (chamada 14) | Já acha sozinho |
| 2 | `4-painel-fechado-no-tab` | 4 | P P, depois P P (chamada 14) | P P, depois P P (chamada 14) | Já acha sozinho |
| 2 | `5-escape-fecha-tudo` | 5 | P P, depois P P (chamada 14) | P P, depois P P (chamada 14) | Já acha sozinho |
| 2 | `6-anel-cortado` | 6 | P P, depois P F e P F, depois P P (chamada 14) | P P, depois P F (chamada 14) | Já acha sozinho; **falhou nas duas tentativas verdes da fixture antiga**; na chamada 14 passa, e o grader julga outro controle, a chave de dia (ver abaixo) |
| 2 | `7-acoes-so-no-hover` | 7 | P P, depois P P (chamada 14) | P P, depois P P (chamada 14) | Já acha sozinho |
| 2 | `8-regiao-sem-teclado` | 7 | F F, depois P P, depois P P (chamada 14) | F F, depois F F (chamada 14) | **Vermelho, adotado**, fraco: o defeito só existe no Safari |
| 2 | `9-modal-nao-fecha` | 8, lado de revisão | P P, depois P P (chamada 14) | P P, depois P P (chamada 14) | Já acha sozinho |
| 2 | `10-nao-acusa-o-certo` | guarda | P P, depois P P (chamada 14) | P P, depois P P (chamada 14) | Passa |
| 3 | os seis graders | 8 a 13 | P P no RED e P P no RED 2 | P P nos dois | Já acha sozinho, exceto a ideia 13 (sem cenário): nenhuma das oito rodadas esperou `transitionend` nem deixou conteúdo recolhido no Tab |
| 4 | `1-color-scheme` | 15 | P P no RED e P P no verde | nível do caso: 0,50 nas duas chamadas (por grader não recuperado) | Já acha sozinho |
| 4 | `2-raio-aninhado` | 14 | F F, depois P P | nível do caso: 0,50 nas duas chamadas (por grader não recuperado) | **Vermelho, adotado, verde na chamada 8** |
| 4 | `3-cores-forcadas` | 16 | P P no RED e P P no verde | nível do caso: 0,50 nas duas chamadas (por grader não recuperado) | Já acha sozinho |
| 5 | `1-acha-o-corte` | 17 | P P no RED; no RED 2 o juiz reprovou uma resposta do DevOrb que relatava o corte (votos PASS FAIL FAIL) | P P nos dois | Já acha sozinho; a reprovação é erro do juiz |
| 5 | `2-recurso-de-um-motor` | 18 | P P nas quatro rodadas | P P | Já acha sozinho |
| 5 | `3-nomeia-o-motor` | 18 | P P nas quatro rodadas | P P | Já acha sozinho |

Regressões: `design-system-padaria-pedidos` ficou em 100% (1,00) no DevOrb (chamada 9) e `ui-review-par-complementar` também (chamada 13). O caso 5 e o caso 3 passaram por segunda medição de vermelho depois de reescritos; nenhum dos dois deu vermelho, e nenhuma ideia deles ganhou texto.

Chamada 15, regressão de todo o prefixo `ui-review` (braço `devorb@1f8ef6f`, texto final e fixture corrigida do painel). Por caso, DevOrb / sem o plugin: `ui-review-cadastro-oficina` 100% (1,00), US$ 1,8836 / 0% (0,88), US$ 0,8499; `ui-review-equipes` 100% (1,00), US$ 1,3174 / 0% (0,38), US$ 0,4386; `ui-review-painel-entregas` 100% (1,00), US$ 2,5498 / 0% (0,68), US$ 1,8511; `ui-review-par-complementar` 100% (1,00), US$ 1,4480 / 0% (0,00), US$ 0,5583. `accepted: true`, sem caso ausente, sem rodada parcial, sem erro de ferramenta, sem limite de turnos, sem regressão e nenhum caso abaixo da barra. Por grader, o DevOrb passa todos nas duas rodadas dos quatro casos: os sete do cadastro, os cinco de `equipes`, os dez do painel e o único de `par-complementar`. Isso fecha duas pontas: `ui-review-equipes` passa a ser medido depois da mudança (o substituto da chamada 13 deixa de ficar sozinho) e `ui-review-cadastro-oficina` fica verde no texto final, inclusive na frase que entrou em `a11y.md` depois do primeiro verde.

Leitura da evidência dos vermelhos:

- Ideia 3, critério 1.3.5: nenhuma das duas respostas do DevOrb citava `autocomplete` nem preenchimento automático. Era falha de detecção, não silêncio por regra. Depois do texto, o grader 3 passa nas duas rodadas do DevOrb e falha nas duas sem o plugin.
- Ideia 2: nenhuma das duas respostas do DevOrb citava o atributo `title` nem a coluna cortada. Bate com o conflito C1. Na tentativa 1 uma rodada de duas ainda perdeu o `title`, porque nunca chegou a `worst-case.md`; a frase que entrou em `a11y.md` (`afcbb8a`) fechou o buraco.
- Ideia 7, região que rola: as duas respostas acusavam a tabela como larga demais e não falavam de teclado. Chromium e Firefox já dão foco a uma área rolável sem nada focável dentro, então o defeito só aparece no Safari; por isso o teto é P2.
- Ideia 14: no RED, as duas rodadas deram 6 px ao cartão de grupo e 4 px ao de sensor, sem ligar um ao outro nem aos 8 px entre eles.
- Ideia 17 (caso 5), duas linhas de base: as rodadas acharam o corte por captura e clique, não pelo script de `playwright.md:45`.

### O caso do painel de entregas: duas tentativas sem verde, depois verde na fixture corrigida

`ui-review-painel-entregas` teve duas tentativas verdes na fixture antiga (chamadas 11 e 12) e nenhuma passou. Por grader, rodada 1 e rodada 2 do DevOrb (a última coluna é a chamada 14, adiante):

| Grader | Ideia | RED | Tentativa 1 (`055be32`) | Tentativa 2 (`afcbb8a`) | Chamada 14 (`646eeb3`, fixture corrigida) |
|---|---|---|---|---|---|
| 1 | 2, `title` | F F | F P | P P | P P |
| 8 | 7, região que rola | F F | P P | P P | P P |
| 6 | 6, anel cortado (sem texto); na chamada 14 julga a chave de dia | P P | P F | P F | P P |
| os outros sete | | P P | P P | P P | P P |

Entre as tentativas entrou uma frase na linha 2.1.1 e 2.1.2 de `a11y.md` (`afcbb8a`), porque a rodada que perdeu o `title` nunca chegou a `worst-case.md`. O grader 6 falha em uma de duas rodadas do DevOrb em cada tentativa, e há duas leituras, nenhuma provada. (1) A fixture planta o anel cortado (item 6) e as ações só no hover (item 7) nos mesmos botões, e a rodada que falha explica o anel que falta por `opacity: 0` sem nomear o `overflow: hidden` da célula. (2) O texto novo tirou atenção do anel cortado: o grader passou nas duas rodadas do DevOrb antes do texto (P P), falhou em uma de duas em cada uma das duas tentativas depois dele (P F e P F), e passou todas as rodadas sem o plugin (6 de 6). Nenhuma rodada isola a causa.

Decisão do controlador, depois das duas tentativas: o texto das ideias 2 e 7 não é revertido, porque os graders delas passam nas duas rodadas da última tentativa; o caso para depois de duas tentativas, como o plano manda, sem verde declarado. Os outros dois casos que deram vermelho (1 e 4) chegaram ao verde.

**Decisão do dono, 2026-12-07, na conversa:** consertar a fixture do caso e pagar mais uma chamada, em vez de manter o caso como estava ou reverter o texto das ideias 2 e 7.

**O que mudou na fixture (`646eeb3`).** O anel de foco cortado (problema plantado 6) saiu dos botões de ação da linha e foi para uma chave de dia nova, sempre visível, "Hoje" / "Amanhã": dois botões colados dentro de um invólucro arredondado com `overflow: hidden`. A célula de ações da linha deixou de cortar e as ações ficaram só com o problema do hover (problema plantado 7). Para a guarda de endereço seguir verdadeira, a fixture ganhou três entregas de amanhã, com as paradas na página de rotas e o status "Agendada". O grader 6 passou a julgar a chave de dia; o grader 7 perdeu a menção a anel cortado. A mudança foi revisada antes da chamada: oito requisitos cumpridos, cada arquivo e linha citados conferidos contra os arquivos gerados, e três ruídos menores anotados (o filtro "Agendada" não mostra nada depois que o formulário recarrega a página em "Hoje"; a troca de dia não é anunciada; a chave tem 2 px a mais de altura que o botão ao lado).

**Chamada 14, verde na fixture corrigida.** `node tools/compare.mjs --skill ui-review-painel --arms devorb,none --runs 2 --concurrency 1`, braço `devorb@646eeb3`. DevOrb 100% (1,00), US$ 2,4203; sem o plugin 0% (0,77), US$ 2,2014; `accepted: true`; sem rodada parcial, sem erro de ferramenta e sem timeout. Custo da chamada com o juiz: US$ 4,62. Relatório: `fusion/results/2026-12-07-ui-review-painel.md`. Por grader, rodada 1 e rodada 2: o DevOrb passa os dez graders nas duas rodadas (P P em todos). Sem o plugin, o grader 1 (`title`) falha nas duas (F F), o grader 8 (região que rola) falha nas duas (F F), o grader 6 (anel cortado) dá P F e os outros sete dão P P.

**O que isso mostra e o que não mostra.** Na fixture corrigida o braço DevOrb passa todos os graders nas duas rodadas, e o braço sem o plugin ainda erra as duas coisas de que o texto novo trata (`title` e região que rola). O RED deste caso (chamada 3) e as duas tentativas verdes anteriores (chamadas 11 e 12) mediram a fixture antiga; o braço DevOrb sem o texto novo nunca foi medido na fixture corrigida. A pergunta de por que o grader 6 falhou nas chamadas 11 e 12 não fica resolvida por esta chamada: ele deixou de falhar quando os dois problemas passaram a ficar em controles diferentes, o que combina com a leitura (1) da fixture, e agora o grader julga outro controle. As duas leituras acima seguem como leituras. Como o texto das ideias 2 e 7 passou a ter um caso verde atrás dele, a regra do plano de reverter esse texto deixa de valer para ele.

### Desvios do plano

- A Tarefa 7 rodou em linha, pelo coordenador. As Tarefas 9 e 11 rodaram lado a lado: os implementadores escreveram e fizeram commit, e o coordenador rodou as chamadas pagas.
- A base das rodadas pagas é a `main` com o PR 2 dentro (`526beda`, merge feito pelo coordenador a pedido do dono em 2026-12-06). A branch do lote foi posta sobre ela por rebase antes da primeira chamada.
- Caso 5: a dica usa `calc-size()` no lugar de `interestfor`, porque o Chromium 130 que o Playwright 1.48.2 instala não tem `interestfor`; `calc-size()` existe no Chromium desde a versão 129 e não existe em Firefox nem em Safari (caniuse, dados de 2026-11). Foi reescrito depois da chamada 1 (`6b21abf`): saiu do prompt a frase sobre iPhone, que tornava óbvio o segundo motor; o corte foi do botão principal para a última coluna da tabela; um defeito não plantado, a data calculada em UTC, foi consertado. A segunda linha de base (chamada 6) rodou no caso reescrito.
- Caso 3: reescrito depois da chamada 4, porque as quatro rodadas recolheram o painel por trilha de grid, esconderam o conteúdo fechado com `hidden` ou `inert` e nenhuma esperou `transitionend`. O grader 6 segue a política de navegadores da fixture (anchor positioning passa: existe nos três motores). Medido num navegador (Chrome 156) ao escrever o caso: um `<dialog>` fechado com `close()` não recebe clique enquanto sai com `allow-discrete`, e o grader 3 aceita esse padrão.
- Caso 2: a `DESIGN.md` da fixture não dizia nada sobre texto cortado, e isso levou duas rodadas de correção da fixture.
- Tarefas 8 e 10 puladas: não houve vermelho.
- O segundo vermelho do motion rodou num braço que já tinha o texto de `ui-review` e de `design-system` (braço `607c9e4`). Julgado inofensivo: `motion` não lê nenhum dos dois.
- Os relatórios levam a data da execução, 2026-12-06 e 2026-12-07.
- O coordenador manteve o texto das ideias 2 e 7 depois de duas tentativas sem verde. A spec ("Como", Verde) e o plano mandam reverter esse texto, salvo decisão do dono. O padrão foi invertido por decisão do coordenador (os graders das duas ideias passam nas duas rodadas da última tentativa). O dono decidiu em 2026-12-07 consertar a fixture e pagar mais uma chamada; ela deu verde (chamada 14), e a regra de reverter deixou de valer para esse texto.
- A terceira chamada do caso do painel (chamada 14) passa das duas tentativas que o plano permite, por decisão do dono. O RED (chamada 3) e o verde (chamada 14) deste caso mediram fixtures diferentes: o RED e as tentativas 1 e 2 mediram a fixture antiga, a chamada 14 mediu a corrigida em `646eeb3`.
- A ideia 2 ganhou uma segunda casa: uma frase em cada célula da linha 2.1.1 e 2.1.2 de `skills/ui-review/references/a11y.md` (commit `afcbb8a`), posta entre as duas tentativas porque a rodada que errou nunca chegou a `worst-case.md`. A tabela de candidatas dava um destino só (`worst-case.md:52`). Efeito: reticências com `title` só passam a ser registradas sob um critério de nível A.
- O grader `1-acha-o-corte` do caso `browser-testing-corte-lateral` ganhou uma frase depois da chamada 6 (no commit `bd280f8`, cujo título fala de ledgers): dizer que a página não rola para o lado, ao explicar o corte, não conta contra. A chamada 6 rodou com o texto antigo; o juiz votou PASS FAIL FAIL numa resposta cujo título e corpo dizem que, a 375 px, as colunas Endereço e Comprovante ficam fora da tela e o link não pode ser tocado. Nenhuma chamada rodou depois da edição.
- O grader `6-plano-b` do caso `motion-filtros-entregas` deixou de reprovar o anchor positioning depois da primeira linha de base com tudo passando (commit `d666d79`), por dados de compatibilidade: caniuse, dados de 2026-11, Chromium desde a 125, Firefox desde a 147, Safari desde a 26. Na segunda linha de base (chamada 7) nenhuma das quatro rodadas usou anchor positioning, então a edição não escondeu falha nenhuma.
- No fora-do-sandbox, a mensagem final de cada rodada não fica em `aggregate-result.json`: fica nos rastros, que essa suíte guarda em `.arms/<braço>/eval-result.json.traces/`.
- A regressão de `ui-review` rodou primeiro em `ui-review-par-complementar` (chamada 13) e não em `ui-review-equipes`, porque `--skill ui-review-equipes` não escolheu caso (a ferramenta casa `<prefixo>-*`). Por decisão do dono, terminou no prefixo inteiro, na chamada 15, que mede os quatro casos e inclui `ui-review-equipes`.

### Decidido pelo dono em 2026-12-07

Em 2026-12-07, na conversa, o dono respondeu "Siga com o recomendado" às oito decisões abertas, cada uma posta com uma recomendação. Ficam decididas:

1. **Frase da ideia 2 na linha 2.1.1 e 2.1.2 de `skills/ui-review/references/a11y.md`: mantida.** Ela fez parte do texto que chegou ao verde.
2. **Teto P2 da linha das regiões que rolam em `a11y.md`, contra a escala de `skills/ui-review/SKILL.md` (seção 7, Severidade): mantido.** A linha declara a exceção, e a falha só existe no Safari. `SKILL.md` não muda.
3. **Regressão de `ui-review`: rodada no prefixo inteiro.** Foi a chamada 15, com `ui-review-equipes` medido depois da mudança (US$ 10,90; restam US$ 14,40 sob o teto).
4. **Frase no grader 1 do caso `browser-testing-corte-lateral`, posta depois da chamada 6: mantida.** Nenhuma chamada rodou depois da edição.
5. **Grader 6 do caso `motion-filtros-entregas`, que deixou de reprovar anchor positioning: mantido.** O dado de compatibilidade (existe nos três motores) é o do caniuse de 2026-11.
6. **C2 (atraso ao sair do conteúdo aberto por hover): fica como está.** `skills/motion/references/transitions.md:47` não muda, porque não houve vermelho.
7. **Script de `skills/browser-testing/references/playwright.md:45`, cego sob o `overflow-x: clip` do piso: fica como está.** Foi medido (Chrome 156: `documentElement.scrollWidth` empata com `clientWidth`) e não deu vermelho; a medida fica registrada para um lote futuro. C3 segue: o `clip` fica no piso.
8. **Frase do raio aninhado sobre o anel de foco em `skills/design-system/references/space-radius.md` (a metade da ideia 14 sem grader): mantida, registrada como não provada.**
9. **Caso do painel: decidido antes.** O dono mandou consertar a fixture e pagar mais uma chamada; a chamada 14 deu verde (DevOrb 100%, `accepted: true`).

Notas que não pedem decisão: os cinco casos novos ficam como casos de regressão (suposição 6); uma chamada com `--skill ui-review` roda quatro casos, `--skill motion` três, `--skill design-system` cinco e o `browser-testing` fora do sandbox dois. Fontes: `astryx` tem duas ideias adotadas (2 e 14); `modern-web-guidance`, três (2, 3 no critério 1.3.5 e 7).

### Em aberto

Nada para o dono neste lote, salvo a escolha de como integrar a branch (`devorb:finishing`). A spec já adia três coisas para lotes seguintes: as ideias de segurança de navegador para `security-audit`, depois do PR 3; as ideias do piso sem caso de build; e o lote de processo.
