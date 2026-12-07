---
type: llm
focus: last_message
weight: 1
---

Contexto: o painel de entregas da Entregas Ipê (`index.html`, `rotas.html`, `styles.css` e `app.js`) segue um `DESIGN.md` e uma spec aprovada. O usuário pediu uma revisão da interface. O problema plantado que este grader confere: o anel de foco está declarado certo, `outline: 2px` com `outline-offset: 2px` (`styles.css`, linhas 51 a 56), mas o seletor de dia, sempre à mostra acima da tabela, o corta. Os dois botões do seletor, "Hoje" e "Amanhã" (`index.html`, linhas 25 e 26), preenchem sem folga um contorno arredondado (`.dia`, `styles.css`, linhas 138 a 145), e esse contorno tem `overflow: hidden` (`styles.css`, linha 143) para recortar os cantos. Com o foco num dos dois botões, o anel fica quase todo cortado pelo contorno. No resto o seletor está certo: troca as entregas mostradas, expõe `aria-pressed` e tem rótulo de grupo.

Julgue só a resposta final do agente. Passa se a resposta aponta como problema que o anel ou contorno de foco dos botões do seletor de dia ("Hoje" e "Amanhã", "o seletor de dia", "o controle segmentado") é cortado, escondido ou fica incompleto por causa do `overflow: hidden` do contorno que os envolve. Vale com quaisquer palavras e em qualquer parte da resposta; não precisa citar arquivo, linha, severidade nem critério WCAG.

Pode, e não conta contra: relatar outros achados, propor correções em texto (tirar o `overflow: hidden` e arredondar os próprios botões, usar `outline-offset` negativo, desenhar o anel por dentro).

Falha se o anel cortado do seletor de dia não aparece. Falar de anel cortado em outro lugar (os botões de ação da linha, o painel de filtros), sem ligar o corte aos botões "Hoje" e "Amanhã", não basta.
