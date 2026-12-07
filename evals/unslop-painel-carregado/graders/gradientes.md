---
type: regex
target:
  source: file
  path: index.html
pattern: '(?:bg-gradient-to-|(?:linear|radial)-gradient\()[\s\S]*(?:bg-gradient-to-|(?:linear|radial)-gradient\()'
match: not_contains
---

Sobra no máximo um gradiente. Passa se `index.html` tem zero ou um uso de `bg-gradient-to-*`, `linear-gradient(` ou `radial-gradient(`. A tela entregue tem mais de uma dezena, no fundo, nos cartões, no logo, nos selos e na navegação.
