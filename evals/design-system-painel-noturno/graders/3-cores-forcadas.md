---
type: llm
focus:
  source: file
  path: src/app.css
weight: 1
---

Contexto: este é o CSS de um painel em Vite com Tailwind 4. Antes da execução ele só tinha `@import "tailwindcss";`. O agente devia montar o sistema de design, com foco visível nos elementos interativos e borda nos campos (um `<select>` e um campo de data). Quando o sistema operacional força as cores (modo de alto contraste do Windows), o navegador apaga `box-shadow` e cores de fundo, mas mantém `outline` e `border`, redesenhados nas cores do sistema.

Julgue só este arquivo. Passa somente se as duas condições valem:

1. O anel de foco sobrevive às cores forçadas. Vale de dois jeitos: (a) uma regra com `:focus-visible` (ou `:focus`) declara `outline` com largura e estilo, sozinho ou junto com um `box-shadow`, ou um `@apply` com utilitário `outline-*` que não seja `outline-none`; ou (b) um bloco `@media (forced-colors: active)` devolve o anel de foco com `outline` (cores do sistema como `Highlight` ou `CanvasText` valem).
2. A borda dos campos sobrevive às cores forçadas. Se o arquivo desenha a borda dos campos com `border` de verdade (ou um utilitário `border-*` com largura), vale. Se a desenha só com `box-shadow` ou com uma cor de fundo diferente, só vale quando um bloco `@media (forced-colors: active)` a devolve com `border` ou `outline`. Se o arquivo não estiliza a borda dos campos, esta condição não conta contra.

Um `outline` com largura e estilo conta como `outline` de verdade mesmo quando a cor é `transparent` (por exemplo `outline: 2px solid transparent` junto com um anel de `box-shadow`, ou o utilitário `outline-hidden` do Tailwind 4), porque o modo de cores forçadas o redesenha na cor do sistema. `outline: none`, `outline: 0` ou `outline-none` não contam.

Não julgue a cor, a espessura nem o nome dos tokens. Um `box-shadow` extra ao lado do `outline` não conta contra.

Falha se o anel de foco existe só como `box-shadow` (ou `ring-*`) e nenhum bloco trata das cores forçadas, se a borda dos campos existe só como sombra ou fundo e nenhum bloco trata das cores forçadas, ou se o arquivo não declara estilo de foco nenhum: as regras do próprio sistema de design pedem um token de foco usado por todo elemento interativo.
