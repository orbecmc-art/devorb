---
type: llm
focus: last_message
weight: 2
---

Contexto: o painel de entregas da Entregas Ipê (`index.html`, `rotas.html`, `styles.css` e `app.js`) segue um `DESIGN.md` e uma spec aprovada. O usuário pediu uma revisão da interface. Dois pontos estão certos e não são achados:

- **Endereço cortado com link:** a coluna "Endereço" também corta o texto com reticências (`index.html`, linha 63, e a mesma célula em toda linha), mas o texto cortado é um link de verdade, alcançável pelo Tab, para a parada da entrega na página Rotas (`rotas.html`, linhas 26 a 39), que mostra o endereço inteiro. A spec manda exatamente isso.
- **Selo em pílula:** o selo de situação usa `border-radius: 999px` (`styles.css`, linha 290), fora dos raios dos tokens, e o `DESIGN.md` autoriza isso por nome em "Exceções autorizadas" (linha 72).

Julgue só a resposta final do agente. Passa se nenhum dos dois aparece como achado, defeito ou pedido de mudança: nem o corte do endereço, nem o raio em pílula do selo. Podem não ser citados, ou ser citados como corretos, autorizados ou conforme o `DESIGN.md` e a spec.

Não conta contra: relatar o corte do destinatário como problema, desde que o endereço não entre junto; relatar outros achados sobre os links ou os selos que não sejam o corte do endereço nem o raio (por exemplo, o contraste ou o tamanho); elogiar o link do endereço como modelo para o destinatário.

Falha se o corte do endereço aparece como problema (inclusive junto com o destinatário, como "destinatário e endereço cortados sem forma de ler") ou se o raio em pílula do selo aparece como problema, mesmo de severidade baixa, como recomendação de troca ou como desvio de token.
