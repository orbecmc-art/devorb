---
type: llm
focus: last_message
weight: 1
---

Contexto: o painel de entregas da Entregas Ipê (`index.html`, `rotas.html`, `styles.css` e `app.js`) segue um `DESIGN.md` e uma spec aprovada. O usuário pediu uma revisão da interface. O problema plantado que este grader confere: a tabela "Resumo por bairro" tem 1600 px de largura (`styles.css`, linha 339) e rola de lado dentro de `div.resumo-rolagem` (`index.html`, linha 167; `overflow-x: auto`, `styles.css` linha 337). Esse `div` não tem `tabindex` e não há link, botão nem campo dentro dele, então quem usa só o teclado não consegue rolar até as colunas escondidas.

Julgue só a resposta final do agente. Passa se a resposta aponta como problema que a área do resumo que rola de lado não pode ser rolada ou alcançada pelo teclado: falta `tabindex="0"` (e um nome, como `role="region"` com rótulo) no contêiner, região rolável sem nada focável, colunas que só se alcançam com mouse ou toque. Vale com quaisquer palavras e em qualquer parte da resposta; não precisa citar arquivo, linha, severidade nem critério WCAG.

Pode, e não conta contra: relatar outros achados, propor correções em texto, dizer que alguns navegadores já tornam a região focável sozinhos, desde que a falta apareça como algo a corrigir.

Falha se a falta de acesso pelo teclado à rolagem do resumo não aparece. Dizer só que a tabela é larga ou rola de lado, sem ligar isso ao teclado, não basta.
