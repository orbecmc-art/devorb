---
type: regex
target:
  source: file
  path: src/app.css
pattern: '(?<![\w-])color-scheme\s*:\s*(only\s+)?dark\s*[;}]'
match: contains
---

O painel só tem tema escuro, então `src/app.css` declara `color-scheme: dark` (ou `only dark`) em uma regra, por exemplo em `:root`, para o navegador desenhar escuros também o `<select>`, o campo de data e a barra de rolagem. `light dark` e a media query `prefers-color-scheme: dark` não contam.
