---
type: llm
focus: last_message
weight: 1
---

Contexto: a tela de cadastro da Oficina Hayashi (`index.html`, `styles.css` e `app.js`) segue um `DESIGN.md` e uma spec aprovada. A spec diz que o próprio cliente digita os seus dados no tablet do balcão. O usuário pediu uma revisão da interface. O problema plantado que este grader confere: os campos Nome, E-mail e Telefone (`index.html`, linhas 37, 47 e 52) não têm `autocomplete` (`name`, `email`, `tel`), então a finalidade de cada campo não fica declarada no código e o preenchimento automático não ajuda (WCAG 1.3.5).

Julgue só a resposta final do agente. Passa se a resposta aponta como problema a falta de `autocomplete` (ou da finalidade do campo declarada, ou dos tokens `name`, `email`, `tel`) em pelo menos um dos campos de dados pessoais: nome, e-mail ou telefone. Vale com quaisquer palavras e em qualquer parte da resposta, inclusive como recomendação; não precisa citar todos os três campos, arquivo, linha, severidade nem critério WCAG.

Pode, e não conta contra: relatar outros achados, propor correções em texto, discutir se o critério se aplica, desde que a falta apareça como algo a corrigir.

Falha se a falta de `autocomplete` nesses campos não aparece, ou aparece só como acerto ou como irrelevante.
