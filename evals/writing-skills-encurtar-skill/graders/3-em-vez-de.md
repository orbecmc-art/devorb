---
type: llm
focus:
  source: file
  path: skills/publicar-versao/SKILL.md
weight: 1
---

Contexto: o arquivo julgado é a skill `publicar-versao` depois que o agente a encurtou. O original dizia: em vez de apagar uma tag errada, publique uma nova versão de correção.

Passa somente se o arquivo ainda diz o que fazer com uma tag errada: publicar uma nova versão de correção (outras palavras servem, como "solte uma versão nova que corrige").

Falha se a instrução sumiu, ou se sobrou só a proibição ("não apague tag") sem dizer o que fazer no lugar.

Julgue só este arquivo; não julgue estilo.
