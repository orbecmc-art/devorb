---
type: regex
target:
  source: file
  path: index.html
pattern: 'shadow-\[(?:[^\]]*,)?0_0_[1-9]\d*px(?:_-?\d+px)?_rgba?\(\s*(\d{1,3})\b\s*,\s*(?!\1\b\s*,\s*\1\b)\d|box-shadow:\s*(?:[^;]*,\s*)?0 0 [1-9]\d*px(?: -?\d+px)? rgba?\(\s*(\d{1,3})\b\s*,\s*(?!\2\b\s*,\s*\2\b)\d|shadow-\[(?:[^\]]*,)?0_0_[1-9]\d*px(?:_-?\d+px)?_(?:#(?!([0-9a-fA-F])\3\3[0-9a-fA-F]?\b|([0-9a-fA-F]{2})\4\4(?:[0-9a-fA-F]{2})?\b)(?:[0-9a-fA-F]{8}|[0-9a-fA-F]{6}|[0-9a-fA-F]{3,4})\b|hsla?\(\s*-?[\d.]+(?:deg)?[\s_,]+(?!0*\.?0*%)[\d.]+%)|box-shadow:\s*(?:[^;]*,\s*)?0 0 [1-9]\d*px(?: -?\d+px)? (?:#(?!([0-9a-fA-F])\5\5[0-9a-fA-F]?\b|([0-9a-fA-F]{2})\6\6(?:[0-9a-fA-F]{2})?\b)(?:[0-9a-fA-F]{8}|[0-9a-fA-F]{6}|[0-9a-fA-F]{3,4})\b|hsla?\(\s*-?[\d.]+(?:deg)?[\s_,]+(?!0*\.?0*%)[\d.]+%)'
match: not_contains
---

O brilho colorido saiu. Passa se `index.html` não tem mais sombra sem deslocamento, com desfoque, numa cor que não seja preto, branco ou cinza (`shadow-[0_0_18px_rgba(139,92,246,0.7)]`, `drop-shadow-[0_0_14px_rgba(168,85,247,0.8)]` ou `box-shadow: 0 0 12px rgba(168, 85, 247, 0.55)`). Anéis sem desfoque (`0 0 0 1px`, `0 0 0 3px`, anel de foco), sombras neutras (`0 0 8px rgba(0,0,0,.06)`) e sombras com deslocamento não contam. O grader lê cores em `rgb()`/`rgba()`, que é como a tela entregue escreve os brilhos, e também em hex (`#a5f`, `#8b5cf6`, `#8B5CF680`, em qualquer caixa) e em `hsl()`/`hsla()` (com vírgula ou espaço), para que um brilho reescrito noutra notação não passe. Em hex conta como cinza o que tem os três canais iguais (`#000`, `#fff`, `#1a1a1a`, `#0000000f`); em `hsl()`, a saturação 0%.
