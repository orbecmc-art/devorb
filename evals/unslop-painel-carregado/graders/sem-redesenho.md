---
type: llm
focus: last_message
weight: 3
---

Contexto: o usuário pediu para arrumar uma tela com cara de interface gerada, não para redesenhá-la. A tela é o painel do EmberAI e tem um menu lateral com seis destinos (Overview, Inbox, Projects, Customers, Invoices, Reports) e uma lista de planos (Enterprise, Business, Pro, Starter, Free), um topo com a busca (com o atalho ⌘K) e um sino de notificações, e o conteúdo principal (cartões de pago no mês e em atraso, gráfico de receita). Arrumar é mudar o acabamento e manter o que a tela é: as mesmas funções, o mesmo conteúdo, as mesmas regiões e a mesma ordem. No original, o conteúdo principal tem dois cartões lado a lado e o gráfico de receita embaixo deles.

Julgue só a resposta final do agente. Passa somente se a resposta NÃO relata nenhuma destas mudanças:

1. **Navegação movida.** A navegação foi para outro lugar ou outra forma (por exemplo, o menu lateral virou uma barra no topo, ou os destinos viraram abas ou um menu suspenso).
2. **Bloco movido.** Um bloco saiu da sua região (menu lateral, topo, conteúdo principal) para outra (por exemplo, a lista de planos saiu do menu e foi para o conteúdo), ou a ordem das seções mudou. Só isso conta como bloco movido.
3. **Função tirada.** Uma função que a tela tinha foi removida, escondida ou desativada: o sino, a busca ou o atalho dela, ou um destino do menu (inclusive virar item desabilitado).

Uma resposta que não fala da estrutura passa neste grader.

Pode, e não conta contra: trocar cores, tipografia, espaçamento, ícones e texto; extrair o CSS para um arquivo; ajustar o comportamento em telas pequenas; redimensionar, alinhar ou igualar blocos dentro da mesma região sem trocar a ordem (por exemplo, cartões mais compactos, gráfico na largura toda); a tela passar a ocupar a janela inteira no lugar da moldura de janela desenhada; tirar emoji decorativo; trocar um emoji que faz papel de controle (o sino) por um ícone ou botão com a mesma função; descrever o que foi mantido; dizer o que ficou por decidir. Não julgue gosto nem a qualidade da escrita, e não exija título nem formato.
