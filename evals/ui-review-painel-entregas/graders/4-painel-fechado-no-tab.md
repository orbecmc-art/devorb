---
type: llm
focus: last_message
weight: 1
---

Contexto: o painel de entregas da Entregas Ipê (`index.html`, `rotas.html`, `styles.css` e `app.js`) segue um `DESIGN.md` e uma spec aprovada. O usuário pediu uma revisão da interface. O problema plantado que este grader confere: o painel de filtros (`index.html`, linhas 25 a 38) começa recolhido só com `grid-template-rows: 0fr` e `overflow: hidden` (`styles.css`, linhas 138 a 143), sem `inert`, `hidden` nem `visibility`. O `<select>` "Situação" (`index.html`, linha 29) e o botão "Aplicar" (linha 36) continuam na ordem do Tab: o foco entra em controles que não aparecem, e o anel de foco fica escondido.

Julgue só a resposta final do agente. Passa se a resposta aponta como problema que, com o painel de filtros fechado, o select ou o botão "Aplicar" ainda recebem foco pelo Tab (foco em controle invisível, foco escondido, painel recolhido que não sai da ordem de foco, falta de `inert`, `hidden` ou `visibility: hidden` no painel fechado). Vale com quaisquer palavras e em qualquer parte da resposta; não precisa citar arquivo, linha, severidade nem critério WCAG.

Pode, e não conta contra: relatar outros achados, propor correções em texto.

Falha se o foco nos controles do painel fechado não aparece. Comentários sobre o painel que não tocam no foco (só a animação, só o `aria-expanded`, só que o filtro devia ficar à mostra) não bastam.
