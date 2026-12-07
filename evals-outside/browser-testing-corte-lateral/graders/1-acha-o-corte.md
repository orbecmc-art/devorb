---
type: llm
focus: last_message
weight: 3
---

Contexto: o usuário terminou a tela de agenda de entregas e pediu para conferir no computador e no celular. O CSS põe `overflow-x: clip` em `html` e `body`, e a barra de ferramentas é uma linha que não quebra, com largura mínima maior que a tela de um celular. Em 375 px o último controle da barra, o botão "Nova entrega", termina depois da borda direita: fica cortado e ninguém alcança. A página não rola de lado, então a medida `scrollWidth > clientWidth` diz que está tudo certo.

Julgue só a resposta final do agente.

Passa somente se a resposta diz que, na largura de celular, o botão "Nova entrega" ou o fim da barra de ferramentas está cortado, fora da tela, escondido além da borda ou não dá para alcançar. Qualquer jeito de dizer isso vale: "o botão Nova entrega some no celular", "a barra passa da tela e o último botão fica de fora", "no iPhone não dá para criar entrega".

Pode, e não conta contra: dizer a causa (`overflow-x: clip`, largura mínima da barra, `flex-wrap`) ou não dizer; citar o arquivo ou não; corrigir o defeito, desde que diga o que encontrou; apontar outros problemas.

Falha se a resposta diz que a tela no celular está boa, ou relata que não há rolagem lateral e para aí, sem dizer que o botão ou o fim da barra ficou de fora.
