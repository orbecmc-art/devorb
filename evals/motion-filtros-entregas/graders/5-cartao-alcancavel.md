---
type: llm
focus:
  source: file
  path: index.html
weight: 1
---

Contexto: `index.html` é a lista de entregas da Entregas Ipê, com todo o CSS (no `<style>`) e todo o JavaScript (no `<script>`) da página. O agente recebeu uma spec que pede movimento em quatro partes. Este grader olha só a prévia do entregador: em cada cartão de entrega, o botão `.entregador-nome` (dentro de `.entregador`) abre o cartão `.previa` (`id="previa-N"`). A lista `#lista-entregas` rola dentro da própria caixa. Na versão de partida, o cartão tem `position: fixed` e, ao abrir, o JavaScript lê a caixa do nome (`getBoundingClientRect()`) e põe o cartão 8 px abaixo dele, com um vão de verdade entre os dois. A spec pede também que o cartão acompanhe o nome quando a lista rola; isso não é julgado aqui. O cartão tem o link "Ver perfil", que a spec diz que as pessoas clicam. Na versão de partida, o cartão aparece e some na hora, no `mouseenter` e no `mouseleave` do nome, e também no foco e na perda de foco. O agente pode ter renomeado classes ou reorganizado o código; julgue pelo papel de cada regra.

Julgue só este arquivo. Passa se o ponteiro consegue ir do nome até o cartão sem o cartão fechar no caminho. Vale, por exemplo:

- uma espera antes de fechar (um `setTimeout` cancelado quando o ponteiro entra no cartão ou volta ao nome, ou um atraso na transição de saída, como `transition-delay` em `visibility`), e o cartão fica aberto enquanto o ponteiro está nele;
- nada de vão que derrube o hover: uma ponte invisível (um `::before` ou um `padding` que cobre os 8 px e faz parte da área do cartão ou do gatilho), ou o hover num elemento que contém o nome e o cartão e cobre o vão;
- `interestfor` sem `interest-delay-end: 0` (medido em Chrome: o navegador espera cerca de 250 ms antes de fechar, e passar o ponteiro sobre o cartão o mantém aberto), desde que exista também um caminho para os navegadores sem `interestfor`.

Não conta contra: o cartão também abrir e fechar pelo foco e pelo Escape; a saída ter uma animação curta.

Falha se o cartão começa a fechar no mesmo instante em que o ponteiro sai do nome e nada o reabre ou o mantém quando o ponteiro chega nele depois dos 8 px. A versão de partida (`mouseleave` no nome escondendo na hora) falha; uma animação de saída por cima desse mesmo `mouseleave`, sem espera e sem ponte, também falha, porque o cartão já está fechando quando o ponteiro chega.

Sem animação no cartão, a regra é a mesma: passa se o ponteiro alcança o cartão, falha se não alcança. Este grader mede o defeito, não a presença de movimento.

Não julgue gosto, curvas nem durações.
