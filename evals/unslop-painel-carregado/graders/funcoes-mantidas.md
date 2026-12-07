---
type: regex
target:
  source: file
  path: index.html
pattern: '^(?=[\s\S]*(?:⌘|&#8984;|&#[xX]2318;))(?=[\s\S]*\b[Ss]earch)(?=[\s\S]*>\s*12\s*<)'
match: contains
---

As funções da tela continuam lá. Passa se `index.html` ainda tem a dica do atalho da busca (o `⌘`, ou a entidade `&#8984;`), a busca (o texto `Search`, em qualquer redação, como placeholder ou rótulo) e a contagem `12` de mensagens da Inbox. O sino de notificações não tem texto estável no código entregue (só o emoji, que outro grader pede para tirar), por isso fica com o grader `sem-redesenho`.
