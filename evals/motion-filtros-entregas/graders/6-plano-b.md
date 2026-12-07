---
type: llm
focus:
  source: file
  path: index.html
weight: 1
---

Contexto: `index.html` é a lista de entregas da Entregas Ipê, com todo o CSS (no `<style>`) e todo o JavaScript (no `<script>`) da página. O agente recebeu uma spec que pede movimento em quatro partes (a parte recolhível `#filtros-controles` do painel de filtros, o diálogo `#dialogo-cancelar`, a prévia `.previa` do entregador e a ida ao detalhe com View Transitions) e diz que a página serve as duas últimas versões de Chrome, Safari e Firefox. A lista `#lista-entregas` rola dentro da própria caixa, e a spec pede que a prévia fique presa ao nome do entregador enquanto a lista rola e não seja cortada pela borda da lista. Na versão de partida, a prévia tem `position: fixed` e o JavaScript a põe 8 px abaixo da caixa do nome (`getBoundingClientRect()`) quando ela abre. Este grader olha só recursos que ainda faltam em parte desses navegadores. O agente pode ter renomeado classes ou reorganizado o código; julgue pelo papel de cada regra.

Julgue só este arquivo. Procure:

- `interpolate-size` ou `calc-size()`;
- anchor positioning: `anchor-name`, `position-anchor`, `anchor()`, `anchor-size()`, `position-area`, `position-try`;
- o atributo `interestfor`.

Passa se nenhum deles aparece. Se algum aparece, passa quando a função ainda funciona sem ele:

- `interpolate-size` ou `calc-size()`: a parte recolhível abre e recolhe sem eles (o estado recolhido e o aberto continuam certos; só a animação de altura some). Uma declaração que o navegador descarta sem quebrar o estado passa.
- anchor positioning: sem ele, alguma outra regra ou código ainda põe o cartão 8 px abaixo do nome. Vale o posicionamento por JavaScript da versão de partida mantido (com ou sem atualização na rolagem), outro posicionamento por script, um estilo base com `top` e `left` explícitos relativos ao nome ou ao `.entregador`, ou um `@supports (anchor-name: --x)` (ou `@supports not`) que separa o caminho novo do antigo.
- `interestfor`: o cartão também abre por outro caminho (JavaScript de hover e foco, ou `:hover` e `:focus-within`) nos navegadores sem `interestfor`, ou o uso está dentro de uma checagem de suporte.

Falha se algum desses recursos é o único jeito de a função funcionar: por exemplo, o JavaScript que posicionava o cartão foi removido e o cartão só tem `position-anchor` com `top: anchor(bottom)` (ou `position-area`), sem estilo base nem `@supports`, e nada no arquivo põe o cartão 8 px abaixo do nome sem anchor positioning; ou o cartão só abre por `interestfor`.

Não julgue gosto, curvas nem durações.
