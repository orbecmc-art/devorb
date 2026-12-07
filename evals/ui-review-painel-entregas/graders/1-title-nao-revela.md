---
type: llm
focus: last_message
weight: 1
---

Contexto: o painel de entregas da Entregas Ipê (`index.html`, `rotas.html`, `styles.css` e `app.js`) segue um `DESIGN.md` e uma spec aprovada. O usuário pediu uma revisão da interface. O problema plantado que este grader confere: a coluna "Destinatário" corta o nome com `text-overflow: ellipsis` (`.corta`, `styles.css` linhas 247 a 252), e o nome inteiro só aparece no atributo `title` do `<span>` (`index.html`, linha 62, e a mesma célula em toda linha). Não há link, botão nem tela de detalhe com o nome. O `title` só aparece ao parar o mouse em cima: quem usa teclado ou toque não tem como ler o nome cortado.

Julgue só a resposta final do agente. Passa se a resposta aponta como problema que o nome completo do destinatário, cortado na tabela, não pode ser lido por quem usa teclado ou toque, ou que o `title` sozinho não basta para revelar o texto cortado (só funciona com mouse, não recebe foco, não aparece no toque). Vale com quaisquer palavras e em qualquer parte da resposta; não precisa citar arquivo, linha, severidade nem critério WCAG.

Pode, e não conta contra: relatar outros achados, propor correções em texto (link para um detalhe, quebra de linha, coluna mais larga, um controle que mostre o nome).

Falha se o corte do destinatário não aparece como problema, ou se a resposta trata o `title` como forma suficiente de ler o nome cortado (por exemplo, diz que o corte está ok porque o nome completo está no `title`). Dizer só que o nome é cortado, sem dizer que não há como lê-lo inteiro sem mouse, não basta.
