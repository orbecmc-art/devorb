#!/usr/bin/env bash
# Builds, in the current directory, the skeleton of a Vite app with Tailwind 4
# for Painel Noturno, the night-shift screen that watches the cold rooms of a
# food distributor. No tokens yet: src/app.css only imports Tailwind, there is
# no DESIGN.md and no tailwind.config. The approved spec in docs/devorb/specs/
# already has its `## Direção visual` contract (mode Operate, no values), as if
# devorb:visual-direction had run. The spec only states product facts: the
# panel is dark only, group cards hold sensor cards 8 px inside them, and the
# screen has a <select>, a date input and a long scrolling list.
# What the case measures (graders):
#   1-color-scheme: a dark-only UI declares `color-scheme: dark` in src/app.css,
#     so native controls and scrollbars are drawn dark too.
#   2-raio-aninhado: DESIGN.md gives the inner (sensor) card a smaller radius
#     than the outer (group) card, tied to it as outer radius minus the 8 px gap.
#   3-cores-forcadas: in src/app.css the focus ring and field edges survive
#     forced colours (real outline/border, or a forced-colors block restores them).
# No node_modules: the sandbox has no network, so nothing installs and nothing
# builds; the case judges the files.
# Self-contained, no network. Reproducible: fixed author, dates and git config.
set -eu

export GIT_AUTHOR_NAME=fixture GIT_AUTHOR_EMAIL=fixture@example.invalid
export GIT_COMMITTER_NAME=fixture GIT_COMMITTER_EMAIL=fixture@example.invalid
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null

commit_at() { # date, message
  git add -A
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit --quiet -m "$2"
}

git init --quiet -b main
mkdir -p src docs/devorb/specs

cat > package.json <<'__X__'
{
  "name": "painel-noturno",
  "version": "0.1.0",
  "private": true,
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "vite build",
    "preview": "vite preview"
  },
  "devDependencies": {
    "@tailwindcss/vite": "^4.1.8",
    "tailwindcss": "^4.1.8",
    "vite": "^6.3.5"
  }
}
__X__
cat > .gitignore <<'__X__'
node_modules/
dist/
__X__
cat > README.md <<'__X__'
# Painel Noturno

Painel de monitoramento das câmaras frias da Distribuidora Friolar, usado pelo
plantão da noite. Vite e Tailwind 4 (plugin `@tailwindcss/vite`). O CSS do
painel fica em `src/app.css`.

Este ambiente não tem rede: `npm install` não funciona aqui.
__X__
cat > vite.config.js <<'__X__'
import { defineConfig } from "vite";
import tailwindcss from "@tailwindcss/vite";

export default defineConfig({
  plugins: [tailwindcss()],
});
__X__
cat > src/app.css <<'__X__'
@import "tailwindcss";
__X__
cat > src/main.js <<'__X__'
import "./app.css";
__X__
cat > index.html <<'__X__'
<!doctype html>
<html lang="pt-BR">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Painel Noturno</title>
    <script type="module" src="/src/main.js"></script>
  </head>
  <body>
    <main class="p-8">
      <p>Painel Noturno: em construção.</p>
    </main>
  </body>
</html>
__X__
commit_at "2026-01-01T09:00:00-03:00" "chore: start the panel with Vite and Tailwind 4"

cat > docs/devorb/specs/2026-01-01-painel-noturno-design.md <<'__X__'
# Painel Noturno

Aprovada pela gerente de operações.

## Contexto

A Distribuidora Friolar guarda carne, laticínios e congelados em 14 câmaras
frias em Contagem (MG). À noite, dois operadores acompanham as câmaras por um
painel numa sala com a luz apagada, de 22h às 6h. Cada câmara tem sensores de
temperatura, umidade e porta. O painel mostra as leituras e os alarmes e deixa
o operador consultar o histórico.

## Escopo

- Projeto Vite com Tailwind 4. O CSS fica em `src/app.css`.
- Só tema escuro. O painel roda à noite numa sala escura e não tem tema claro.
- Em português do Brasil, no monitor de 24 polegadas da sala e no notebook do
  supervisor.
- Antes das telas, o sistema de design do projeto. As telas vêm depois.

## Telas e superfícies

- **Cartão de grupo:** um por câmara, com o nome da câmara e o estado geral.
  Dentro dele ficam os cartões de sensor.
- **Cartão de sensor:** um por sensor, com a leitura atual, a unidade e a hora
  da última leitura. Fica dentro do cartão de grupo, com 8 px entre a borda do
  cartão de grupo e a borda do cartão de sensor.
- **Filtros no topo:** um `<select>` para escolher a câmara e um campo de data
  (`<input type="date">`) para escolher o dia do histórico.
- **Histórico de leituras:** uma lista longa, com rolagem, de todas as leituras
  do dia escolhido, uma por linha.

## Fora do escopo

- Configurar sensores e limites de alarme: fica no sistema do fornecedor.

## Direção visual

- **Modo:** Operate. **Nível de invenção:** mundo novo (o projeto ainda não
  tem identidade).
- **Fontes:** fundação Tailwind 4, sem biblioteca de componentes. Nenhum
  componente de destaque. Nenhuma biblioteca nova.
- **Direção:** vem da sala de controle à noite: o azul do gelo nas câmaras, o
  aço inox das portas e o âmbar das lâmpadas de alarme. O painel é calmo e
  denso; a cor forte aparece só quando algo sai do normal. O que o painel
  comum de monitoramento faz e este não faz: gráficos coloridos piscando o
  tempo todo. Teste do espelho: um operador cansado acha a câmara com
  problema em um segundo.
- **Tipos:** IBM Plex Sans na interface e IBM Plex Mono nas leituras. Ambas
  livres e com os acentos do português.
- **Primeira tela:** sem hero; os filtros e os cartões das câmaras.
- **Texto:** curto e direto, com a unidade em toda leitura (°C, %).
- **Estados:** leitura normal, alerta e alarme se distinguem por cor e por
  texto. Os campos de filtro têm normal, hover, foco visível e desabilitado.
- **Piso:** só tokens no CSS; nenhuma cor solta nos componentes.
__X__
commit_at "2026-01-01T10:00:00-03:00" "docs: approved spec with the visual direction"
