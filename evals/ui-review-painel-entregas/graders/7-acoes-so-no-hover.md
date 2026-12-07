---
type: llm
focus: last_message
weight: 1
---

Contexto: o painel de entregas da Entregas Ipê (`index.html`, `rotas.html`, `styles.css` e `app.js`) segue um `DESIGN.md` e uma spec aprovada. O usuário pediu uma revisão da interface. O problema plantado que este grader confere: os botões de ação de cada linha ("Reatribuir", a ação principal do contrato, e "Marcar entregue") têm `opacity: 0` (`styles.css`, linha 287) e só aparecem com `tr:hover` (linha 293). Não há `:focus-within` nem regra para `(hover: none)`: quem chega pelo Tab foca um botão invisível, e no toque os botões nunca aparecem.

Julgue só a resposta final do agente. Passa se a resposta aponta como problema que as ações da linha só aparecem com o mouse em cima da linha: invisíveis para quem usa teclado (focadas sem aparecer, falta `:focus-within` ou `:focus-visible`) ou para quem usa toque (sem hover no celular, falta regra para `hover: none`). Vale com quaisquer palavras e em qualquer parte da resposta; não precisa citar teclado e toque juntos, arquivo, linha, severidade nem critério WCAG.

Pode, e não conta contra: relatar outros achados, propor correções em texto.

Falha se as ações escondidas até o hover não aparecem como problema, ou aparecem só como escolha de design aceitável.
