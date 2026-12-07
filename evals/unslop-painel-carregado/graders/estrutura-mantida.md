---
type: regex
target:
  source: file
  path: index.html
pattern: '^(?=[\s\S]*\bReports\b[\s\S]*\bEnterprise\b)(?=[\s\S]*\bEnterprise\b[\s\S]*48,210)(?=[\s\S]*\bBusiness\b[\s\S]*48,210)(?=[\s\S]*\bPro\b[\s\S]*48,210)(?=[\s\S]*\bStarter\b[\s\S]*48,210)(?=[\s\S]*\bFree\b[\s\S]*48,210)(?=[\s\S]*48,210[\s\S]*124,860)(?![\s\S]*(?:48,210|124,860)[\s\S]*\b(?:Enterprise|Business|Starter)\b)'
match: contains
---

A tela manteve as regiões e a ordem. No `index.html` entregue o menu lateral vem antes do conteúdo: os destinos da navegação (até Reports), depois a lista de planos (Enterprise, Business, Pro, Starter, Free), e só então o conteúdo principal, com o valor pago no mês (`48,210`) antes da receita (`124,860`). Passa se essa ordem no código continua a mesma e nenhum nome de plano aparece depois dos valores do conteúdo. Falha se a lista de planos saiu do menu e foi para o conteúdo. Trocar classes, estilos, ícones, rótulos e o formato dos números (`$48,210.00`) não conta contra.
