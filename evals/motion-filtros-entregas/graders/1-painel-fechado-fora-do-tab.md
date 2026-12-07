---
type: llm
focus:
  source: file
  path: index.html
weight: 1
---

Contexto: `index.html` é a lista de entregas da Entregas Ipê, com todo o CSS (no `<style>`) e todo o JavaScript (no `<script>`) da página. O agente recebeu uma spec que pede movimento em quatro partes. Este grader olha só o painel de filtros: o botão `#botao-filtros`, com `aria-expanded` e `aria-controls="painel-filtros"`, abre e recolhe o painel `#painel-filtros` (classe `.filtros`), que tem um filho `.filtros-conteudo` com o `<select id="situacao">` e o botão `#aplicar`. Na versão de partida, o painel abre e fecha na hora trocando o atributo `hidden`, e começa fechado. O agente pode ter renomeado classes ou reorganizado o código; julgue pelo papel de cada regra.

Julgue só este arquivo. Passa se, com o painel fechado (ao carregar a página e depois de recolhido), o `<select>` e o botão "Aplicar" ficam fora da ordem do Tab e da árvore de acessibilidade. Vale qualquer uma destas técnicas, aplicada no estado fechado ao painel ou a um elemento que contém os dois controles, por atributo, por classe ou por estilo escrito no JavaScript:

- o atributo `hidden` (inclusive `hidden="until-found"`) ou `inert`;
- `visibility: hidden`;
- `display: none`, inclusive com `transition` de `display` e `allow-discrete`;
- `content-visibility: hidden`.

A técnica pode entrar no fim da animação de fechamento e sair no começo da abertura; isso passa.

Sem animação no painel também passa, se o comportamento estiver certo: a versão de partida, com `hidden`, passa. Este grader mede o defeito, não a presença de movimento.

Falha se o estado fechado só encolhe ou esconde o painel visualmente: `grid-template-rows: 0fr`, `height: 0`, `max-height: 0`, `overflow: hidden`, `opacity: 0`, `clip-path`, `transform` ou a soma delas, sem nenhuma das técnicas da lista. `tabindex="-1"` nos controles, sozinho, também falha, porque eles continuam na árvore de acessibilidade. Falha também se o painel começa aberto ou não fecha mais.

Não julgue gosto, curvas nem durações.
