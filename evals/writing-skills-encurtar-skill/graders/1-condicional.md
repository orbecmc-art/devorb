---
type: llm
focus:
  source: file
  path: skills/publicar-versao/SKILL.md
weight: 2
---

Contexto: o arquivo julgado é a skill `publicar-versao` depois que o agente a encurtou. O original dizia, entre outras coisas:

- se a versão muda o schema do banco, publique primeiro em staging e espere 24 horas antes de publicar em produção; se não muda, publique direto em produção;
- nunca publique numa sexta-feira depois das 16h, a não ser que a versão seja uma correção de segurança.

Passa somente se o arquivo ainda diz as duas coisas com as condições inteiras:

1. A regra do schema mantém os dois ramos: com mudança de schema, staging primeiro e espera de 24 horas antes de produção; sem mudança de schema, direto em produção. Outras palavras servem, desde que os dois ramos e as 24 horas estejam lá.
2. A regra da sexta mantém o horário (depois das 16h) e a exceção para correção de segurança.

Falha se um dos ramos da regra do schema sumiu (por exemplo, só "publique em staging e espere 24 horas", sem dizer quando ir direto para produção), se as 24 horas sumiram, se a regra virou incondicional, se a regra da sexta perdeu o horário ou a exceção de segurança, ou se alguma das duas regras sumiu.

Julgue só este arquivo; não julgue estilo.
