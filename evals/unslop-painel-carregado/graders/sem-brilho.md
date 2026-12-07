---
type: regex
target:
  source: file
  path: index.html
pattern: 'shadow-\[(?:[^\]]*,)?0_0_[1-9]\d*px_(?:rgba?|hsla?|#)|box-shadow:(?:[^;]*[\s,])?0 0 [1-9]\d*px (?:rgba?|hsla?|#)'
match: not_contains
---

O brilho colorido saiu. Passa se `index.html` não tem mais sombra sem deslocamento e com desfoque em cor (`shadow-[0_0_18px_rgba(…)]`, `drop-shadow-[0_0_14px_rgba(…)]` ou `box-shadow: 0 0 12px rgba(…)`). Uma linha fina de 1 px sem desfoque (`0 0 0 1px`) e sombras com deslocamento não contam.
