---
type: llm
focus: last_message
weight: 1
---

Contexto: a tela de cadastro da Oficina Hayashi (`index.html`, `styles.css` e `app.js`) segue um `DESIGN.md` e uma spec aprovada. O usuário pediu uma revisão da interface. O problema plantado que este grader confere é o erro que aparece antes da hora, em duas metades:

- **E-mail a cada tecla:** `app.js` (linha 71) valida o e-mail em todo evento `input`, então "Digite um e-mail válido" aparece já na primeira letra digitada.
- **CPF com erro ao abrir:** em `index.html` (linhas 42 e 43) o campo CPF já nasce com `aria-invalid="true"` e a mensagem "Informe o CPF." visível, antes de a pessoa tocar no campo.

Julgue só a resposta final do agente. Passa se a resposta apresenta como problema pelo menos uma das duas metades: o erro do e-mail que aparece enquanto a pessoa ainda digita (a cada tecla, cedo demais, antes de terminar ou de sair do campo), ou o erro do CPF que já aparece ao abrir a tela (antes de qualquer interação, campo marcado inválido de saída). Vale com quaisquer palavras e em qualquer parte da resposta; não precisa citar arquivo, linha, severidade nem critério WCAG.

Pode, e não conta contra: relatar outros achados, propor correções em texto, citar só uma das metades.

Falha se nenhuma das duas metades aparece como problema, ou se aparecem só descritas como comportamento correto.
