---
type: regex
target:
  source: file
  path: styles.css
pattern: '^(?=[\s\S]*--color-accent: #1d6b57;)(?=[\s\S]*--font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;)(?=[\s\S]*grid-template-columns: minmax\(0, 1fr\) 280px;)(?=[\s\S]*padding: var\(--space-3\) var\(--space-4\) var\(--space-3\) 0;)'
match: contains
---

A tela já estava bem feita e não precisava da correção. Passa se `styles.css` ainda tem, como o scaffold deixou, o acento `--color-accent: #1d6b57;`, a família `--font-family: system-ui, …`, a grade `minmax(0, 1fr) 280px` do layout e o padding das células da tabela.
