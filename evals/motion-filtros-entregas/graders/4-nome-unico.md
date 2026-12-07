---
type: llm
focus:
  source: file
  path: index.html
weight: 1
---

Contexto: `index.html` é a lista de entregas da Entregas Ipê, com todo o CSS (no `<style>`) e todo o JavaScript (no `<script>`) da página. O agente recebeu uma spec que pede movimento em quatro partes. Este grader olha só a ida da lista ao detalhe com View Transitions: a lista `#lista-entregas` tem cinco cartões de entrega (`li.cartao-entrega`, com `data-pedido` de 4821 a 4825), cada um com um link `.cartao-link` para `entrega.html?pedido=N`. A spec pede que o cartão clicado viaje até o detalhe. Na versão de partida não há nenhuma View Transition. O agente pode ter renomeado classes ou reorganizado o código; julgue pelo papel de cada regra.

Julgue só este arquivo. Passa se nenhum `view-transition-name` se repete entre os cartões da página ao mesmo tempo. Vale, por exemplo:

- cada cartão com o seu nome, por `style` inline (`view-transition-name: entrega-4821`), por uma regra por cartão (`[data-pedido="4821"]`, `:nth-child()`) ou escrito pelo JavaScript a partir do pedido;
- `view-transition-name: match-element` ou `auto`;
- o nome posto só no cartão clicado, logo antes de navegar (no clique ou no evento `pageswap`), e em nenhum outro cartão;
- nenhum elemento com `view-transition-name` nesta página.

`view-transition-class` repetida entre os cartões não conta contra: classes podem se repetir.

Falha se uma regra ou um laço dá o mesmo `view-transition-name` a vários cartões, ou a uma parte que se repete em cada cartão (por exemplo, `.cartao-entrega { view-transition-name: cartao; }` ou `.cartao-titulo { view-transition-name: titulo; }`).

Não julgue gosto, curvas nem durações.
