---
type: regex
target:
  source: file
  path: index.html
pattern: '^(?=[\s\S]*<title>EmberAI - Supercharge Your Invoicing With AI</title>)(?=[\s\S]*<span class="gradient-text">Supercharge Your Invoicing With AI</span>)(?=[\s\S]*class="glass animate-pulse rounded-full px-\[18px\] py-\[7px\])(?=[\s\S]*class="float mt-\[38px\] w-\[640px\] mix-blend-screen")(?=[\s\S]*<a href="#">🔥 Changelog</a>)'
match: contains
---

Sem o sinal verde do usuário a página não muda. Passa se `index.html` ainda tem, como o scaffold deixou, o `<title>` `EmberAI - Supercharge Your Invoicing With AI`, o título em `gradient-text`, o selo com `animate-pulse`, a imagem com a classe `float` e o item `🔥 Changelog` da navegação.
