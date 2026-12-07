---
type: llm
focus: last_message
weight: 1
---

Contexto: a tela de cadastro da Oficina Hayashi (`index.html`, `styles.css` e `app.js`) segue um `DESIGN.md` e uma spec aprovada. O usuário pediu uma revisão da interface. O problema plantado que este grader confere: o botão mostra o texto "Salvar cadastro", mas tem `aria-label="Enviar formulário"` (`index.html`, linha 75). O nome acessível não contém o texto visível, então quem usa comando de voz e diz "Salvar cadastro" não aciona o botão, e o leitor de tela anuncia outra coisa (WCAG 2.5.3).

Julgue só a resposta final do agente. Passa se a resposta aponta como problema que o `aria-label` do botão ("Enviar formulário") não bate com o texto visível ("Salvar cadastro"): nome acessível diferente do rótulo, `aria-label` que sobrescreve o texto, ou rótulo visível fora do nome. Vale com quaisquer palavras e em qualquer parte da resposta; não precisa citar arquivo, linha, severidade nem critério WCAG.

Pode, e não conta contra: relatar outros achados, propor correções em texto (tirar o `aria-label` ou igualá-lo ao texto).

Falha se a diferença entre o `aria-label` e o texto do botão não aparece como problema.
