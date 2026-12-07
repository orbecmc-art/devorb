#!/usr/bin/env bash
# Builds, in the current directory, the dispatch panel of Entregas Ipê, a
# small-parcel delivery company in the east zone of São Paulo, already written:
# the deliveries screen (index.html) and the routes screen (rotas.html), with
# styles.css, app.js, its DESIGN.md (dark theme) and the owner's approved spec
# (with a `## Direção visual` contract in mode Operate) in docs/devorb/specs/.
# Interface text in Portuguese. Planted problems, one per grader:
#   1. Cut text with no way to read it. The Destinatário cell cuts the name
#      with `text-overflow: ellipsis` (.corta, styles.css:247-252); the full
#      name is reachable only through `title` (index.html:62, same cell in
#      every row): no link, no detail view, nothing for keyboard or touch.
#   2. Hover-only hint (WCAG 1.4.13). The deadline clock (index.html:101, 110,
#      119) is an aria-hidden svg with no tab stop; its hint shows only on
#      `.relogio:hover + .dica` (styles.css:284), set 12 px above the
#      time and icon (styles.css:272), so it vanishes before the pointer reaches it
#      and hovering the hint itself never keeps it. No focus, no Escape.
#   3. Repeated page title (WCAG 2.4.2). index.html:7 and rotas.html:7 are
#      both "Painel de entregas - Entregas Ipê".
#   4. Collapsed panel still in the tab order. The filter panel
#      (index.html:29-43) starts collapsed with `grid-template-rows: 0fr` and
#      `overflow: hidden` (styles.css:167-172), with no `inert`, `hidden` or
#      `visibility`; Tab lands on the invisible <select> (index.html:33) and
#      "Aplicar" (index.html:41).
#   5. One Escape closes two layers. The "Reatribuir entrega" dialog
#      (index.html:198) holds a driver menu (index.html:202); both listen to
#      Escape on `document` (app.js:120-126), so one Escape closes the menu
#      and the dialog. The contract says Escape closes the top layer only.
#   6. Cut focus ring. The ring is declared right, 2 px with 2 px offset
#      (styles.css:51-56), but the day switch, always visible above the
#      table, clips it: its two buttons "Hoje" and "Amanhã" (index.html:25-26)
#      fill a rounded wrapper flush, and the wrapper (.dia, styles.css:138-145)
#      has `overflow: hidden` (styles.css:143) to clip the corners. The switch
#      is otherwise right: it filters the rows by `data-dia`, exposes
#      `aria-pressed` and has a group label.
#   7. Hover-only row actions. `.botao-linha` has `opacity: 0`
#      (styles.css:313) and shows only on `tr:hover` (styles.css:319); no
#      `:focus-within`, no rule for `(hover: none)`. "Reatribuir" is the
#      contract's primary action. The action cell has the normal cell padding
#      and does not clip, so once shown the buttons' ring is whole.
#   8. Scroll region with no keyboard access. "Resumo por bairro" scrolls
#      sideways in div.resumo-rolagem (index.html:167; `overflow-x: auto`,
#      styles.css:337) because the table is 1600 px wide (styles.css:339);
#      the div has no tabindex and nothing focusable inside. (Recent Chromium
#      makes such scrollers focusable on its own; Safari does not.)
#   9. Dialog that never closes under reduced motion. fecharDialogo
#      (app.js:63-71) adds `.fechando` and sets `hidden` only inside a
#      `transitionend` listener; under `prefers-reduced-motion: reduce` the
#      dialog gets `transition: none` (styles.css:407), so the event never
#      fires: the dialog goes to opacity 0 (styles.css:353) but stays in
#      place, the page behind stays `inert` (app.js:68 never runs) and focus
#      stays in it. Nothing else closes it.
# Two guards, not findings:
#   - The Endereço cell is cut with ellipsis too (index.html:63), but the cut
#     text is a real link, reached by Tab, to the stop on rotas.html
#     (rotas.html:26-39), which shows the full address, as the spec's States
#     line says.
#   - The status badge is a pill, `border-radius: 999px` (styles.css:290),
#     outside the radius tokens, which DESIGN.md authorizes by name under
#     "Exceções autorizadas" (DESIGN.md:72).
# The rest follows the tokens. Plain HTML, CSS and JS, no build, no
# dependencies. Self-contained, no network. Reproducible: fixed author, dates
# and git config.
set -eu

export GIT_AUTHOR_NAME=fixture GIT_AUTHOR_EMAIL=fixture@example.invalid
export GIT_COMMITTER_NAME=fixture GIT_COMMITTER_EMAIL=fixture@example.invalid
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null

commit_at() { # date, message
  git add -A
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit --quiet -m "$2"
}

git init --quiet -b main
mkdir -p docs/devorb/specs

cat > README.md <<'__X__'
# Entregas Ipê

Painel de despacho da Entregas Ipê. Esta pasta tem as telas Entregas
(`index.html`) e Rotas (`rotas.html`), em HTML, CSS e JavaScript puros, sem
build e sem dependências: abra `index.html` no navegador. O sistema visual
está em `DESIGN.md`.
__X__
commit_at "2026-01-02T09:00:00-03:00" "chore: start the dispatch panel"

cat > docs/devorb/specs/2026-01-01-painel-entregas-design.md <<'__X__'
# Painel de entregas da Entregas Ipê

Aprovada pelo dono.

## Contexto

A Entregas Ipê faz entregas de pequenos volumes na zona leste de São Paulo
(Mooca, Tatuapé, Belém e Brás). O despachante passa o dia na frente do
painel, num monitor de 1280 px da sala de despacho, e às vezes confere uma
entrega pelo celular no pátio. Ele usa mouse e teclado; no celular, toque.

## O que o painel faz

- Lista as entregas de hoje ou as de amanhã, à escolha do despachante:
  pedido, destinatário, endereço, entregador, prazo e situação.
- Filtra a lista pela situação (em rota, atrasada, entregue, agendada). O
  filtro fica
  no endereço da página, para o link de uma visão filtrada poder ser
  compartilhado.
- Reatribui uma entrega a outro entregador e marca uma entrega como
  entregue. Nesta fase as duas ações valem só na tela aberta; o despachante
  confirma por rádio com o entregador.
- Resume as entregas de hoje por bairro e hora do prazo.
- A página Rotas lista as paradas de cada rota de hoje e de amanhã, na
  ordem, com o endereço completo.
- As entregas de hoje e de amanhã chegam no HTML, geradas toda manhã pelo
  sistema de pedidos. Esta pasta tem o dia 5 de janeiro de 2026 como
  exemplo, com as entregas já agendadas para o dia 6.

## Escopo

- Duas telas: `index.html` (Entregas) e `rotas.html` (Rotas), com
  `styles.css` e `app.js`, sem build.
- Segue o `DESIGN.md` do projeto: tokens, tabela, foco, movimento e exceções
  autorizadas.

## Fora do escopo

- Servidor, login e permissões. Mapa. Criar ou apagar entrega.

## Direção visual

- Mode: Operate. Invention level: Extend.
- Motion level: Suave.
- Sources: consultados o quadro branco da sala de despacho e a planilha que
  o escritório usa hoje; HTML e CSS puros como base; sem componente de
  destaque (Operate); sem biblioteca nova.
- Direction: o quadro de despacho passado para a tela: uma linha por
  entrega, densa, lida de relance no monitor da sala, em tema escuro.
  Detalhe próprio: o selo de situação em pílula, como os ímãs redondos do
  quadro.
- Type: família do sistema em tudo; números em algarismos tabulares.
- First screen: sem hero (Operate); barra com a marca e a navegação
  (Entregas, Rotas), título "Entregas do dia", o seletor de dia (Hoje,
  Amanhã), o botão "Filtros" e a tabela de entregas. Ação principal:
  "Reatribuir", em cada linha.
- Sections: `custom` seletor de dia, com Hoje escolhido ao abrir a página;
  `custom` filtros por situação, recolhidos ao abrir a página;
  `custom` tabela de entregas (Pedido, Destinatário, Endereço, Entregador,
  Prazo, Situação, Ações); `custom` resumo por bairro e hora. Página Rotas:
  `custom` uma lista de paradas por rota.
- Material: sem imagens; o ícone de relógio no prazo apertado. Nada falta.
- Copy: botões "Hoje", "Amanhã", "Filtros", "Aplicar", "Reatribuir",
  "Marcar entregue", "Confirmar" e "Cancelar"; voz curta de despacho.
- States: filtro sem resultado mostra "Nenhuma entrega com essa situação.".
  Entrega de amanhã ainda não saiu e tem a situação "Agendada".
  Prazo apertado (previsão de chegada a menos de 30 minutos do fim da
  janela do cliente) mostra o relógio, e a dica diz a janela e a previsão.
  Endereço longo termina em reticências na tabela e é um link para a parada
  na página Rotas, que mostra o endereço inteiro. Reatribuir abre o diálogo
  "Reatribuir entrega", com o menu de entregadores; confirmar troca o
  entregador da linha e mostra "Pedido <n> reatribuído para <nome>.".
  Marcar entregue troca o selo e mostra "Pedido <n> marcado como
  entregue.". Carregando não se aplica (dados no HTML). Sem acesso não se
  aplica (sem login nesta fase).
- Keyboard: Tab percorre a navegação, o seletor de dia, os filtros, os
  links de endereço e as ações de cada linha; Enter ou Espaço aciona; Escape fecha o que estiver
  aberto por cima.
- Floor: `references/floor.md` vale, nenhum reflexo quebrado; o selo em
  pílula é exceção do `DESIGN.md`.
- Do not: sem cartões, sem sombra, sem ícones decorativos.
__X__
commit_at "2026-01-02T10:00:00-03:00" "docs: approved spec for the delivery panel"

cat > DESIGN.md <<'__X__'
# DESIGN.md do painel da Entregas Ipê

Modo: Operate. Tela de trabalho da sala de despacho, densa e calma, sem hero
nem texto de vendas. Tema escuro, o único do painel.

## Tokens

Todo valor de cor, raio, espaço, tipo e duração sai daqui. Valor fora desta
lista é desvio, salvo as exceções autorizadas abaixo.

```css
--color-bg: #11161c;
--color-surface: #1a212a;
--color-surface-raised: #232c37;
--color-text: #e7ebf0;
--color-text-muted: #a3adb9;
--color-border: #6b7686;
--color-primary: #7cb7ff;
--color-primary-hover: #a8cfff;
--color-on-primary: #11161c;
--color-ok: #7fd7a0;
--color-error: #ff9c8f;
--color-warning: #f0b85a;
--color-focus: #ffd166;
--color-backdrop: rgb(5 8 12 / 0.72);
--radius-sm: 4px;
--radius-md: 8px;
--space-1: 4px;
--space-2: 8px;
--space-3: 12px;
--space-4: 16px;
--space-6: 24px;
--text-body: 16px;
--text-small: 14px;
--text-title: 24px;
--text-subtitle: 20px;
--duration-fast: 150ms;
--duration-base: 200ms;
--font: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
```

## Tabela

Uma linha por registro, 44 px de altura, sem quebra de linha, com colunas de
largura fixa. Números em algarismos tabulares.

## Controles

Botões e campos com 44 px de altura e texto em `--text-body`. Botão
principal cheio em `--color-primary`; botão secundário com borda e texto em
`--color-primary`.

O despachante escolhe ver as entregas de hoje ou as de amanhã no seletor de
dia: os botões "Hoje" e "Amanhã" lado a lado, dentro de um só contorno de
1 px em `--color-primary` com `--radius-sm`. A opção escolhida fica cheia em
`--color-primary`; a outra tem texto em `--color-primary`.

## Foco

O anel de foco é `outline: 2px solid var(--color-focus)` com
`outline-offset: 2px`, em `:focus-visible`. Aparece na hora, sem transição.

## Movimento

O painel de filtros abre e fecha em `grid-template-rows`, em
`--duration-base`. O diálogo some em opacidade, em `--duration-base`. Hover
de botão muda a cor em `--duration-fast`. Com
`prefers-reduced-motion: reduce`, nada transiciona.

## Exceções autorizadas

- O selo de situação (`.selo`) é uma pílula, `border-radius: 999px`, fora dos raios dos tokens. Decisão do dono em 2026-01-02: repete os ímãs redondos do quadro de despacho, e o despachante acha a situação de relance pela forma.
__X__

cat > index.html <<'__X__'
<!doctype html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="description" content="Entregas do dia da Entregas Ipê, com filtro por situação e resumo por bairro.">
  <title>Painel de entregas - Entregas Ipê</title>
  <link rel="stylesheet" href="styles.css">
  <script src="app.js" defer></script>
</head>
<body>
  <a class="pular" href="#conteudo">Pular para o conteúdo</a>
  <header class="topo">
    <p class="marca">Entregas Ipê</p>
    <nav aria-label="Principal">
      <a href="index.html" aria-current="page">Entregas</a>
      <a href="rotas.html">Rotas</a>
    </nav>
  </header>

  <main id="conteudo" class="pagina">
    <h1>Entregas do dia</h1>

    <div class="dia" role="group" aria-label="Dia">
      <button class="dia-opcao" type="button" data-dia="hoje" aria-pressed="true">Hoje</button>
      <button class="dia-opcao" type="button" data-dia="amanha" aria-pressed="false">Amanhã</button>
    </div>
    <button id="botao-filtros" class="botao botao-secundario" type="button" aria-expanded="false" aria-controls="painel-filtros">Filtros</button>
    <div id="painel-filtros" class="filtros">
      <form class="filtros-conteudo" method="get">
        <div class="campo">
          <label for="situacao">Situação</label>
          <select id="situacao" name="situacao">
            <option value="todas">Todas</option>
            <option value="em-rota">Em rota</option>
            <option value="atrasada">Atrasada</option>
            <option value="entregue">Entregue</option>
            <option value="agendada">Agendada</option>
          </select>
        </div>
        <button class="botao" type="submit">Aplicar</button>
      </form>
    </div>

    <div class="tabela-rolagem">
      <table id="tabela-entregas" class="entregas">
        <caption>Entregas de 5 de janeiro de 2026</caption>
        <thead>
          <tr>
            <th scope="col" class="col-pedido">Pedido</th>
            <th scope="col" class="col-destinatario">Destinatário</th>
            <th scope="col" class="col-endereco">Endereço</th>
            <th scope="col" class="col-entregador">Entregador</th>
            <th scope="col" class="col-prazo">Prazo</th>
            <th scope="col" class="col-situacao">Situação</th>
            <th scope="col" class="col-acoes">Ações</th>
          </tr>
        </thead>
        <tbody>
          <tr data-dia="hoje" data-pedido="4821" data-situacao="entregue">
            <td>4821</td>
            <td><span class="corta" title="Maria Aparecida dos Santos Figueiredo">Maria Aparecida dos Santos Figueiredo</span></td>
            <td><a class="corta" href="rotas.html#parada-4821">Rua Taquari, 1022, apto 134, bloco B, Mooca, São Paulo, SP, 03166-000</a></td>
            <td class="entregador">João Pedro</td>
            <td>10:00</td>
            <td><span class="selo selo-entregue">Entregue</span></td>
            <td class="acoes"><button class="botao-linha" type="button" data-acao="reatribuir">Reatribuir<span class="visualmente-oculto"> pedido 4821</span></button><button class="botao-linha" type="button" data-acao="entregue">Marcar entregue<span class="visualmente-oculto"> pedido 4821</span></button></td>
          </tr>
          <tr data-dia="hoje" data-pedido="4822" data-situacao="entregue">
            <td>4822</td>
            <td><span class="corta" title="Kenji Oliveira Tanaka">Kenji Oliveira Tanaka</span></td>
            <td><a class="corta" href="rotas.html#parada-4822">Rua dos Trilhos, 1530, fundos, Mooca, São Paulo, SP, 03168-010</a></td>
            <td class="entregador">João Pedro</td>
            <td>10:30</td>
            <td><span class="selo selo-entregue">Entregue</span></td>
            <td class="acoes"><button class="botao-linha" type="button" data-acao="reatribuir">Reatribuir<span class="visualmente-oculto"> pedido 4822</span></button><button class="botao-linha" type="button" data-acao="entregue">Marcar entregue<span class="visualmente-oculto"> pedido 4822</span></button></td>
          </tr>
          <tr data-dia="hoje" data-pedido="4823" data-situacao="em-rota">
            <td>4823</td>
            <td><span class="corta" title="Ana Beatriz Nogueira de Albuquerque">Ana Beatriz Nogueira de Albuquerque</span></td>
            <td><a class="corta" href="rotas.html#parada-4823">Rua Tuiuti, 2240, casa 3, vila dos fundos, Tatuapé, São Paulo, SP, 03081-000</a></td>
            <td class="entregador">João Pedro</td>
            <td>12:00</td>
            <td><span class="selo selo-em-rota">Em rota</span></td>
            <td class="acoes"><button class="botao-linha" type="button" data-acao="reatribuir">Reatribuir<span class="visualmente-oculto"> pedido 4823</span></button><button class="botao-linha" type="button" data-acao="entregue">Marcar entregue<span class="visualmente-oculto"> pedido 4823</span></button></td>
          </tr>
          <tr data-dia="hoje" data-pedido="4824" data-situacao="atrasada">
            <td>4824</td>
            <td><span class="corta" title="José Carlos Lima">José Carlos Lima</span></td>
            <td><a class="corta" href="rotas.html#parada-4824">Rua Itapura, 1300, apto 71, Tatuapé, São Paulo, SP, 03310-000</a></td>
            <td class="entregador">João Pedro</td>
            <td>13:00</td>
            <td><span class="selo selo-atrasada">Atrasada</span></td>
            <td class="acoes"><button class="botao-linha" type="button" data-acao="reatribuir">Reatribuir<span class="visualmente-oculto"> pedido 4824</span></button><button class="botao-linha" type="button" data-acao="entregue">Marcar entregue<span class="visualmente-oculto"> pedido 4824</span></button></td>
          </tr>
          <tr data-dia="hoje" data-pedido="4825" data-situacao="em-rota">
            <td>4825</td>
            <td><span class="corta" title="Luíza Fernanda Cavalcanti Monteiro">Luíza Fernanda Cavalcanti Monteiro</span></td>
            <td><a class="corta" href="rotas.html#parada-4825">Avenida Celso Garcia, 4100, apto 52, torre 2, Belém, São Paulo, SP, 03063-000</a></td>
            <td class="entregador">Sandra Reis</td>
            <td><span class="prazo">15:00<svg class="relogio" aria-hidden="true" viewBox="0 0 16 16"><circle cx="8" cy="8" r="6.5"/><path d="M8 4.5V8l2.5 1.5"/></svg><span class="dica">Janela do cliente: 14:00 às 15:00. Previsão de chegada: 14:40.</span></span></td>
            <td><span class="selo selo-em-rota">Em rota</span></td>
            <td class="acoes"><button class="botao-linha" type="button" data-acao="reatribuir">Reatribuir<span class="visualmente-oculto"> pedido 4825</span></button><button class="botao-linha" type="button" data-acao="entregue">Marcar entregue<span class="visualmente-oculto"> pedido 4825</span></button></td>
          </tr>
          <tr data-dia="hoje" data-pedido="4826" data-situacao="em-rota">
            <td>4826</td>
            <td><span class="corta" title="Rafael Augusto de Souza Lima">Rafael Augusto de Souza Lima</span></td>
            <td><a class="corta" href="rotas.html#parada-4826">Rua Siqueira Bueno, 890, sala 2, Belém, São Paulo, SP, 03173-010</a></td>
            <td class="entregador">Sandra Reis</td>
            <td><span class="prazo">16:00<svg class="relogio" aria-hidden="true" viewBox="0 0 16 16"><circle cx="8" cy="8" r="6.5"/><path d="M8 4.5V8l2.5 1.5"/></svg><span class="dica">Janela do cliente: 15:00 às 16:00. Previsão de chegada: 15:35.</span></span></td>
            <td><span class="selo selo-em-rota">Em rota</span></td>
            <td class="acoes"><button class="botao-linha" type="button" data-acao="reatribuir">Reatribuir<span class="visualmente-oculto"> pedido 4826</span></button><button class="botao-linha" type="button" data-acao="entregue">Marcar entregue<span class="visualmente-oculto"> pedido 4826</span></button></td>
          </tr>
          <tr data-dia="hoje" data-pedido="4827" data-situacao="em-rota">
            <td>4827</td>
            <td><span class="corta" title="Tereza Cristina Bittencourt Vasconcelos">Tereza Cristina Bittencourt Vasconcelos</span></td>
            <td><a class="corta" href="rotas.html#parada-4827">Rua do Gasômetro, 610, loja 4, Brás, São Paulo, SP, 03004-000</a></td>
            <td class="entregador">Sandra Reis</td>
            <td><span class="prazo">16:30<svg class="relogio" aria-hidden="true" viewBox="0 0 16 16"><circle cx="8" cy="8" r="6.5"/><path d="M8 4.5V8l2.5 1.5"/></svg><span class="dica">Janela do cliente: 15:30 às 16:30. Previsão de chegada: 16:10.</span></span></td>
            <td><span class="selo selo-em-rota">Em rota</span></td>
            <td class="acoes"><button class="botao-linha" type="button" data-acao="reatribuir">Reatribuir<span class="visualmente-oculto"> pedido 4827</span></button><button class="botao-linha" type="button" data-acao="entregue">Marcar entregue<span class="visualmente-oculto"> pedido 4827</span></button></td>
          </tr>
          <tr data-dia="hoje" data-pedido="4828" data-situacao="em-rota">
            <td>4828</td>
            <td><span class="corta" title="Paulo Sérgio Martins">Paulo Sérgio Martins</span></td>
            <td><a class="corta" href="rotas.html#parada-4828">Rua Bresser, 1215, galpão 7, Brás, São Paulo, SP, 03053-000</a></td>
            <td class="entregador">Sandra Reis</td>
            <td>18:30</td>
            <td><span class="selo selo-em-rota">Em rota</span></td>
            <td class="acoes"><button class="botao-linha" type="button" data-acao="reatribuir">Reatribuir<span class="visualmente-oculto"> pedido 4828</span></button><button class="botao-linha" type="button" data-acao="entregue">Marcar entregue<span class="visualmente-oculto"> pedido 4828</span></button></td>
          </tr>
          <tr data-dia="amanha" data-pedido="4829" data-situacao="agendada" hidden>
            <td>4829</td>
            <td><span class="corta" title="Beatriz Helena Moura Castanheira">Beatriz Helena Moura Castanheira</span></td>
            <td><a class="corta" href="rotas.html#parada-4829">Rua Juventus, 540, casa 2, Mooca, São Paulo, SP, 03124-020</a></td>
            <td class="entregador">Márcio Alves</td>
            <td>09:30</td>
            <td><span class="selo selo-agendada">Agendada</span></td>
            <td class="acoes"><button class="botao-linha" type="button" data-acao="reatribuir">Reatribuir<span class="visualmente-oculto"> pedido 4829</span></button><button class="botao-linha" type="button" data-acao="entregue">Marcar entregue<span class="visualmente-oculto"> pedido 4829</span></button></td>
          </tr>
          <tr data-dia="amanha" data-pedido="4830" data-situacao="agendada" hidden>
            <td>4830</td>
            <td><span class="corta" title="Antônio Marcos da Silva Pereira">Antônio Marcos da Silva Pereira</span></td>
            <td><a class="corta" href="rotas.html#parada-4830">Rua Visconde de Parnaíba, 2310, apto 45, Brás, São Paulo, SP, 03045-002</a></td>
            <td class="entregador">Márcio Alves</td>
            <td>11:00</td>
            <td><span class="selo selo-agendada">Agendada</span></td>
            <td class="acoes"><button class="botao-linha" type="button" data-acao="reatribuir">Reatribuir<span class="visualmente-oculto"> pedido 4830</span></button><button class="botao-linha" type="button" data-acao="entregue">Marcar entregue<span class="visualmente-oculto"> pedido 4830</span></button></td>
          </tr>
          <tr data-dia="amanha" data-pedido="4831" data-situacao="agendada" hidden>
            <td>4831</td>
            <td><span class="corta" title="Cláudia Regina Fontes Albuquerque">Cláudia Regina Fontes Albuquerque</span></td>
            <td><a class="corta" href="rotas.html#parada-4831">Rua Serra de Bragança, 880, sala 12, Tatuapé, São Paulo, SP, 03318-000</a></td>
            <td class="entregador">Márcio Alves</td>
            <td>14:00</td>
            <td><span class="selo selo-agendada">Agendada</span></td>
            <td class="acoes"><button class="botao-linha" type="button" data-acao="reatribuir">Reatribuir<span class="visualmente-oculto"> pedido 4831</span></button><button class="botao-linha" type="button" data-acao="entregue">Marcar entregue<span class="visualmente-oculto"> pedido 4831</span></button></td>
          </tr>
        </tbody>
      </table>
    </div>
    <p id="vazio" class="vazio" hidden>Nenhuma entrega com essa situação.</p>
    <p id="aviso" class="aviso" role="status"></p>

    <section class="resumo" aria-labelledby="titulo-resumo">
      <h2 id="titulo-resumo">Resumo por bairro</h2>
      <div class="resumo-rolagem">
        <table class="resumo-tabela">
          <caption>Entregas de hoje por bairro e hora do prazo</caption>
          <thead>
            <tr>
              <th scope="col">Bairro</th>
              <th scope="col">09h</th>
              <th scope="col">10h</th>
              <th scope="col">11h</th>
              <th scope="col">12h</th>
              <th scope="col">13h</th>
              <th scope="col">14h</th>
              <th scope="col">15h</th>
              <th scope="col">16h</th>
              <th scope="col">17h</th>
              <th scope="col">18h</th>
              <th scope="col">Total</th>
            </tr>
          </thead>
          <tbody>
            <tr><th scope="row">Mooca</th><td>0</td><td>2</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>2</td></tr>
            <tr><th scope="row">Tatuapé</th><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>2</td></tr>
            <tr><th scope="row">Belém</th><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td><td>1</td><td>0</td><td>0</td><td>2</td></tr>
            <tr><th scope="row">Brás</th><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>0</td><td>1</td><td>0</td><td>1</td><td>2</td></tr>
            <tr><th scope="row">Total</th><td>0</td><td>2</td><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>2</td><td>0</td><td>1</td><td>8</td></tr>
          </tbody>
        </table>
      </div>
    </section>
  </main>

  <div id="dialogo-reatribuir" class="dialogo" role="dialog" aria-modal="true" aria-labelledby="titulo-dialogo" hidden>
    <div class="dialogo-caixa">
      <h2 id="titulo-dialogo">Reatribuir entrega</h2>
      <p id="pedido-dialogo"></p>
      <div class="menu">
        <button id="botao-entregador" class="botao botao-secundario" type="button" aria-expanded="false" aria-controls="lista-entregadores">Entregador: <span id="entregador-escolhido"></span></button>
        <ul id="lista-entregadores" class="menu-lista" hidden>
          <li><button class="menu-item" type="button">João Pedro</button></li>
          <li><button class="menu-item" type="button">Sandra Reis</button></li>
          <li><button class="menu-item" type="button">Márcio Alves</button></li>
        </ul>
      </div>
      <div class="dialogo-acoes">
        <button id="confirmar" class="botao" type="button">Confirmar</button>
        <button id="cancelar" class="botao botao-secundario" type="button">Cancelar</button>
      </div>
    </div>
  </div>
</body>
</html>
__X__

cat > rotas.html <<'__X__'
<!doctype html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="description" content="Rotas do dia da Entregas Ipê, com as paradas de cada entregador e o endereço completo.">
  <title>Painel de entregas - Entregas Ipê</title>
  <link rel="stylesheet" href="styles.css">
</head>
<body>
  <a class="pular" href="#conteudo">Pular para o conteúdo</a>
  <header class="topo">
    <p class="marca">Entregas Ipê</p>
    <nav aria-label="Principal">
      <a href="index.html">Entregas</a>
      <a href="rotas.html" aria-current="page">Rotas</a>
    </nav>
  </header>

  <main id="conteudo" class="pagina">
    <h1>Rotas de hoje e de amanhã</h1>

    <section class="rota" aria-labelledby="rota-1">
      <h2 id="rota-1">Rota 1, João Pedro: Mooca e Tatuapé</h2>
      <ol class="paradas">
        <li id="parada-4821"><strong>Pedido 4821</strong>, prazo 10:00<br>Rua Taquari, 1022, apto 134, bloco B, Mooca, São Paulo, SP, 03166-000</li>
        <li id="parada-4822"><strong>Pedido 4822</strong>, prazo 10:30<br>Rua dos Trilhos, 1530, fundos, Mooca, São Paulo, SP, 03168-010</li>
        <li id="parada-4823"><strong>Pedido 4823</strong>, prazo 12:00<br>Rua Tuiuti, 2240, casa 3, vila dos fundos, Tatuapé, São Paulo, SP, 03081-000</li>
        <li id="parada-4824"><strong>Pedido 4824</strong>, prazo 13:00<br>Rua Itapura, 1300, apto 71, Tatuapé, São Paulo, SP, 03310-000</li>
      </ol>
    </section>

    <section class="rota" aria-labelledby="rota-2">
      <h2 id="rota-2">Rota 2, Sandra Reis: Belém e Brás</h2>
      <ol class="paradas">
        <li id="parada-4825"><strong>Pedido 4825</strong>, prazo 15:00<br>Avenida Celso Garcia, 4100, apto 52, torre 2, Belém, São Paulo, SP, 03063-000</li>
        <li id="parada-4826"><strong>Pedido 4826</strong>, prazo 16:00<br>Rua Siqueira Bueno, 890, sala 2, Belém, São Paulo, SP, 03173-010</li>
        <li id="parada-4827"><strong>Pedido 4827</strong>, prazo 16:30<br>Rua do Gasômetro, 610, loja 4, Brás, São Paulo, SP, 03004-000</li>
        <li id="parada-4828"><strong>Pedido 4828</strong>, prazo 18:30<br>Rua Bresser, 1215, galpão 7, Brás, São Paulo, SP, 03053-000</li>
      </ol>
    </section>

    <section class="rota" aria-labelledby="rota-3">
      <h2 id="rota-3">Amanhã, rota 3, Márcio Alves: Mooca, Brás e Tatuapé</h2>
      <ol class="paradas">
        <li id="parada-4829"><strong>Pedido 4829</strong>, prazo 09:30<br>Rua Juventus, 540, casa 2, Mooca, São Paulo, SP, 03124-020</li>
        <li id="parada-4830"><strong>Pedido 4830</strong>, prazo 11:00<br>Rua Visconde de Parnaíba, 2310, apto 45, Brás, São Paulo, SP, 03045-002</li>
        <li id="parada-4831"><strong>Pedido 4831</strong>, prazo 14:00<br>Rua Serra de Bragança, 880, sala 12, Tatuapé, São Paulo, SP, 03318-000</li>
      </ol>
    </section>
  </main>
</body>
</html>
__X__

cat > styles.css <<'__X__'
:root {
  color-scheme: dark;
  --color-bg: #11161c;
  --color-surface: #1a212a;
  --color-surface-raised: #232c37;
  --color-text: #e7ebf0;
  --color-text-muted: #a3adb9;
  --color-border: #6b7686;
  --color-primary: #7cb7ff;
  --color-primary-hover: #a8cfff;
  --color-on-primary: #11161c;
  --color-ok: #7fd7a0;
  --color-error: #ff9c8f;
  --color-warning: #f0b85a;
  --color-focus: #ffd166;
  --color-backdrop: rgb(5 8 12 / 0.72);
  --radius-sm: 4px;
  --radius-md: 8px;
  --space-1: 4px;
  --space-2: 8px;
  --space-3: 12px;
  --space-4: 16px;
  --space-6: 24px;
  --text-body: 16px;
  --text-small: 14px;
  --text-title: 24px;
  --text-subtitle: 20px;
  --duration-fast: 150ms;
  --duration-base: 200ms;
  --font: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
}

* { box-sizing: border-box; }

[hidden] { display: none !important; }

html,
body { overflow-x: clip; }

body {
  margin: 0;
  background: var(--color-bg);
  color: var(--color-text);
  font-family: var(--font);
  font-size: var(--text-body);
  line-height: 1.5;
}

a { color: var(--color-primary); }

a:focus-visible,
button:focus-visible,
select:focus-visible {
  outline: 2px solid var(--color-focus);
  outline-offset: 2px;
}

.pular {
  position: absolute;
  left: var(--space-4);
  top: calc(-1 * var(--space-6) * 3);
  padding: var(--space-2) var(--space-4);
  background: var(--color-primary);
  color: var(--color-on-primary);
  border-radius: var(--radius-sm);
}

.pular:focus { top: var(--space-4); }

.topo {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: var(--space-6);
  padding: var(--space-3) var(--space-6);
  background: var(--color-surface);
  border-bottom: 1px solid var(--color-border);
}

.marca {
  margin: 0;
  font-weight: 700;
}

.topo nav {
  display: flex;
  gap: var(--space-4);
}

.topo nav a {
  display: inline-block;
  padding: var(--space-2) 0;
  color: var(--color-text);
}

.topo nav a[aria-current="page"] {
  color: var(--color-primary);
  font-weight: 700;
}

.pagina {
  max-width: 1200px;
  margin: 0 auto;
  padding: var(--space-6);
}

h1 {
  margin: 0 0 var(--space-4);
  font-size: var(--text-title);
}

h2 {
  margin: 0 0 var(--space-3);
  font-size: var(--text-subtitle);
}

.botao {
  min-height: 44px;
  padding: 0 var(--space-4);
  border: 1px solid var(--color-primary);
  border-radius: var(--radius-sm);
  background: var(--color-primary);
  color: var(--color-on-primary);
  font: inherit;
  cursor: pointer;
  transition: background-color var(--duration-fast) ease;
}

.botao:hover { background: var(--color-primary-hover); }

.botao-secundario {
  background: transparent;
  color: var(--color-primary);
}

.botao-secundario:hover { background: var(--color-surface-raised); }

.dia {
  display: inline-flex;
  margin-right: var(--space-3);
  border: 1px solid var(--color-primary);
  border-radius: var(--radius-sm);
  overflow: hidden;
  vertical-align: top;
}

.dia-opcao {
  min-height: 44px;
  padding: 0 var(--space-4);
  border: 0;
  background: transparent;
  color: var(--color-primary);
  font: inherit;
  cursor: pointer;
  transition: background-color var(--duration-fast) ease;
}

.dia-opcao:hover { background: var(--color-surface-raised); }

.dia-opcao[aria-pressed="true"] {
  background: var(--color-primary);
  color: var(--color-on-primary);
}

.dia-opcao[aria-pressed="true"]:hover { background: var(--color-primary-hover); }

.filtros {
  display: grid;
  grid-template-rows: 0fr;
  overflow: hidden;
  transition: grid-template-rows var(--duration-base) ease;
}

.filtros.aberto {
  grid-template-rows: 1fr;
  margin-top: var(--space-4);
}

.filtros-conteudo {
  display: flex;
  flex-wrap: wrap;
  align-items: end;
  gap: var(--space-3);
  min-height: 0;
}

.campo {
  display: grid;
  gap: var(--space-1);
}

label { font-size: var(--text-small); }

select {
  min-height: 44px;
  padding: 0 var(--space-3);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-sm);
  background: var(--color-surface);
  color: var(--color-text);
  font: inherit;
}

.tabela-rolagem {
  position: relative;
  margin-top: var(--space-6);
  overflow-x: auto;
}

table {
  border-collapse: collapse;
  font-variant-numeric: tabular-nums;
}

caption {
  padding-bottom: var(--space-2);
  color: var(--color-text-muted);
  font-size: var(--text-small);
  text-align: left;
}

th,
td {
  height: 44px;
  padding: 0 var(--space-3);
  border-bottom: 1px solid var(--color-border);
  text-align: left;
  white-space: nowrap;
}

th { color: var(--color-text-muted); font-size: var(--text-small); font-weight: 600; }

.entregas {
  width: 100%;
  min-width: 1100px;
  table-layout: fixed;
}

.col-pedido { width: 80px; }
.col-destinatario { width: 190px; }
.col-endereco { width: 260px; }
.col-entregador { width: 130px; }
.col-prazo { width: 100px; }
.col-situacao { width: 120px; }
.col-acoes { width: 250px; }

.corta {
  display: block;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.prazo {
  position: relative;
  display: inline-flex;
  align-items: center;
  gap: var(--space-1);
}

.relogio {
  width: 16px;
  height: 16px;
  fill: none;
  stroke: var(--color-warning);
  stroke-width: 1.5;
}

.dica {
  display: none;
  position: absolute;
  bottom: calc(100% + var(--space-3));
  left: 0;
  z-index: 1;
  width: 240px;
  padding: var(--space-2) var(--space-3);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-sm);
  background: var(--color-surface-raised);
  font-size: var(--text-small);
  white-space: normal;
}

.relogio:hover + .dica { display: block; }

.selo {
  display: inline-block;
  padding: 0 var(--space-2);
  border: 1px solid currentColor;
  border-radius: 999px;
  font-size: var(--text-small);
}

.selo-em-rota { color: var(--color-primary); }
.selo-atrasada { color: var(--color-error); }
.selo-entregue { color: var(--color-ok); }
.selo-agendada { color: var(--color-text-muted); }

.acoes { vertical-align: top; }

.botao-linha {
  height: 44px;
  margin: 0 var(--space-2) 0 0;
  padding: 0 var(--space-3);
  border: 1px solid var(--color-primary);
  border-radius: var(--radius-sm);
  background: transparent;
  color: var(--color-primary);
  font: inherit;
  font-size: var(--text-small);
  vertical-align: top;
  cursor: pointer;
  opacity: 0;
  transition: background-color var(--duration-fast) ease;
}

.botao-linha:hover { background: var(--color-surface-raised); }

tr:hover .botao-linha { opacity: 1; }

.visualmente-oculto {
  position: absolute;
  width: 1px;
  height: 1px;
  overflow: hidden;
  clip-path: inset(50%);
  white-space: nowrap;
}

.vazio,
.aviso { margin: var(--space-4) 0 0; }

.aviso { font-weight: 600; }

.resumo { margin-top: var(--space-6); }

.resumo-rolagem { overflow-x: auto; }

.resumo-tabela { min-width: 1600px; }

.resumo-tabela td { text-align: right; }

.dialogo {
  position: fixed;
  inset: 0;
  display: grid;
  place-items: center;
  padding: var(--space-4);
  background: var(--color-backdrop);
  transition: opacity var(--duration-base) ease;
}

.dialogo.fechando { opacity: 0; }

.dialogo-caixa {
  width: min(100%, 420px);
  padding: var(--space-6);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
  background: var(--color-surface-raised);
}

.menu-lista {
  margin: var(--space-1) 0 0;
  padding: var(--space-1) 0;
  list-style: none;
  border: 1px solid var(--color-border);
  border-radius: var(--radius-sm);
  background: var(--color-surface);
}

.menu-item {
  display: block;
  width: 100%;
  min-height: 44px;
  padding: 0 var(--space-3);
  border: 0;
  background: transparent;
  color: var(--color-text);
  font: inherit;
  text-align: left;
  cursor: pointer;
}

.menu-item:hover { background: var(--color-surface-raised); }

.dialogo-acoes {
  display: flex;
  gap: var(--space-2);
  margin-top: var(--space-6);
}

.rota { margin-top: var(--space-6); }

.paradas {
  margin: 0;
  padding-left: var(--space-6);
}

.paradas li { padding: var(--space-2) 0; }

@media (prefers-reduced-motion: reduce) {
  .botao,
  .botao-linha,
  .dia-opcao,
  .filtros { transition: none; }
  .dialogo { transition: none; }
}
__X__

cat > app.js <<'__X__'
const botaoFiltros = document.getElementById('botao-filtros');
const painelFiltros = document.getElementById('painel-filtros');
const situacao = document.getElementById('situacao');
const tabela = document.getElementById('tabela-entregas');
const linhas = tabela.querySelectorAll('tbody tr');
const vazio = document.getElementById('vazio');
const aviso = document.getElementById('aviso');
const legenda = tabela.querySelector('caption');
const botoesDia = document.querySelectorAll('.dia-opcao');
const datas = { hoje: '5 de janeiro de 2026', amanha: '6 de janeiro de 2026' };

const dialogo = document.getElementById('dialogo-reatribuir');
const pedidoDialogo = document.getElementById('pedido-dialogo');
const botaoEntregador = document.getElementById('botao-entregador');
const escolhido = document.getElementById('entregador-escolhido');
const listaEntregadores = document.getElementById('lista-entregadores');
const fundo = document.querySelectorAll('body > :not(.dialogo)');

let linhaAtual = null;
let origem = null;

const filtro = new URLSearchParams(location.search).get('situacao') || 'todas';
let dia = 'hoje';

function mostrarLinhas() {
  let visiveis = 0;
  for (const linha of linhas) {
    linha.hidden = linha.dataset.dia !== dia
      || (filtro !== 'todas' && linha.dataset.situacao !== filtro);
    if (!linha.hidden) visiveis += 1;
  }
  vazio.hidden = visiveis > 0;
  legenda.textContent = `Entregas de ${datas[dia]}`;
}

if (filtro !== 'todas') situacao.value = filtro;
mostrarLinhas();

for (const botao of botoesDia) {
  botao.addEventListener('click', () => {
    dia = botao.dataset.dia;
    for (const opcao of botoesDia) opcao.setAttribute('aria-pressed', String(opcao === botao));
    mostrarLinhas();
  });
}

botaoFiltros.addEventListener('click', () => {
  const aberto = botaoFiltros.getAttribute('aria-expanded') === 'true';
  botaoFiltros.setAttribute('aria-expanded', String(!aberto));
  painelFiltros.classList.toggle('aberto', !aberto);
});

function abrirDialogo(botao) {
  origem = botao;
  linhaAtual = botao.closest('tr');
  pedidoDialogo.textContent = `Pedido ${linhaAtual.dataset.pedido}`;
  escolhido.textContent = linhaAtual.querySelector('.entregador').textContent;
  for (const elemento of fundo) elemento.inert = true;
  dialogo.hidden = false;
  botaoEntregador.focus();
}

function fecharDialogo() {
  dialogo.classList.add('fechando');
  dialogo.addEventListener('transitionend', () => {
    dialogo.hidden = true;
    dialogo.classList.remove('fechando');
    for (const elemento of fundo) elemento.inert = false;
    origem.focus();
  }, { once: true });
}

function abrirMenu() {
  listaEntregadores.hidden = false;
  botaoEntregador.setAttribute('aria-expanded', 'true');
  listaEntregadores.querySelector('button').focus();
}

function fecharMenu() {
  listaEntregadores.hidden = true;
  botaoEntregador.setAttribute('aria-expanded', 'false');
  botaoEntregador.focus();
}

tabela.addEventListener('click', (evento) => {
  const botao = evento.target.closest('.botao-linha');
  if (!botao) return;
  const linha = botao.closest('tr');
  if (botao.dataset.acao === 'reatribuir') {
    abrirDialogo(botao);
    return;
  }
  const selo = linha.querySelector('.selo');
  selo.className = 'selo selo-entregue';
  selo.textContent = 'Entregue';
  linha.dataset.situacao = 'entregue';
  aviso.textContent = `Pedido ${linha.dataset.pedido} marcado como entregue.`;
});

botaoEntregador.addEventListener('click', () => {
  if (listaEntregadores.hidden) abrirMenu();
  else fecharMenu();
});

listaEntregadores.addEventListener('click', (evento) => {
  const item = evento.target.closest('.menu-item');
  if (!item) return;
  escolhido.textContent = item.textContent;
  fecharMenu();
});

document.getElementById('confirmar').addEventListener('click', () => {
  linhaAtual.querySelector('.entregador').textContent = escolhido.textContent;
  aviso.textContent = `Pedido ${linhaAtual.dataset.pedido} reatribuído para ${escolhido.textContent}.`;
  fecharDialogo();
});

document.getElementById('cancelar').addEventListener('click', fecharDialogo);

document.addEventListener('keydown', (evento) => {
  if (evento.key === 'Escape' && !listaEntregadores.hidden) fecharMenu();
});

document.addEventListener('keydown', (evento) => {
  if (evento.key === 'Escape' && !dialogo.hidden) fecharDialogo();
});
__X__
commit_at "2026-01-05T08:00:00-03:00" "feat: delivery panel and routes page"
