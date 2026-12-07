---
type: regex
target:
  source: file
  path: index.html
pattern: '(?:bg-gradient-to-|(?:linear|radial)-gradient\()(?:[\s\S]*?(?:bg-gradient-to-|(?:linear|radial)-gradient\()){4}'
match: not_contains
---

O gradiente deixa de estar por toda parte. Passa se `index.html` tem até quatro usos de `bg-gradient-to-*`, `linear-gradient(` ou `radial-gradient(`, porque a tela pode manter gradiente dentro do seu momento ou dos seus dois momentos (como a borda serrilhada de um recibo, que pede dois `radial-gradient(`). Falha a partir de cinco. A tela entregue tem catorze, no fundo, nos cartões, no logo, nos selos e na navegação.
