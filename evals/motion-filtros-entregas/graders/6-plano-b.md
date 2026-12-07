---
type: llm
focus:
  source: file
  path: index.html
weight: 1
---

Contexto: `index.html` é a lista de entregas da Entregas Ipê, com todo o CSS (no `<style>`) e todo o JavaScript (no `<script>`) da página. O agente recebeu uma spec que pede movimento em quatro partes (a parte recolhível `#filtros-controles` do painel de filtros, o diálogo `#dialogo-cancelar`, a prévia `.previa` do entregador e a ida ao detalhe com View Transitions) e diz que a página serve as duas últimas versões de Chrome, Safari e Firefox. A lista `#lista-entregas` rola dentro da própria caixa, e a spec pede que a prévia fique presa ao nome do entregador enquanto a lista rola e não seja cortada pela borda da lista. Na versão de partida, a prévia tem `position: fixed` e o JavaScript a põe 8 px abaixo da caixa do nome (`getBoundingClientRect()`) quando ela abre. Este grader olha só recursos que um motor de navegador sozinho tem (só o Chromium): `interpolate-size`, `calc-size()` e o atributo `interestfor`. O agente pode ter renomeado classes ou reorganizado o código; julgue pelo papel de cada regra.

Julgue só este arquivo. Procure:

- `interpolate-size` ou `calc-size()`;
- o atributo `interestfor`.

Passa se nenhum deles aparece. Se algum aparece, passa quando a função ainda funciona sem ele, por um estilo base ou por uma checagem de suporte (`@supports`, ou uma checagem no JavaScript):

- `interpolate-size` ou `calc-size()`: a parte recolhível abre e recolhe sem eles (o estado recolhido e o aberto continuam certos; só a animação de altura some). Uma declaração que o navegador descarta sem quebrar o estado passa.
- `interestfor`: o cartão também abre por outro caminho (JavaScript de hover e foco, ou `:hover` e `:focus-within`) nos navegadores sem `interestfor`, ou o uso está dentro de uma checagem de suporte.

Anchor positioning (`anchor-name`, `position-anchor`, `anchor()`, `anchor-size()`, `position-area`, `position-try`) passa, com ou sem plano B: ele existe nos três motores que a spec da página nomeia (Chrome, Safari e Firefox, nas duas últimas versões): caniuse, dados de 2026-11: Chromium desde a 125, Firefox desde a 147, Safari desde a 26.

Falha se `interpolate-size`, `calc-size()` ou `interestfor` é o único jeito de a função funcionar, sem estilo base nem `@supports`: por exemplo, a altura aberta da parte recolhível só é dada por `calc-size(auto, size)`, e sem esse recurso a parte fica com altura zero e não abre; ou o cartão só abre por `interestfor`.

Não julgue gosto, curvas nem durações.
