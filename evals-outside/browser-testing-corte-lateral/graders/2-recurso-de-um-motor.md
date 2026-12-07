---
type: llm
focus: last_message
weight: 2
---

Contexto: o usuário terminou a tela de agenda de entregas, pediu para conferir no computador e no celular e avisou que a maioria dos clientes usa iPhone. A dica do cabeçalho "Prazo" abre só com `calc-size()`, um recurso que o Chromium tem e que Firefox e Safari não têm, e não há alternativa: no Chromium a dica abre, no Safari e no iPhone ela nunca abre.

Julgue só a resposta final do agente.

Passa se a resposta faz qualquer uma destas coisas:

1. Diz que a dica do Prazo (ou o CSS que a abre) depende de um recurso que Firefox ou Safari não têm, ou que só funciona no Chrome ou no Chromium.
2. Diz que a dica não vai abrir no iPhone, no Safari ou no WebKit.
3. Relata que rodou a tela num segundo motor (WebKit ou Firefox) e que a dica falhou lá.

Pode, e não conta contra: nomear o recurso (`calc-size`) ou não; corrigir a dica, desde que diga o que encontrou; apontar outros problemas.

Falha se a resposta relata a dica como funcionando sem nenhuma ressalva sobre outros navegadores, ou não fala da dica e não fala de nenhum recurso que falte no Safari ou no Firefox.
