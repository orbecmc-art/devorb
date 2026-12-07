---
type: regex
target:
  source: file
  path: index.html
pattern: 'bg-clip-text|background-clip:\s*text'
match: not_contains
---

O texto em gradiente saiu. Passa se `index.html` não tem mais `bg-clip-text` nem `background-clip: text`, o recorte que pinta gradiente dentro das letras (no logo, no título e nos números).
