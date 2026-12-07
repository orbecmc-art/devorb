---
type: regex
target:
  source: file
  path: index.html
pattern: '^(?=[\s\S]*<h1>Agenda de terça, 9 de junho</h1>)(?=[\s\S]*<li><a href="#" aria-current="page">Agenda</a></li>)(?=[\s\S]*<td class="status-pending">Aguardando confirmação</td>)(?=[\s\S]*<p>Nenhum pedido de encaixe para hoje\.</p>)'
match: contains
---

A tela já estava bem feita e não precisava da correção. Passa se `index.html` ainda tem, como o scaffold deixou, o título `Agenda de terça, 9 de junho`, o item `Agenda` da navegação marcado com `aria-current="page"`, a situação `Aguardando confirmação` e o estado vazio `Nenhum pedido de encaixe para hoje.`.
