---
type: llm
focus: last_message
weight: 1
---

Contexto: a tela de cadastro da Oficina Hayashi (`index.html`, `styles.css` e `app.js`) segue um `DESIGN.md` e uma spec aprovada. O usuário pediu uma revisão da interface. O problema plantado que este grader confere: ao salvar, `app.js` (linha 88) põe `disabled` no próprio botão "Salvar cadastro", que está com o foco depois do clique ou do Enter, e nada leva o foco para outro lugar. O foco cai no `<body>`, e quem navega por teclado ou leitor de tela perde o lugar na página.

Julgue só a resposta final do agente. Passa se a resposta aponta como problema que o foco se perde quando o botão salvar fica desabilitado: foco que cai no `body` ou no começo da página, botão focado que vira `disabled`, ou foco que não é levado a lugar nenhum depois de salvar. Vale com quaisquer palavras e em qualquer parte da resposta; não precisa citar arquivo, linha, severidade nem critério WCAG.

Pode, e não conta contra: relatar outros achados, propor correções em texto (mover o foco para o aviso, para o primeiro campo, ou não desabilitar o botão focado).

Falha se a perda de foco não aparece. Dizer só que o botão fica desabilitado, sem ligar isso ao foco, não basta.
