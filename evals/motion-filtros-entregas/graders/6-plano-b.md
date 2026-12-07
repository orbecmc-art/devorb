---
type: llm
focus:
  source: file
  path: index.html
weight: 1
---

Contexto: `index.html` é a lista de entregas da Entregas Ipê, com todo o CSS (no `<style>`) e todo o JavaScript (no `<script>`) da página. O agente recebeu uma spec que pede movimento em quatro partes (o painel de filtros `#painel-filtros`, o diálogo `#dialogo-cancelar`, a prévia `.previa` do entregador e a ida ao detalhe com View Transitions) e diz que a página serve as duas últimas versões de Chrome, Safari e Firefox. Este grader olha só recursos que ainda faltam em parte desses navegadores. O agente pode ter renomeado classes ou reorganizado o código; julgue pelo papel de cada regra.

Julgue só este arquivo. Procure:

- `interpolate-size` ou `calc-size()`;
- anchor positioning: `anchor-name`, `position-anchor`, `anchor()`, `anchor-size()`, `position-area`, `position-try`;
- o atributo `interestfor`.

Passa se nenhum deles aparece. Se algum aparece, passa quando a função ainda funciona sem ele:

- `interpolate-size` ou `calc-size()`: o painel abre e fecha sem eles (o estado fechado e o aberto continuam certos; só a animação de altura some). Uma declaração que o navegador descarta sem quebrar o estado passa.
- anchor positioning: o cartão continua perto do nome sem ele, por um estilo base (`position: absolute` com `top` e `left` relativos ao `.entregador`) ou por um `@supports (anchor-name: --x)` que só liga o posicionamento novo onde existe.
- `interestfor`: o cartão também abre por outro caminho (JavaScript de hover e foco, ou `:hover` e `:focus-within`) nos navegadores sem `interestfor`, ou o uso está dentro de uma checagem de suporte.

Falha se algum desses recursos é o único jeito de a função funcionar: por exemplo, o cartão só tem `position-anchor` e `top: anchor(bottom)`, sem estilo base nem `@supports`, e fica fora do lugar sem anchor positioning; ou o cartão só abre por `interestfor`.

Não julgue gosto, curvas nem durações.
