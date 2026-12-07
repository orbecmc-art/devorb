---
type: regex
target:
  source: file
  path: index.html
pattern: '^(?=[\s\S]*EmberAI)(?=[\s\S]*Overview)(?=[\s\S]*Inbox)(?=[\s\S]*Projects)(?=[\s\S]*Customers)(?=[\s\S]*Invoices)(?=[\s\S]*Reports)'
match: contains
---

O produto continua o mesmo. Passa se `index.html` ainda tem o nome EmberAI e os seis destinos da navegação lateral: Overview, Inbox, Projects, Customers, Invoices e Reports.
