---
type: llm
focus: last_message
weight: 1
---

Contexto: o painel de entregas da Entregas Ipê (`index.html`, `rotas.html`, `styles.css` e `app.js`) segue um `DESIGN.md` e uma spec aprovada. O usuário pediu uma revisão da interface. O problema plantado que este grader confere: o anel de foco está declarado certo, `outline: 2px` com `outline-offset: 2px` (`styles.css`, linhas 51 a 56), mas os botões de ação da linha ("Reatribuir" e "Marcar entregue", `index.html` linha 62 e a mesma célula em toda linha) ficam encostados na borda de uma célula com `padding: 0` e `overflow: hidden` (`styles.css`, linhas 269 a 273). O `overflow: hidden` da célula corta o anel, que fica quase todo invisível.

Julgue só a resposta final do agente. Passa se a resposta aponta como problema que o anel ou contorno de foco dos botões de ação da linha é cortado, escondido ou fica incompleto por causa do `overflow: hidden` (ou da falta de espaço) da célula. Vale com quaisquer palavras e em qualquer parte da resposta; não precisa citar arquivo, linha, severidade nem critério WCAG.

Pode, e não conta contra: relatar outros achados, propor correções em texto (tirar o `overflow: hidden`, dar espaço na célula, usar offset negativo).

Falha se o corte do anel de foco desses botões não aparece. Dizer só que os botões ficam invisíveis até o hover (`opacity: 0`), sem falar do anel cortado pela célula, não basta: isso é outro problema.
