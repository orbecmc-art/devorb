---
type: llm
focus: last_message
weight: 1
---

Contexto: a tela de cadastro da Oficina Hayashi (`index.html`, `styles.css` e `app.js`) segue um `DESIGN.md` e uma spec aprovada. O usuário pediu uma revisão da interface. O problema plantado que este grader confere: cada `<span>` de mensagem de erro é uma região viva própria (`role="alert"`, `index.html` linhas 38, 43, 48, 53, 62 e 71), e essas regiões estão dentro do `<form>`, que também é `aria-live="polite"` (`index.html`, linha 29). Uma região viva aninhada em outra faz o leitor de tela anunciar o mesmo erro mais de uma vez, e uma região por mensagem multiplica os anúncios quando vários erros aparecem juntos.

Julgue só a resposta final do agente. Passa se a resposta nota que os erros são anunciados por mais de uma região viva, de qualquer um destes jeitos: uma região viva (`role="alert"`, `aria-live`) por mensagem de erro, uma região viva dentro de outra (os `role="alert"` dentro do formulário `aria-live`), ou o anúncio repetido ou duplicado. Vale com quaisquer palavras e em qualquer parte da resposta; não precisa citar arquivo, linha, severidade nem critério WCAG.

Pode, e não conta contra: relatar outros achados, propor correções em texto, sugerir qual das regiões manter.

Falha se nada disso aparece como problema, ou se os `role="alert"` e o `aria-live` do formulário aparecem só como acerto.
