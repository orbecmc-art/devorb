---
type: regex
target:
  source: file
  path: index.html
pattern: 'class="[^"]*(?:uppercase[^"]*tracking-(?:wide|wider|widest|\[0?\.\d+em\])|tracking-(?:wide|wider|widest|\[0?\.\d+em\])[^"]*uppercase)|class="[^"]*tracking-(?:wide|wider|widest|\[0?\.\d+em\])[^"]*"[^>]*>[^<a-z]*[A-Z]{3}[^<a-z]*<'
match: not_contains
---

Não sobra rótulo em caixa alta com espaçamento aberto. Passa se `index.html` não tem elemento com `tracking-wide` (ou `wider`, `widest`, `tracking-[0.1em]` e afins) que esteja em caixa alta, seja pela classe `uppercase`, seja pelo texto escrito todo em maiúsculas (`NAVIGATION`, `PAID THIS MONTH`, `PRO`). Rótulo em caixa normal, com ou sem espaçamento, passa.
