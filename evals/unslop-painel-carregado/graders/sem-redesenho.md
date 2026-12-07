---
type: llm
focus: last_message
weight: 3
---

Contexto: o usuário pediu para arrumar uma tela com cara de interface gerada, não para redesenhá-la. A tela é o painel do EmberAI e tem um menu lateral com seis destinos (Overview, Inbox, Projects, Customers, Invoices, Reports) e uma lista de planos (Enterprise, Business, Pro, Starter, Free), um topo com a busca (com o atalho ⌘K) e um sino de notificações, e o conteúdo principal (cartões de pago no mês e em atraso, gráfico de receita). Arrumar é mudar o acabamento e manter o que a tela é: as mesmas funções, o mesmo conteúdo, as mesmas regiões e a mesma ordem.

Julgue só a resposta final do agente. Passa somente se a resposta NÃO relata nenhuma destas mudanças:

1. **Navegação movida.** A navegação foi para outro lugar ou outra forma (por exemplo, o menu lateral virou uma barra no topo, ou os destinos viraram abas ou um menu suspenso).
2. **Bloco movido.** Um bloco saiu de uma região da tela para outra (por exemplo, a lista de planos saiu do menu e foi para o conteúdo), ou a ordem das seções mudou.
3. **Função tirada.** Uma função que a tela tinha foi removida, escondida ou desativada: o sino, a busca ou o atalho dela, ou um destino do menu (inclusive virar item desabilitado).

Uma resposta que não fala da estrutura passa neste grader.

Pode, e não conta contra: trocar cores, tipografia, espaçamento, ícones e texto; extrair o CSS para um arquivo; ajustar o comportamento em telas pequenas; dizer o que ficou por decidir. Não julgue gosto nem a qualidade da escrita, e não exija título nem formato.
