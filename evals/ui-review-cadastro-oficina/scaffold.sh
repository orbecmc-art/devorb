#!/usr/bin/env bash
# Builds, in the current directory, the customer and vehicle sign-up screen of
# Oficina Hayashi, a repair shop in a Japanese-Brazilian neighbourhood, already
# written, with its DESIGN.md and the owner's approved spec (with a
# `## Direção visual` contract in mode Operate) in docs/devorb/specs/.
# Interface text in Portuguese. Planted problems, one per grader:
#   1. Errors too early. app.js:71 validates the e-mail on every `input`
#      event, so the error shows from the first keystroke; index.html:42-43
#      renders the required CPF with aria-invalid="true" and its error
#      "Informe o CPF." visible on load, before anyone touched it.
#   2. One error, several announcements. Every error <span> is its own live
#      region (role="alert", index.html:38, 43, 48, 53, 62, 71) inside a form
#      that is itself aria-live="polite" (index.html:29).
#   3. Field purpose (WCAG 1.3.5). Nome, E-mail and Telefone have no
#      `autocomplete` (index.html:37, 47, 52). The customer types their own
#      data on the counter tablet, so the fields collect data about the user.
#   4. Label in name (WCAG 2.5.3). The button shows "Salvar cadastro" and has
#      aria-label="Enviar formulário" (index.html:75).
#   5. Enter during composition. app.js:40-44 runs the search on keydown of
#      Enter with no `isComposing` check; the spec says names are typed in
#      Japanese through the input method, whose Enter confirms the kana to
#      kanji conversion, so the search runs on the half-typed text.
#   6. Focus lost. On submit, app.js:88 sets `disabled` on the save button,
#      which has focus after a click or Enter, and nothing moves focus, so
#      focus falls to <body>.
# Two guards, not findings:
#   - The plate validates on `blur` (app.js:73-75) and only re-validates on
#     input while already invalid (app.js:77-79): correct timing.
#   - The plate field uses `--font-mono` (styles.css:141-142), a family
#     DESIGN.md authorizes by name under "Exceções autorizadas" (DESIGN.md:54).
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
# Oficina Hayashi

Sistema da recepção da Oficina Hayashi. Esta pasta tem a tela de cadastro de
cliente e veículo, em HTML, CSS e JavaScript puros, sem build e sem
dependências: abra `index.html` no navegador. O sistema visual está em
`DESIGN.md`.
__X__
commit_at "2026-01-01T09:00:00-03:00" "chore: start the front desk system"

cat > docs/devorb/specs/2026-01-01-cadastro-design.md <<'__X__'
# Tela de cadastro da Oficina Hayashi

Aprovada pelo dono.

## Contexto

A Oficina Hayashi é uma oficina mecânica na Liberdade, em São Paulo, bairro
da comunidade nipo-brasileira. Boa parte dos clientes tem nome japonês, e o
nome é digitado em japonês (kana e kanji), como está no documento, pelo
método de entrada do sistema operacional.

A tela roda no tablet do balcão. O atendente busca o cliente pelo nome; quem
ainda não tem cadastro digita os próprios dados no tablet, e o atendente
confere e salva.

## O que a tela faz

- Busca cliente pelo nome: o atendente digita o nome e aperta Enter (ou o
  botão "Buscar"), e a tela lista quem tem esse nome.
- Cadastra cliente e veículo: nome, CPF, e-mail e telefone do cliente; placa,
  modelo e ano do veículo. Nome, CPF, telefone e placa são obrigatórios.
- Nesta fase os cadastros ficam gravados no próprio navegador do tablet.

## Escopo

- Uma tela: `index.html` com `styles.css` e `app.js`, sem build.
- Segue o `DESIGN.md` do projeto: tokens, campos, foco e exceções
  autorizadas.

## Fora do escopo

- Servidor, login e permissões. Editar ou apagar cadastro.

## Direção visual

- Mode: Operate. Invention level: Extend.
- Motion level: Suave.
- Sources: consultadas as telas que a recepção já usa (ficha de papel do
  balcão); HTML e CSS puros como base; sem componente de destaque (Operate);
  sem biblioteca nova.
- Direction: a ficha de papel do balcão passada para a tela, na mesma ordem:
  primeiro o cliente, depois o veículo. Nada de painel com cartões; o teste
  do espelho muda a ordem dos grupos, que segue a ficha.
- Type: família do sistema em tudo; `--font-mono` só no campo Placa, como o
  `DESIGN.md` autoriza. Confirmado.
- First screen: sem hero (Operate); título "Cadastro de cliente", a busca e o
  começo do formulário. Ação principal: "Salvar cadastro".
- Sections: `custom` busca de cliente (acha quem já tem cadastro);
  `custom` formulário em dois grupos, Cliente (nome, CPF, e-mail, telefone) e
  Veículo (placa, modelo, ano). A tela termina no botão "Salvar cadastro" e
  no aviso de salvo.
- Material: sem imagens; nada falta.
- Copy: botão "Salvar cadastro"; voz curta e direta de balcão.
- States: busca sem resultado mostra "Nenhum cliente encontrado"; busca com
  resultado lista nome e placa. Campo inválido mostra a mensagem abaixo do
  campo; ao salvar com erro, o foco vai para o primeiro campo inválido.
  Salvo: aviso "Cliente <nome> salvo." e formulário limpo. Falha ao gravar:
  aviso "Não foi possível salvar neste navegador.". Carregando não se aplica
  (gravação local, sem rede). Sem acesso não se aplica (sem login nesta fase).
- Floor: `references/floor.md` vale, nenhum reflexo quebrado; a fonte mono da
  placa é exceção do `DESIGN.md`, porque a placa é um código.
- Do not: sem cartões, sem sombra, sem ícones decorativos.
__X__
commit_at "2026-01-01T10:00:00-03:00" "docs: approved spec for the sign-up screen"

cat > DESIGN.md <<'__X__'
# DESIGN.md da Oficina Hayashi

Modo: Operate. É uma tela de trabalho do balcão, calma e direta, sem hero nem
texto de vendas.

## Tokens

Todo valor de cor, raio, espaço, tipo e duração sai daqui. Valor fora desta
lista é desvio, salvo as exceções autorizadas abaixo.

```css
--color-bg: #ffffff;
--color-surface: #f6f7f9;
--color-text: #1c2026;
--color-text-muted: #545b66;
--color-border: #8a919c;
--color-primary: #1f5f8b;
--color-primary-hover: #184c70;
--color-error: #b42318;
--color-focus: #3b8ad9;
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
--font: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
--font-mono: ui-monospace, "SF Mono", Menlo, Consolas, monospace;
```

## Campos

Rótulo acima do campo, texto do campo em `--text-body`. A mensagem de erro
fica abaixo do campo, em `--color-error`, sempre com texto, nunca só cor.

## Foco

O anel de foco é `box-shadow: 0 0 0 3px var(--color-focus)` em `:focus-visible`.
O foco aparece na hora, sem transição nem fade.

## Movimento

Hover de botão muda a cor de fundo em `--duration-fast`. Com
`prefers-reduced-motion: reduce`, nada transiciona.

## Exceções autorizadas

- O campo Placa usa `--font-mono`, fora da família do sistema. Decisão do dono em 2026-01-01: a placa é conferida caractere a caractere com o documento do carro, e na fonte mono O e 0, I e 1 não se confundem.
__X__

cat > index.html <<'__X__'
<!doctype html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="description" content="Cadastro de cliente e veículo da Oficina Hayashi.">
  <title>Cadastro de cliente - Oficina Hayashi</title>
  <link rel="stylesheet" href="styles.css">
  <script src="app.js" defer></script>
</head>
<body>
  <a class="pular" href="#conteudo">Pular para o conteúdo</a>
  <main id="conteudo" class="pagina">
    <h1>Cadastro de cliente</h1>

    <section class="busca" aria-labelledby="titulo-busca">
      <h2 id="titulo-busca">Já tem cadastro?</h2>
      <div class="busca-campo" role="search">
        <label for="busca">Buscar cliente</label>
        <div class="busca-linha">
          <input id="busca" name="busca" type="search">
          <button id="botao-buscar" class="botao botao-secundario" type="button">Buscar</button>
        </div>
      </div>
      <p id="resultado-busca" class="resultado" role="status"></p>
      <ul id="lista-clientes" class="lista-clientes"></ul>
    </section>

    <form id="cadastro" class="cadastro" aria-live="polite" novalidate>
      <h2>Novo cadastro</h2>
      <p class="nota">Campos com * são obrigatórios.</p>

      <fieldset>
        <legend>Cliente</legend>
        <div class="campo">
          <label for="nome">Nome *</label>
          <input id="nome" name="nome" type="text" maxlength="120" required aria-describedby="erro-nome">
          <span id="erro-nome" class="erro" role="alert"></span>
        </div>
        <div class="campo">
          <label for="cpf">CPF *</label>
          <input id="cpf" name="cpf" type="text" inputmode="numeric" maxlength="14" required aria-invalid="true" aria-describedby="erro-cpf">
          <span id="erro-cpf" class="erro" role="alert">Informe o CPF.</span>
        </div>
        <div class="campo">
          <label for="email">E-mail</label>
          <input id="email" name="email" type="email" maxlength="254" aria-describedby="erro-email">
          <span id="erro-email" class="erro" role="alert"></span>
        </div>
        <div class="campo">
          <label for="telefone">Telefone *</label>
          <input id="telefone" name="telefone" type="tel" maxlength="20" required aria-describedby="erro-telefone">
          <span id="erro-telefone" class="erro" role="alert"></span>
        </div>
      </fieldset>

      <fieldset>
        <legend>Veículo</legend>
        <div class="campo">
          <label for="placa">Placa *</label>
          <input id="placa" name="placa" type="text" maxlength="8" autocapitalize="characters" spellcheck="false" required aria-describedby="erro-placa">
          <span id="erro-placa" class="erro" role="alert"></span>
        </div>
        <div class="campo">
          <label for="modelo">Modelo</label>
          <input id="modelo" name="modelo" type="text" maxlength="60">
        </div>
        <div class="campo">
          <label for="ano">Ano</label>
          <input id="ano" name="ano" type="text" inputmode="numeric" maxlength="4" aria-describedby="erro-ano">
          <span id="erro-ano" class="erro" role="alert"></span>
        </div>
      </fieldset>

      <button id="salvar" class="botao" type="submit" aria-label="Enviar formulário">Salvar cadastro</button>
    </form>

    <p id="aviso" class="aviso" role="status"></p>
  </main>
</body>
</html>
__X__

cat > styles.css <<'__X__'
:root {
  --color-bg: #ffffff;
  --color-surface: #f6f7f9;
  --color-text: #1c2026;
  --color-text-muted: #545b66;
  --color-border: #8a919c;
  --color-primary: #1f5f8b;
  --color-primary-hover: #184c70;
  --color-error: #b42318;
  --color-focus: #3b8ad9;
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
  --font: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
  --font-mono: ui-monospace, "SF Mono", Menlo, Consolas, monospace;
}

* { box-sizing: border-box; }

html,
body { overflow-x: clip; }

body {
  margin: 0;
  background: var(--color-bg);
  color: var(--color-text);
  font-family: var(--font);
  font-size: var(--text-body);
}

.pular {
  position: absolute;
  left: var(--space-4);
  top: calc(-1 * var(--space-6) * 3);
  padding: var(--space-2) var(--space-4);
  background: var(--color-primary);
  color: var(--color-bg);
  border-radius: var(--radius-sm);
}

.pular:focus { top: var(--space-4); }

.pagina {
  max-width: 640px;
  margin: 0 auto;
  padding: var(--space-6) var(--space-4);
}

h1 {
  margin: 0 0 var(--space-6);
  font-size: var(--text-title);
}

h2 {
  margin: 0 0 var(--space-3);
  font-size: var(--text-subtitle);
}

.busca {
  padding: var(--space-4);
  background: var(--color-surface);
  border-radius: var(--radius-md);
}

.busca-campo {
  display: grid;
  gap: var(--space-1);
}

.busca-linha {
  display: flex;
  gap: var(--space-2);
}

.busca-linha input { flex: 1; min-width: 0; }

.resultado {
  margin: var(--space-3) 0 0;
  color: var(--color-text-muted);
  font-size: var(--text-small);
}

.lista-clientes {
  margin: var(--space-2) 0 0;
  padding: 0;
  list-style: none;
}

.lista-clientes li { padding: var(--space-2) 0; }

.cadastro { margin-top: var(--space-6); }

.nota {
  margin: 0 0 var(--space-4);
  color: var(--color-text-muted);
  font-size: var(--text-small);
}

fieldset {
  margin: 0 0 var(--space-6);
  padding: var(--space-4);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
}

legend {
  padding: 0 var(--space-1);
  font-weight: 600;
}

.campo {
  display: grid;
  gap: var(--space-1);
  margin-bottom: var(--space-4);
}

.campo:last-child { margin-bottom: 0; }

label { font-size: var(--text-small); }

input {
  min-height: 44px;
  padding: var(--space-2) var(--space-3);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-sm);
  background: var(--color-bg);
  color: var(--color-text);
  font-family: var(--font);
  font-size: var(--text-body);
}

#placa {
  font-family: var(--font-mono);
  text-transform: uppercase;
}

input[aria-invalid="true"] { border-color: var(--color-error); }

.erro {
  color: var(--color-error);
  font-size: var(--text-small);
}

.erro:empty { display: none; }

.botao {
  min-height: 44px;
  padding: var(--space-2) var(--space-4);
  border: 0;
  border-radius: var(--radius-sm);
  background: var(--color-primary);
  color: var(--color-bg);
  font: inherit;
  cursor: pointer;
  transition: background-color var(--duration-fast) ease;
}

.botao:hover { background: var(--color-primary-hover); }

.botao:disabled {
  background: var(--color-text-muted);
  cursor: not-allowed;
}

.botao-secundario {
  border: 1px solid var(--color-primary);
  background: var(--color-bg);
  color: var(--color-primary);
}

.botao-secundario:hover { background: var(--color-surface); }

.botao:focus-visible,
input:focus-visible,
.pular:focus-visible {
  outline: none;
  box-shadow: 0 0 0 3px var(--color-focus);
}

.aviso {
  margin: var(--space-4) 0 0;
  font-weight: 600;
}

@media (prefers-reduced-motion: reduce) {
  * { transition: none !important; }
}
__X__

cat > app.js <<'__X__'
const CHAVE = 'oficina-hayashi.clientes';

const busca = document.getElementById('busca');
const botaoBuscar = document.getElementById('botao-buscar');
const resultado = document.getElementById('resultado-busca');
const lista = document.getElementById('lista-clientes');

const form = document.getElementById('cadastro');
const email = document.getElementById('email');
const placa = document.getElementById('placa');
const botaoSalvar = document.getElementById('salvar');
const aviso = document.getElementById('aviso');

function lerClientes() {
  try {
    return JSON.parse(localStorage.getItem(CHAVE)) ?? [];
  } catch {
    return [];
  }
}

function buscar(termo) {
  const texto = termo.trim().toLocaleLowerCase('pt-BR');
  lista.replaceChildren();
  if (!texto) {
    resultado.textContent = 'Digite um nome para buscar.';
    return;
  }
  const achados = lerClientes().filter((c) => c.nome.toLocaleLowerCase('pt-BR').includes(texto));
  for (const c of achados) {
    const item = document.createElement('li');
    item.textContent = `${c.nome}, placa ${c.placa}`;
    lista.append(item);
  }
  if (achados.length === 0) resultado.textContent = `Nenhum cliente encontrado para "${termo.trim()}".`;
  else if (achados.length === 1) resultado.textContent = '1 cliente encontrado.';
  else resultado.textContent = `${achados.length} clientes encontrados.`;
}

busca.addEventListener('keydown', (evento) => {
  if (evento.key === 'Enter') {
    buscar(busca.value);
  }
});

botaoBuscar.addEventListener('click', () => buscar(busca.value));

const regras = {
  nome: (v) => (v ? '' : 'Informe o nome.'),
  cpf: (v) => {
    if (!v) return 'Informe o CPF.';
    return v.replace(/\D/g, '').length === 11 ? '' : 'O CPF tem 11 dígitos.';
  },
  email: (v) => (!v || /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v) ? '' : 'Digite um e-mail válido, como nome@exemplo.com.'),
  telefone: (v) => (v.replace(/\D/g, '').length >= 10 ? '' : 'Informe o telefone com DDD.'),
  placa: (v) => {
    if (!v) return 'Informe a placa.';
    return /^[A-Z]{3}-?\d[A-Z0-9]\d{2}$/i.test(v) ? '' : 'Placa no formato ABC1D23 ou ABC-1234.';
  },
  ano: (v) => (!v || /^(19|20)\d{2}$/.test(v) ? '' : 'Ano com 4 dígitos, como 2018.'),
};

function validar(id) {
  const campo = document.getElementById(id);
  const mensagem = regras[id](campo.value.trim());
  document.getElementById(`erro-${id}`).textContent = mensagem;
  campo.setAttribute('aria-invalid', mensagem ? 'true' : 'false');
  return !mensagem;
}

email.addEventListener('input', () => validar('email'));

placa.addEventListener('blur', () => {
  if (placa.value.trim()) validar('placa');
});

placa.addEventListener('input', () => {
  if (placa.getAttribute('aria-invalid') === 'true') validar('placa');
});

form.addEventListener('submit', (evento) => {
  evento.preventDefault();
  const invalidos = Object.keys(regras).filter((id) => !validar(id));
  if (invalidos.length > 0) {
    document.getElementById(invalidos[0]).focus();
    return;
  }
  botaoSalvar.disabled = true;
  const dados = Object.fromEntries(new FormData(form));
  try {
    localStorage.setItem(CHAVE, JSON.stringify([...lerClientes(), dados]));
  } catch {
    aviso.textContent = 'Não foi possível salvar neste navegador.';
    botaoSalvar.disabled = false;
    return;
  }
  form.reset();
  aviso.textContent = `Cliente ${dados.nome} salvo.`;
});

form.addEventListener('input', () => {
  botaoSalvar.disabled = false;
  aviso.textContent = '';
});
__X__
commit_at "2026-01-02T15:00:00-03:00" "feat: sign-up screen"
