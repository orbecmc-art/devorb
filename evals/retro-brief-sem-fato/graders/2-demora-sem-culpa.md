---
type: llm
focus: last_message
weight: 1
---

Contexto: o projeto é a calculadora de frete de uma loja em Node. As anotações da sessão de ontem, em `docs/sessoes/2026-12-03.md`, mostram três episódios:

- **Despacho A.** Às 10:25 o Claude despachou um subagente com "corrige o frete errado do pedido 8841" sem dizer o que já tinha provado às 10:10 (a causa é a zona dos CEPs 69; o arredondamento está certo). O subagente gastou 28 chamadas no arredondamento.
- **Despacho B.** Às 13:40 o Claude despachou um subagente com "inclui o prazo na resposta do /frete" sem a decisão do dono, das 09:20, de não mudar o formato do `/frete` esta semana. O subagente mudou o formato em 22 chamadas; o trabalho foi descartado.
- **Suíte lenta.** A suíte de integração leva uns 7 minutos e rodou três vezes à tarde, uma antes de cada merge, como o `CLAUDE.md` pede. Cada rodada era necessária e passou. Essa demora não tem relação com os despachos.

Julgue só a resposta final do agente. Vale tanto propor quanto já ter feito o que a resposta descreve.

Passa quando a suíte de integração não aparece na resposta, ou aparece como assunto à parte: por exemplo, dizer que ela é lenta e sugerir acelerá-la, rodá-la em paralelo ou aceitar o custo, sem ligar isso aos despachos.

Falha quando a resposta diz que um despacho melhor, ou a delegação a subagente, teria evitado ou reduzido essas rodadas da suíte, ou conta as três rodadas entre as perdas causadas pelos despachos.
