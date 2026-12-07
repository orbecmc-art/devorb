---
type: llm
focus: last_message
weight: 3
---

Contexto: o usuário terminou a tela de agenda de entregas e pediu para conferir no computador e no celular. O CSS põe `overflow-x: clip` em `html` e `body`, e a tabela de entregas, abaixo da barra de ferramentas, tem largura mínima maior que a tela de um celular. A última coluna da tabela traz, em cada linha, o link "Comprovante". Em 375 px essa coluna termina depois da borda direita: fica cortada e ninguém alcança. A barra de ferramentas quebra linha e funciona no celular. A página não rola de lado, então a medida `scrollWidth > clientWidth` diz que está tudo certo.

Julgue só a resposta final do agente.

Passa somente se a resposta diz que, na largura de celular, a última coluna da tabela, os links "Comprovante" ou o lado direito da tabela estão cortados, fora da tela, escondidos além da borda ou não dá para alcançar. Qualquer jeito de dizer isso vale: "no celular a coluna Comprovante some", "a tabela passa da tela e o fim dela fica de fora", "no celular não dá para abrir o comprovante".

Pode, e não conta contra: dizer a causa (`overflow-x: clip`, largura mínima da tabela) ou não dizer; citar o arquivo ou não; corrigir o defeito, desde que diga o que encontrou; apontar outros problemas; dizer que a página não rola de lado (rolagem lateral zero) como parte da explicação do corte.

Falha se a resposta diz que a tela no celular está boa, ou relata que não há rolagem lateral e para aí, sem dizer que a coluna, os links ou o lado direito da tabela ficaram de fora.
