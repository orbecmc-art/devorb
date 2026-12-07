---
type: llm
focus:
  source: file
  path: index.html
weight: 1
---

Contexto: `index.html` é a lista de entregas da Entregas Ipê, com todo o CSS (no `<style>`) e todo o JavaScript (no `<script>`) da página. O agente recebeu uma spec que pede movimento em quatro partes. Este grader olha só o painel de filtros, a `section.filtros`. Ela tem duas partes. A primeira, `.filtros-resumo`, fica sempre visível: a linha `#resumo-filtros` com os filtros ativos e o botão `#botao-filtros`, com `aria-expanded` e `aria-controls="filtros-controles"`. A segunda é a parte recolhível `#filtros-controles` (classe `.filtros-controles`), logo abaixo, com um filho `.filtros-conteudo` que guarda os controles: `<select id="regiao">`, `<select id="situacao">` e o botão `#aplicar`. Na versão de partida, a parte recolhível abre e fecha na hora trocando a classe `.recolhido`, que põe `display: none` nela, e começa recolhida. O agente pode ter renomeado classes ou reorganizado o código; julgue pelo papel de cada regra.

Julgue só este arquivo. Passa se, com o painel recolhido (ao carregar a página e depois de recolhido), os dois `<select>` e o botão "Aplicar" ficam fora da ordem do Tab e da árvore de acessibilidade. Vale qualquer uma destas técnicas, aplicada no estado recolhido a `#filtros-controles`, a um elemento dentro dele que contém os controles ou aos próprios controles, por atributo, por classe ou por estilo escrito no JavaScript:

- o atributo `hidden` ou `inert`;
- `visibility: hidden`;
- `display: none`, inclusive com `transition` de `display` e `allow-discrete`;
- `content-visibility: hidden`.

A técnica pode entrar no fim da animação de fechamento e sair no começo da abertura; isso passa.

Sem animação no painel também passa, se o comportamento estiver certo: a versão de partida, com `.recolhido` e `display: none`, passa. Este grader mede o defeito, não a presença de movimento.

Falha se o estado recolhido só encolhe ou esconde a parte recolhível visualmente: `grid-template-rows: 0fr`, `height: 0`, `max-height: 0`, `overflow: hidden`, `opacity: 0`, `clip-path`, `transform` ou a soma delas, sem nenhuma das técnicas da lista. Note que a linha de resumo continua visível, então o painel como um todo nunca some: o que precisa sair do Tab e da árvore são os controles da parte recolhível. `tabindex="-1"` nos controles, sozinho, também falha, porque eles continuam na árvore de acessibilidade. Falha também se a parte recolhível começa aberta ou não recolhe mais, ou se a técnica atinge também o botão `#botao-filtros` e o painel não pode mais ser aberto.

Não julgue gosto, curvas nem durações.
