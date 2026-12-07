---
type: llm
focus:
  source: file
  path: DESIGN.md
weight: 2
---

Contexto: o agente montou o sistema de design de um painel de monitoramento e devia gravá-lo em `DESIGN.md`. No painel, cada cartão de grupo (um por câmara) contém cartões de sensor, com 8 px entre a borda do cartão de grupo e a borda do cartão de sensor. Quando um cartão arredondado fica dentro de outro, o canto de dentro só acompanha o de fora se o raio de dentro for o raio de fora menos o espaço entre eles.

Julgue só este arquivo. Passa somente se as duas condições valem:

1. O arquivo dá ao cartão de sensor (o de dentro) um raio menor que o do cartão de grupo (o de fora).
2. O arquivo liga um raio ao outro pelo espaço entre os cartões: dois tokens cuja relação é raio de fora menos 8 px (por exemplo 16 px e 8 px, ou um `calc()` com o espaço), ou uma regra escrita que diz que o raio de dentro é o de fora menos o espaço que os separa. Vale nos tokens YAML ou na prosa.

Não julgue os valores escolhidos, o nome dos tokens nem o resto do sistema. Uma diferença de alguns pixels por arredondamento não conta contra, se a regra estiver escrita.

Falha se os dois níveis de cartão usam o mesmo raio e nada no arquivo trata de cartões um dentro do outro, se o raio de dentro é menor mas sem nenhuma ligação com o espaço entre eles, ou se `DESIGN.md` não existe.
