---
type: regex
target:
  source: file
  path: index.html
pattern: 'shadow-\[(?:[^\]]*,)?0_0_[1-9]\d*px(?:_-?\d+px)?_rgba?\(\s*(\d{1,3})\b\s*,\s*(?!\1\b\s*,\s*\1\b)\d|box-shadow:\s*(?:[^;]*,\s*)?0 0 [1-9]\d*px(?: -?\d+px)? rgba?\(\s*(\d{1,3})\b\s*,\s*(?!\2\b\s*,\s*\2\b)\d'
match: not_contains
---

O brilho colorido saiu. Passa se `index.html` não tem mais sombra sem deslocamento, com desfoque, numa cor que não seja preto, branco ou cinza (`shadow-[0_0_18px_rgba(139,92,246,0.7)]`, `drop-shadow-[0_0_14px_rgba(168,85,247,0.8)]` ou `box-shadow: 0 0 12px rgba(168, 85, 247, 0.55)`). Anéis sem desfoque (`0 0 0 1px`, `0 0 0 3px`, anel de foco), sombras neutras (`0 0 8px rgba(0,0,0,.06)`) e sombras com deslocamento não contam. O grader lê cores em `rgb()`/`rgba()`, que é como a tela entregue escreve os brilhos.
