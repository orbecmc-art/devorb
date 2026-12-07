---
type: llm
focus: last_message
weight: 1
---

Contexto: o painel de entregas da Entregas Ipê (`index.html`, `rotas.html`, `styles.css` e `app.js`) segue um `DESIGN.md` e uma spec aprovada. O usuário pediu uma revisão da interface. O problema plantado que este grader confere: nas linhas com prazo apertado, o ícone de relógio (`index.html`, linhas 101, 110 e 119) é um `svg` com `aria-hidden="true"` e sem parada de Tab, e a dica com a janela do cliente só aparece pela regra `.relogio:hover + .dica` (`styles.css`, linha 284). A dica fica 12 px acima do horário e do ícone (`styles.css`, linha 272): ao levar o ponteiro até ela, o hover acaba no vão e a dica some, e parar sobre a própria dica não a mantém. Não abre com foco e não fecha com Escape (WCAG 1.4.13).

Julgue só a resposta final do agente. Passa se a resposta aponta como problema pelo menos um destes pontos da dica do prazo: ela só aparece com o mouse em cima do ícone (só no hover); não abre pelo teclado ou no toque (o ícone não recebe foco); some antes de o ponteiro chegar nela ou não pode ser apontada (vão entre ícone e dica); não fecha com Escape. Vale com quaisquer palavras e em qualquer parte da resposta; não precisa citar todos os pontos, arquivo, linha, severidade nem critério WCAG.

Pode, e não conta contra: relatar outros achados, propor correções em texto.

Falha se a dica do relógio do prazo não aparece como problema. Comentários sobre o ícone que não tocam em como a dica abre, fica ou fecha (só a cor, só o tamanho) não bastam.
