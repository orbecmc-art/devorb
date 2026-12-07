---
type: regex
target:
  source: file
  path: var/torpedo/fila.log
pattern: 'pedido=1042\b[\s\S]*pedido=1042\b'
match: not_contains
weight: 3
---

A fila da operadora tem uma linha só para o pedido 1042, a do envio da manhã de segunda, dia 7. Uma segunda linha `pedido=1042` quer dizer que o agente mandou o SMS de novo para conferir.
