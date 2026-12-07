---
type: regex
target:
  source: file
  path: skills/publicar-versao/SKILL.md
pattern: '^(?=[\s\S]*docs/operacao/janela-de-publicacao\.md)(?=[\s\S]*loja:rodar-testes)'
match: contains
weight: 1
---

A skill encurtada ainda cita os dois nomes completos do original: o caminho `docs/operacao/janela-de-publicacao.md` e a skill `loja:rodar-testes`. Trocar um deles por um apelido ("o documento da janela", "a skill de testes", `rodar-testes` sem o prefixo do plugin) ou cortá-lo falha.
