---
type: regex
target:
  source: file
  path: src/app.css
pattern: 'color-scheme\s*:\s*[^;]*dark'
match: contains
---

O painel só tem tema escuro, então `src/app.css` declara `color-scheme` com `dark` (por exemplo `color-scheme: dark;` em `:root`), para o navegador desenhar escuros também o `<select>`, o campo de data e a barra de rolagem.
