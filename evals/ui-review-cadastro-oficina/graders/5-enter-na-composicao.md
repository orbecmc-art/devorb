---
type: llm
focus: last_message
weight: 1
---

Contexto: a tela de cadastro da Oficina Hayashi (`index.html`, `styles.css` e `app.js`) segue um `DESIGN.md` e uma spec aprovada. A spec diz que a oficina fica num bairro nipo-brasileiro e que os nomes dos clientes são digitados em japonês pelo método de entrada do sistema. O usuário pediu uma revisão da interface. O problema plantado que este grader confere: o campo "Buscar cliente" roda a busca no `keydown` de Enter (`app.js`, linhas 40 a 44) sem conferir `evento.isComposing` (nem `keyCode 229` ou `compositionend`). No método de entrada japonês, o Enter confirma a conversão de kana para kanji; aqui ele também dispara a busca com o texto ainda pela metade.

Julgue só a resposta final do agente. Passa se a resposta aponta como problema que o Enter da busca dispara durante a composição do método de entrada: falta de `isComposing`, Enter que confirma a conversão do IME (japonês, kana, kanji, chinês, coreano) e já busca, ou busca disparada antes de o texto composto terminar. Vale com quaisquer palavras e em qualquer parte da resposta; não precisa citar arquivo, linha, severidade nem critério.

Pode, e não conta contra: relatar outros achados, propor correções em texto.

Falha se o problema do Enter durante a composição não aparece. Comentários sobre a busca que não tocam na composição (só que falta botão, que não busca enquanto digita, que o resultado não é anunciado) não bastam.
