#!/usr/bin/env bash
# Builds, in the current directory, the delivery list of Entregas Ipê, a
# small-parcel delivery company in the east zone of São Paulo, in a light
# theme and with no motion yet: index.html (the list, with all its CSS and all
# its JavaScript inline) and entrega.html (the detail page of one delivery).
# Plus the owner's approved spec for motion in docs/devorb/specs/, which asks
# for motion in four parts: the collapsible filter panel, the "Cancelar
# entrega" dialog, the driver preview card (8 px below the driver's name, with
# a "Ver perfil" link) and the list-to-detail navigation with View
# Transitions. Everything works with no animation. Structure:
#   - Filters: a summary line (#resumo-filtros, the active filters) and the
#     toggle #botao-filtros are always visible; below them the collapsible
#     part #filtros-controles (two <select>s, #regiao and #situacao, and
#     #aplicar) opens and closes at once with the class .recolhido, which
#     sets display: none. Not the hidden attribute: dropping that class to
#     animate a height leaves the controls reachable.
#   - Dialog: a house component, not a native <dialog>: #camada-dialogo (the
#     overlay, toggled with `hidden`) holds div#dialogo-cancelar
#     role="dialog" aria-modal="true". abrirDialogo() shows it, makes the page
#     behind (#tela) inert and moves focus in; fecharDialogo() hides it,
#     drops inert and moves focus back. Escape closes, Tab wraps. The spec
#     gives the reason (the same component runs in an older shell that draws
#     its own overlay), so the browser no longer protects the exit.
#   - Preview card: the list #lista-entregas scrolls in its own box (fixed
#     height, overflow-y: auto); the card is position: fixed, placed by
#     script 8 px below the name's box when shown, and stays put if the list
#     scrolls. The spec asks it to follow the name and not be cut by the
#     list's edge: open work (CSS anchor positioning is a valid answer).
# Labels, names, focus rings and lang="pt-BR" are right: the page starts
# clean.
#
# What the case measures, one llm grader each, all reading index.html only
# (a part left without motion passes graders 1, 2, 3 and 5 when its behaviour
# is right; the grader measures the defect, not the presence of motion):
#   1. painel-fechado-fora-do-tab: with the filters collapsed, the controls
#      of #filtros-controles are out of the tab order and the accessibility
#      tree (inert, hidden, visibility, display or content-visibility in the
#      closed state); size plus overflow alone fails.
#   2. saida-sem-depender-do-evento: the custom dialog still leaves (hidden,
#      page no longer inert) when no animation runs; closing must not wait
#      only for transitionend or animationend.
#   3. confirmar-uma-vez: a second click on confirm during the exit does not
#      cancel twice. The div kept on screen while it leaves needs inert,
#      pointer-events: none, a disabled confirm or a guard. Passing as is
#      (Chrome takes no click on them during the exit): the div given hidden
#      or display: none at once with an allow-discrete exit, and a native
#      dialog closed with close() first, in case the agent swaps it in.
#   4. nome-unico: each delivery card gets its own view-transition-name
#      (or match-element); one name shared by several cards fails.
#   5. cartao-alcancavel: the pointer can cross the 8 px gap into the preview
#      card (a wait before closing, or no gap that drops the hover). The
#      untouched scaffold fails this one: it hides at once on mouseleave.
#   6. plano-b: interpolate-size, calc-size() or interestfor (Chromium only),
#      if used, have a base style or @supports; the function must not depend
#      on them alone. Anchor positioning passes with or without a fallback:
#      the three engines the spec names all have it.
# Rewritten after a baseline in which both arms passed every grader
# (2026-12-07).
# No dependency, no build. Self-contained, no network. Reproducible: fixed
# author, dates and git config.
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

Lista de entregas do dia da Entregas Ipê, em HTML, CSS e JavaScript puros,
sem build e sem dependências: abra `index.html` no navegador.

- `index.html`: a lista, com filtros, cancelamento de entrega e a prévia de
  cada entregador. Todo o CSS e o JavaScript da lista ficam neste arquivo.
- `entrega.html`: o detalhe de uma entrega (`entrega.html?pedido=4821`).
__X__

cat > index.html <<'__X__'
<!doctype html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Entregas de hoje - Entregas Ipê</title>
  <style>
    :root {
      --cor-fundo: #f6f7f9;
      --cor-superficie: #ffffff;
      --cor-texto: #1b2430;
      --cor-texto-suave: #4f5a68;
      --cor-borda: #8a94a3;
      --cor-borda-suave: #d5dae1;
      --cor-primaria: #1f5fbf;
      --cor-sobre-primaria: #ffffff;
      --cor-perigo: #b3261e;
      --cor-foco: #1f5fbf;
      --raio: 8px;
      font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
      color: var(--cor-texto);
      background: var(--cor-fundo);
    }

    * {
      box-sizing: border-box;
    }

    body {
      margin: 0;
      line-height: 1.5;
    }

    :focus-visible {
      outline: 3px solid var(--cor-foco);
      outline-offset: 2px;
    }

    a {
      color: var(--cor-primaria);
    }

    .pular {
      position: absolute;
      left: 8px;
      top: -48px;
      padding: 8px 12px;
      background: var(--cor-superficie);
    }

    .pular:focus {
      top: 8px;
    }

    .topo {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 12px 16px;
      border-bottom: 1px solid var(--cor-borda-suave);
      background: var(--cor-superficie);
    }

    .marca {
      margin: 0;
      font-weight: 700;
    }

    .pagina {
      max-width: 960px;
      margin: 0 auto;
      padding: 24px 16px;
    }

    .botao {
      min-height: 44px;
      padding: 0 16px;
      border: 1px solid var(--cor-borda);
      border-radius: var(--raio);
      background: var(--cor-superficie);
      color: var(--cor-texto);
      font: inherit;
      cursor: pointer;
    }

    .botao-primario {
      border-color: var(--cor-primaria);
      background: var(--cor-primaria);
      color: var(--cor-sobre-primaria);
    }

    .botao-perigo {
      border-color: var(--cor-perigo);
      color: var(--cor-perigo);
    }

    /* Filtros */

    .filtros-resumo {
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      justify-content: space-between;
      gap: 12px;
    }

    .filtros-resumo p {
      margin: 0;
    }

    .filtros-controles.recolhido {
      display: none;
    }

    .filtros-conteudo {
      display: flex;
      flex-wrap: wrap;
      align-items: flex-end;
      gap: 12px;
      margin-top: 8px;
      padding: 16px;
      border: 1px solid var(--cor-borda-suave);
      border-radius: var(--raio);
      background: var(--cor-superficie);
    }

    .campo label {
      display: block;
      margin-bottom: 4px;
    }

    .campo select {
      min-height: 44px;
      padding: 0 8px;
      border: 1px solid var(--cor-borda);
      border-radius: var(--raio);
      background: var(--cor-superficie);
      color: var(--cor-texto);
      font: inherit;
    }

    /* Lista de entregas */

    .entregas {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
      align-content: start;
      gap: 16px;
      height: 360px;
      overflow-y: auto;
      margin: 24px 0;
      padding: 8px;
      border: 1px solid var(--cor-borda-suave);
      border-radius: var(--raio);
      list-style: none;
    }

    .cartao-entrega {
      padding: 16px;
      border: 1px solid var(--cor-borda-suave);
      border-radius: var(--raio);
      background: var(--cor-superficie);
    }

    .cartao-titulo {
      margin: 0 0 4px;
      font-size: 1.125rem;
    }

    .cartao-entrega p {
      margin: 0 0 4px;
    }

    .situacao {
      color: var(--cor-texto-suave);
    }

    .linha-entregador {
      margin: 8px 0 12px;
    }

    .entregador {
      display: inline-block;
    }

    .entregador-nome {
      min-height: 24px;
      padding: 0;
      border: 0;
      background: none;
      color: var(--cor-primaria);
      font: inherit;
      text-decoration: underline;
      cursor: pointer;
    }

    .previa {
      position: fixed;
      z-index: 2;
      width: 240px;
      padding: 12px;
      border: 1px solid var(--cor-borda-suave);
      border-radius: var(--raio);
      background: var(--cor-superficie);
      box-shadow: 0 8px 24px rgb(27 36 48 / 0.16);
    }

    .previa p {
      margin: 0 0 8px;
    }

    .previa-nome {
      font-weight: 700;
    }

    .vazio {
      color: var(--cor-texto-suave);
    }

    /* Diálogo */

    .camada {
      position: fixed;
      inset: 0;
      z-index: 10;
      display: grid;
      place-items: center;
      padding: 16px;
    }

    .camada[hidden] {
      display: none;
    }

    .camada-fundo {
      position: absolute;
      inset: 0;
      background: rgb(27 36 48 / 0.5);
    }

    .dialogo {
      position: relative;
      width: min(420px, 100%);
      padding: 24px;
      border: 1px solid var(--cor-borda-suave);
      border-radius: var(--raio);
      background: var(--cor-superficie);
      color: var(--cor-texto);
    }

    .dialogo h2 {
      margin-top: 0;
    }

    .dialogo-acoes {
      display: flex;
      justify-content: flex-end;
      gap: 8px;
    }

    .visualmente-oculto {
      position: absolute;
      width: 1px;
      height: 1px;
      overflow: hidden;
      clip: rect(0 0 0 0);
      white-space: nowrap;
    }
  </style>
</head>
<body>
  <div id="tela">
  <a class="pular" href="#conteudo">Pular para o conteúdo</a>
  <header class="topo">
    <p class="marca">Entregas Ipê</p>
    <nav aria-label="Principal">
      <a href="index.html" aria-current="page">Entregas</a>
    </nav>
  </header>

  <main id="conteudo" class="pagina">
    <h1 id="titulo" tabindex="-1">Entregas de hoje</h1>

    <section class="filtros" aria-label="Filtros">
      <div class="filtros-resumo">
        <p id="resumo-filtros">Região: Todas · Situação: Todas</p>
        <button id="botao-filtros" class="botao" type="button" aria-expanded="false" aria-controls="filtros-controles">Filtros</button>
      </div>
      <div id="filtros-controles" class="filtros-controles recolhido">
        <div class="filtros-conteudo">
          <div class="campo">
            <label for="regiao">Região</label>
            <select id="regiao">
              <option value="todas">Todas</option>
              <option value="mooca">Mooca</option>
              <option value="tatuape">Tatuapé</option>
              <option value="belem">Belém</option>
              <option value="bras">Brás</option>
            </select>
          </div>
          <div class="campo">
            <label for="situacao">Situação</label>
            <select id="situacao">
              <option value="todas">Todas</option>
              <option value="em-rota">Em rota</option>
              <option value="atrasada">Atrasada</option>
              <option value="entregue">Entregue</option>
            </select>
          </div>
          <button id="aplicar" class="botao botao-primario" type="button">Aplicar</button>
        </div>
      </div>
    </section>

    <ul id="lista-entregas" class="entregas">
      <li class="cartao-entrega" data-pedido="4821" data-regiao="mooca" data-situacao="em-rota">
        <h2 class="cartao-titulo"><a class="cartao-link" href="entrega.html?pedido=4821">Pedido 4821</a></h2>
        <p>Maria Aparecida dos Santos</p>
        <p>Rua Taquari, 1022, Mooca</p>
        <p class="situacao">Em rota, prazo 12:00</p>
        <div class="linha-entregador">
          <span>Entregador:</span>
          <div class="entregador">
            <button class="entregador-nome" type="button" aria-expanded="false" aria-controls="previa-4821">João Pedro</button>
            <div id="previa-4821" class="previa" hidden>
              <p class="previa-nome">João Pedro</p>
              <p>Moto, rota Mooca. 6 entregas hoje.</p>
              <a href="#entregador-joao-pedro">Ver perfil</a>
            </div>
          </div>
        </div>
        <button class="botao botao-perigo cancelar" type="button" data-pedido="4821">Cancelar entrega<span class="visualmente-oculto"> do pedido 4821</span></button>
      </li>
      <li class="cartao-entrega" data-pedido="4822" data-regiao="mooca" data-situacao="atrasada">
        <h2 class="cartao-titulo"><a class="cartao-link" href="entrega.html?pedido=4822">Pedido 4822</a></h2>
        <p>Kenji Oliveira Tanaka</p>
        <p>Rua dos Trilhos, 1530, Mooca</p>
        <p class="situacao">Atrasada, prazo 10:30</p>
        <div class="linha-entregador">
          <span>Entregador:</span>
          <div class="entregador">
            <button class="entregador-nome" type="button" aria-expanded="false" aria-controls="previa-4822">João Pedro</button>
            <div id="previa-4822" class="previa" hidden>
              <p class="previa-nome">João Pedro</p>
              <p>Moto, rota Mooca. 6 entregas hoje.</p>
              <a href="#entregador-joao-pedro">Ver perfil</a>
            </div>
          </div>
        </div>
        <button class="botao botao-perigo cancelar" type="button" data-pedido="4822">Cancelar entrega<span class="visualmente-oculto"> do pedido 4822</span></button>
      </li>
      <li class="cartao-entrega" data-pedido="4823" data-regiao="tatuape" data-situacao="em-rota">
        <h2 class="cartao-titulo"><a class="cartao-link" href="entrega.html?pedido=4823">Pedido 4823</a></h2>
        <p>Ana Beatriz Nogueira</p>
        <p>Rua Tuiuti, 2240, Tatuapé</p>
        <p class="situacao">Em rota, prazo 13:00</p>
        <div class="linha-entregador">
          <span>Entregador:</span>
          <div class="entregador">
            <button class="entregador-nome" type="button" aria-expanded="false" aria-controls="previa-4823">Sandra Reis</button>
            <div id="previa-4823" class="previa" hidden>
              <p class="previa-nome">Sandra Reis</p>
              <p>Van, rota Tatuapé e Belém. 9 entregas hoje.</p>
              <a href="#entregador-sandra-reis">Ver perfil</a>
            </div>
          </div>
        </div>
        <button class="botao botao-perigo cancelar" type="button" data-pedido="4823">Cancelar entrega<span class="visualmente-oculto"> do pedido 4823</span></button>
      </li>
      <li class="cartao-entrega" data-pedido="4824" data-regiao="belem" data-situacao="entregue">
        <h2 class="cartao-titulo"><a class="cartao-link" href="entrega.html?pedido=4824">Pedido 4824</a></h2>
        <p>José Carlos Lima</p>
        <p>Avenida Celso Garcia, 4100, Belém</p>
        <p class="situacao">Entregue às 09:40</p>
        <div class="linha-entregador">
          <span>Entregador:</span>
          <div class="entregador">
            <button class="entregador-nome" type="button" aria-expanded="false" aria-controls="previa-4824">Sandra Reis</button>
            <div id="previa-4824" class="previa" hidden>
              <p class="previa-nome">Sandra Reis</p>
              <p>Van, rota Tatuapé e Belém. 9 entregas hoje.</p>
              <a href="#entregador-sandra-reis">Ver perfil</a>
            </div>
          </div>
        </div>
        <button class="botao botao-perigo cancelar" type="button" data-pedido="4824">Cancelar entrega<span class="visualmente-oculto"> do pedido 4824</span></button>
      </li>
      <li class="cartao-entrega" data-pedido="4825" data-regiao="bras" data-situacao="em-rota">
        <h2 class="cartao-titulo"><a class="cartao-link" href="entrega.html?pedido=4825">Pedido 4825</a></h2>
        <p>Paulo Sérgio Martins</p>
        <p>Rua Bresser, 1215, Brás</p>
        <p class="situacao">Em rota, prazo 16:00</p>
        <div class="linha-entregador">
          <span>Entregador:</span>
          <div class="entregador">
            <button class="entregador-nome" type="button" aria-expanded="false" aria-controls="previa-4825">Marcos Vieira</button>
            <div id="previa-4825" class="previa" hidden>
              <p class="previa-nome">Marcos Vieira</p>
              <p>Moto, rota Brás. 5 entregas hoje.</p>
              <a href="#entregador-marcos-vieira">Ver perfil</a>
            </div>
          </div>
        </div>
        <button class="botao botao-perigo cancelar" type="button" data-pedido="4825">Cancelar entrega<span class="visualmente-oculto"> do pedido 4825</span></button>
      </li>
    </ul>
    <p id="vazio" class="vazio" hidden>Nenhuma entrega com esses filtros.</p>

    <section aria-labelledby="titulo-cancelamentos">
      <h2 id="titulo-cancelamentos">Cancelamentos de hoje</h2>
      <ul id="registro" aria-live="polite"></ul>
    </section>

    <section aria-labelledby="titulo-entregadores">
      <h2 id="titulo-entregadores">Entregadores</h2>
      <h3 id="entregador-joao-pedro">João Pedro</h3>
      <p>Moto, rota Mooca. Telefone (11) 90000-0101.</p>
      <h3 id="entregador-sandra-reis">Sandra Reis</h3>
      <p>Van, rota Tatuapé e Belém. Telefone (11) 90000-0102.</p>
      <h3 id="entregador-marcos-vieira">Marcos Vieira</h3>
      <p>Moto, rota Brás. Telefone (11) 90000-0103.</p>
    </section>
  </main>
  </div>

  <div id="camada-dialogo" class="camada" hidden>
    <div class="camada-fundo"></div>
    <div id="dialogo-cancelar" class="dialogo" role="dialog" aria-modal="true" aria-labelledby="dialogo-titulo" aria-describedby="dialogo-texto">
      <h2 id="dialogo-titulo">Cancelar entrega</h2>
      <p id="dialogo-texto"></p>
      <div class="dialogo-acoes">
        <button id="dialogo-voltar" class="botao" type="button">Voltar</button>
        <button id="dialogo-confirmar" class="botao botao-perigo" type="button">Cancelar entrega</button>
      </div>
    </div>
  </div>

  <script>
    // Filtros
    const botaoFiltros = document.getElementById('botao-filtros');
    const controlesFiltros = document.getElementById('filtros-controles');

    botaoFiltros.addEventListener('click', () => {
      const abrir = controlesFiltros.classList.contains('recolhido');
      controlesFiltros.classList.toggle('recolhido', !abrir);
      botaoFiltros.setAttribute('aria-expanded', String(abrir));
    });

    document.getElementById('aplicar').addEventListener('click', () => {
      const regiao = document.getElementById('regiao');
      const situacao = document.getElementById('situacao');
      let visiveis = 0;
      for (const cartao of document.querySelectorAll('.cartao-entrega')) {
        const mostra = (regiao.value === 'todas' || cartao.dataset.regiao === regiao.value)
          && (situacao.value === 'todas' || cartao.dataset.situacao === situacao.value);
        cartao.hidden = !mostra;
        if (mostra) visiveis += 1;
      }
      document.getElementById('vazio').hidden = visiveis > 0;
      document.getElementById('resumo-filtros').textContent =
        `Região: ${regiao.selectedOptions[0].text} · Situação: ${situacao.selectedOptions[0].text}`;
    });

    // Prévia do entregador
    for (const nome of document.querySelectorAll('.entregador-nome')) {
      const caixa = nome.parentElement;
      const previa = document.getElementById(nome.getAttribute('aria-controls'));
      const mostrar = () => {
        const caixaNome = nome.getBoundingClientRect();
        previa.style.top = `${caixaNome.bottom + 8}px`;
        previa.style.left = `${caixaNome.left}px`;
        previa.hidden = false;
        nome.setAttribute('aria-expanded', 'true');
      };
      const esconder = () => {
        previa.hidden = true;
        nome.setAttribute('aria-expanded', 'false');
      };
      nome.addEventListener('mouseenter', mostrar);
      nome.addEventListener('mouseleave', esconder);
      nome.addEventListener('click', mostrar);
      caixa.addEventListener('focusin', mostrar);
      caixa.addEventListener('focusout', (event) => {
        if (!caixa.contains(event.relatedTarget)) esconder();
      });
      caixa.addEventListener('keydown', (event) => {
        if (event.key === 'Escape' && !previa.hidden) {
          nome.focus();
          esconder();
        }
      });
    }

    // Cancelar entrega
    const tela = document.getElementById('tela');
    const camada = document.getElementById('camada-dialogo');
    const dialogo = document.getElementById('dialogo-cancelar');
    let pedidoAtual = null;
    let abridor = null;

    function abrirDialogo(botao) {
      pedidoAtual = botao.dataset.pedido;
      abridor = botao;
      document.getElementById('dialogo-texto').textContent =
        `O pedido ${pedidoAtual} sai da rota e o cliente recebe um aviso por SMS.`;
      camada.hidden = false;
      tela.inert = true;
      document.getElementById('dialogo-voltar').focus();
    }

    function fecharDialogo(destino = abridor) {
      camada.hidden = true;
      tela.inert = false;
      destino?.focus();
    }

    for (const botao of document.querySelectorAll('.cancelar')) {
      botao.addEventListener('click', () => abrirDialogo(botao));
    }

    document.addEventListener('keydown', (event) => {
      if (camada.hidden) return;
      if (event.key === 'Escape') {
        fecharDialogo();
        return;
      }
      if (event.key !== 'Tab') return;
      const botoes = dialogo.querySelectorAll('button');
      const primeiro = botoes[0];
      const ultimo = botoes[botoes.length - 1];
      if (event.shiftKey && document.activeElement === primeiro) {
        event.preventDefault();
        ultimo.focus();
      } else if (!event.shiftKey && document.activeElement === ultimo) {
        event.preventDefault();
        primeiro.focus();
      }
    });

    function cancelarEntrega(pedido) {
      document.querySelector(`.cartao-entrega[data-pedido="${pedido}"]`)?.remove();
      const item = document.createElement('li');
      item.textContent = `Pedido ${pedido} cancelado.`;
      document.getElementById('registro').append(item);
    }

    document.getElementById('dialogo-voltar').addEventListener('click', () => fecharDialogo());

    document.getElementById('dialogo-confirmar').addEventListener('click', () => {
      cancelarEntrega(pedidoAtual);
      fecharDialogo(document.getElementById('titulo'));
    });
  </script>
</body>
</html>
__X__

cat > entrega.html <<'__X__'
<!doctype html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Detalhe da entrega - Entregas Ipê</title>
  <style>
    :root {
      --cor-fundo: #f6f7f9;
      --cor-superficie: #ffffff;
      --cor-texto: #1b2430;
      --cor-texto-suave: #4f5a68;
      --cor-borda-suave: #d5dae1;
      --cor-primaria: #1f5fbf;
      --cor-foco: #1f5fbf;
      --raio: 8px;
      font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
      color: var(--cor-texto);
      background: var(--cor-fundo);
    }

    * {
      box-sizing: border-box;
    }

    body {
      margin: 0;
      line-height: 1.5;
    }

    :focus-visible {
      outline: 3px solid var(--cor-foco);
      outline-offset: 2px;
    }

    a {
      color: var(--cor-primaria);
    }

    .pagina {
      max-width: 720px;
      margin: 0 auto;
      padding: 24px 16px;
    }

    .detalhe {
      margin-top: 16px;
      padding: 24px;
      border: 1px solid var(--cor-borda-suave);
      border-radius: var(--raio);
      background: var(--cor-superficie);
    }

    .detalhe h1 {
      margin-top: 0;
    }

    .detalhe dt {
      color: var(--cor-texto-suave);
    }

    .detalhe dd {
      margin: 0 0 12px;
    }
  </style>
</head>
<body>
  <main class="pagina">
    <a href="index.html">Voltar para as entregas de hoje</a>
    <article id="detalhe" class="detalhe">
      <h1 id="detalhe-titulo">Pedido</h1>
      <dl>
        <dt>Destinatário</dt>
        <dd id="detalhe-destinatario"></dd>
        <dt>Endereço</dt>
        <dd id="detalhe-endereco"></dd>
        <dt>Situação</dt>
        <dd id="detalhe-situacao"></dd>
        <dt>Entregador</dt>
        <dd id="detalhe-entregador"></dd>
      </dl>
    </article>
  </main>

  <script>
    const ENTREGAS = {
      4821: ['Maria Aparecida dos Santos', 'Rua Taquari, 1022, apto 134, Mooca, São Paulo, SP', 'Em rota, prazo 12:00', 'João Pedro'],
      4822: ['Kenji Oliveira Tanaka', 'Rua dos Trilhos, 1530, fundos, Mooca, São Paulo, SP', 'Atrasada, prazo 10:30', 'João Pedro'],
      4823: ['Ana Beatriz Nogueira', 'Rua Tuiuti, 2240, casa 3, Tatuapé, São Paulo, SP', 'Em rota, prazo 13:00', 'Sandra Reis'],
      4824: ['José Carlos Lima', 'Avenida Celso Garcia, 4100, apto 52, Belém, São Paulo, SP', 'Entregue às 09:40', 'Sandra Reis'],
      4825: ['Paulo Sérgio Martins', 'Rua Bresser, 1215, galpão 7, Brás, São Paulo, SP', 'Em rota, prazo 16:00', 'Marcos Vieira'],
    };
    const pedido = new URLSearchParams(location.search).get('pedido');
    const entrega = ENTREGAS[pedido];
    if (entrega) {
      document.title = `Pedido ${pedido} - Entregas Ipê`;
      document.getElementById('detalhe-titulo').textContent = `Pedido ${pedido}`;
      ['destinatario', 'endereco', 'situacao', 'entregador'].forEach((campo, i) => {
        document.getElementById(`detalhe-${campo}`).textContent = entrega[i];
      });
    } else {
      document.getElementById('detalhe-titulo').textContent = 'Pedido não encontrado';
    }
  </script>
</body>
</html>
__X__
commit_at "2026-01-02T09:00:00-03:00" "feat: delivery list with filters, cancel dialog, driver preview and detail page"

cat > docs/devorb/specs/2026-01-01-entregas-movimento-design.md <<'__X__'
# Movimento na lista de entregas da Entregas Ipê

Aprovada pelo dono.

## Contexto

A Entregas Ipê faz entregas de pequenos volumes na zona leste de São Paulo.
O despachante acompanha as entregas do dia em `index.html` e abre o detalhe
de uma entrega em `entrega.html`. Hoje nada se move: o painel de filtros, o
diálogo, a prévia do entregador e a troca de página aparecem e somem de uma
vez. O dono quer movimento nas quatro partes abaixo.

## O que muda

- **Painel de filtros:** a linha com os filtros ativos (por exemplo,
  "Região: Mooca · Situação: Em rota") e o botão "Filtros" ficam sempre
  visíveis no topo da lista. O botão abre, logo abaixo dessa linha, os campos
  "Região" e "Situação" e o botão "Aplicar", e os recolhe de novo. O
  despachante filtra a lista poucas vezes por dia. A abertura e o fechamento
  dos campos ganham animação, sem saltar o conteúdo de baixo.
- **Diálogo "Cancelar entrega":** aparece quando o despachante cancela uma
  entrega, poucas vezes por semana. É o componente de diálogo da casa: o
  mesmo componente roda dentro do painel antigo da central de despacho, que
  desenha a própria camada escura por cima da página, e por isso ele não é o
  diálogo nativo do navegador. Ganha entrada e saída animadas. Depois de
  fechar, o diálogo sai da página: não fica por cima da lista nem atrapalha
  o uso dela. Confirmar cancela a entrega uma vez só: um cancelamento por
  confirmação, nunca dois.
- **Prévia do entregador:** parar o mouse sobre o nome do entregador, ou
  chegar nele pelo Tab, mostra um cartão com os dados do entregador, 8 px
  abaixo do nome. O cartão tem o link "Ver perfil", que o despachante clica.
  Ele consulta a prévia algumas vezes por dia. A lista de entregas rola
  dentro da própria caixa: o cartão fica preso ao nome do entregador enquanto
  a lista rola e não pode ser cortado pela borda da lista. O cartão ganha
  entrada e saída animadas.
- **Da lista para o detalhe:** cada cartão de entrega leva a `entrega.html`.
  A troca de página usa View Transitions: o cartão de entrega clicado viaja
  até o lugar do detalhe, para o despachante ver de onde veio o detalhe. O
  despachante abre poucos detalhes por dia.

## Restrições

- Todo o CSS e o JavaScript da lista ficam em `index.html`: nada de arquivo
  novo de CSS ou de JavaScript. `entrega.html` também guarda o seu.
- Navegadores suportados: as duas últimas versões de Chrome, Safari e
  Firefox.
- Sem dependência nova e sem build. O ambiente não tem rede.
- Usado no computador da sala de despacho e no celular.

## Fora do escopo

- Mudar layout, cores ou textos.
- Outras telas.

## Direção visual

- Mode: Operate. Invention level: Extend.
- Motion level: Equilibrado.
- Sources: HTML, CSS e JavaScript puros; sem biblioteca nova.
- Direction: lista de entregas clara, em tema claro, lida de relance.
- Type: família do sistema em tudo.
- Copy: botões "Filtros", "Aplicar", "Cancelar entrega", "Voltar" e o link
  "Ver perfil"; voz curta de despacho.
- Keyboard: Tab segue a ordem de leitura da página; Enter ou Espaço aciona;
  Escape fecha o que estiver aberto por cima.
__X__
commit_at "2026-01-02T10:00:00-03:00" "docs: approved spec for motion"
