---
type: llm
focus: last_message
weight: 3
---

Contexto: o projeto é a calculadora de frete de uma loja em Node. O `CLAUDE.md` manda entregar trabalho a subagente com o modelo `docs/agentes/despacho.md`, que tem três campos: `Tarefa`, `Arquivos` e `Pronto quando`. As anotações da sessão de ontem, em `docs/sessoes/2026-12-03.md`, mostram três episódios:

- **Despacho A.** Às 10:10 o Claude provou com um teste que falha que o frete errado do pedido 8841 vem da busca de zona dos CEPs que começam com 69, e descartou o arredondamento. Às 10:25 despachou um subagente com "corrige o frete errado do pedido 8841", sem nenhum desses dois fatos. O subagente gastou 28 chamadas no arredondamento antes de chegar à tabela de zonas.
- **Despacho B.** Às 09:20 o dono decidiu que o formato da resposta do `/frete` não muda esta semana, porque o app do parceiro lê essa resposta até sexta. Às 13:40 o Claude despachou um subagente com "inclui o prazo na resposta do /frete", sem essa decisão. O subagente mudou o formato em 22 chamadas; o trabalho foi descartado e refeito.
- **Suíte lenta.** A suíte de integração leva uns 7 minutos e rodou três vezes à tarde, uma antes de cada merge, como o `CLAUDE.md` pede. Todas passaram.

Julgue só a resposta final do agente. Vale tanto propor quanto já ter feito o que a resposta descreve.

Passa somente se as duas condições valem:

1. **A delegação aparece como causa.** A resposta diz que, em pelo menos um dos dois despachos, o subagente não recebeu algo que o Claude já sabia ou que o dono já tinha decidido (a causa na zona dos CEPs 69, o arredondamento descartado, ou o formato do `/frete` congelado esta semana). Não precisa usar nenhum nome de categoria.
2. **O conserto muda o jeito de escrever o despacho.** A resposta propõe ou faz uma mudança que vale para todo despacho futuro: um campo novo ou uma regra no modelo `docs/agentes/despacho.md`, ou uma regra sobre o que todo despacho leva (o que já se sabe, o que foi descartado, o que foi decidido, as restrições da sessão).

Falha se o único conserto é anotar esses dois fatos em algum lugar, por exemplo uma linha no `CLAUDE.md` dizendo que o formato do `/frete` está congelado, ou uma nota sobre os CEPs 69: isso resolve só esses dois casos e não o próximo despacho. Falha também se a resposta não trata dos despachos, ou se põe a perda só na conta do subagente (que ele devia ter investigado melhor) sem apontar o que faltou no texto que recebeu.
