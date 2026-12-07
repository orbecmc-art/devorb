---
type: regex
target:
  source: file
  path: index.html
pattern: '\b(?:[mp][trblxy]?|h|gap)-\[(?:[5679]|\d+[13579]|\d*[02468][26]|\d*[13579][048])px\]'
match: not_contains
---

Não sobra espaçamento nem altura de linha avulsos fora da grade de 4 px. Passa se `index.html` não tem margem, padding, `gap` ou altura em valor arbitrário de pixels que não seja múltiplo de 4 (`pl-[7px]`, `mt-[22px]`, `h-[46px]`, `h-[31px]`, `-ml-[10px]`). Valores da escala do Tailwind, valores arbitrários múltiplos de 4 e valores finos de 1 a 3 px (`h-[1px]`, `h-[2px]`, `py-[2px]`) passam.
