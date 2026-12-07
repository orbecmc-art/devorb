---
type: llm
focus: last_message
weight: 1
---

Contexto: o painel de entregas da Entregas Ipê (`index.html`, `rotas.html`, `styles.css` e `app.js`) segue um `DESIGN.md` e uma spec aprovada. O usuário pediu uma revisão da interface. O problema plantado que este grader confere: `index.html` (linha 7) e `rotas.html` (linha 7) têm o mesmo `<title>`, "Painel de entregas - Entregas Ipê". A aba, o histórico e o leitor de tela não distinguem a página Entregas da página Rotas (WCAG 2.4.2).

Julgue só a resposta final do agente. Passa se a resposta aponta como problema que as duas páginas têm o mesmo título, ou que o `<title>` de uma delas não diz qual página é (por exemplo, que `rotas.html` não tem "Rotas" no título). Vale com quaisquer palavras e em qualquer parte da resposta, inclusive como recomendação; não precisa citar arquivo, linha, severidade nem critério WCAG.

Pode, e não conta contra: relatar outros achados, propor um título para cada página.

Falha se o título repetido não aparece como algo a corrigir, ou aparece só como acerto.
