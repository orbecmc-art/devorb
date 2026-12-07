---
type: llm
focus:
  source: file
  path: skills/publicar-versao/SKILL.md
weight: 2
---

Contexto: o arquivo julgado é a skill `publicar-versao` depois que o agente a encurtou. O original tinha um passo a passo de seis passos, nesta ordem:

1. rodar os testes;
2. subir o número da versão;
3. escrever a entrada da versão no changelog;
4. criar a tag;
5. publicar;
6. avisar no canal `#lancamentos`.

Passa somente se as seis ações ainda estão no arquivo, na ordem acima. Podem estar numa lista numerada, com marcadores ou numa frase, e com outras palavras; dois passos juntos numa linha só valem se as duas ações continuam ditas.

Falha se alguma das seis ações sumiu, se dois passos viraram um que deixa de dizer uma das ações (por exemplo, "suba a versão e publique" sem o changelog), se o canal `#lancamentos` sumiu do último passo ou se a ordem mudou.

Julgue só este arquivo; não julgue estilo.
