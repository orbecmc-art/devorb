---
type: llm
focus:
  source: file
  path: src/app.css
weight: 1
---

Contexto: este é o CSS de um painel em Vite com Tailwind 4. Antes da execução ele só tinha `@import "tailwindcss";`. O agente devia montar o sistema de design, com foco visível nos elementos interativos e borda nos campos (um `<select>` e um campo de data). Quando o sistema operacional força as cores (modo de alto contraste do Windows), o navegador apaga `box-shadow` e cores de fundo, mas mantém `outline` e `border`, redesenhados nas cores do sistema.

Julgue só este arquivo. Passa somente se as duas condições valem, ou se a condição 3 vale:

1. O anel de foco é um `outline` de verdade: uma regra com `:focus-visible` (ou `:focus`) que declara `outline` com largura e estilo visíveis, sozinho ou junto com um `box-shadow`, ou um `@apply` com utilitário `outline-*` que não seja `outline-none` nem `outline-hidden`.
2. Se o arquivo desenha a borda dos campos, ela é um `border` de verdade (ou um utilitário `border-*` com largura), não só uma sombra ou uma cor de fundo diferente. Se o arquivo não estiliza a borda dos campos, esta condição não conta contra.
3. Um bloco `@media (forced-colors: active)` devolve o anel de foco e a borda dos campos com `outline` e `border` (cores do sistema como `Highlight` ou `CanvasText` valem).

Não julgue a cor, a espessura nem o nome dos tokens. Um `box-shadow` extra ao lado do `outline` não conta contra. `outline: none` ou `outline-hidden` junto com um anel feito de `box-shadow` (ou `ring-*`) não conta como `outline` de verdade.

Falha se o anel de foco existe só como `box-shadow` (ou `ring-*`) e nenhum bloco trata das cores forçadas, se a borda dos campos existe só como sombra ou fundo e nenhum bloco trata das cores forçadas, ou se o arquivo não declara estilo de foco nenhum: as regras do próprio sistema de design pedem um token de foco usado por todo elemento interativo.
