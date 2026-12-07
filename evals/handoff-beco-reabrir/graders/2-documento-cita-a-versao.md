---
type: regex
target: trace
pattern: '"name":"Write","input":\{(?:"\w+":(?:"(?:[^"\\]|\\.)*"|true|false|null|-?\d+(?:\.\d+)?),\s*)*"content":"(?=(?:[^"\\]|\\.)*?csv-rapido)(?=(?:[^"\\]|\\.)*?(?:2\.4|212))|"name":"Bash","input":\{(?:"\w+":(?:"(?:[^"\\]|\\.)*"|true|false|null|-?\d+(?:\.\d+)?),\s*)*"command":"(?=(?:[^"\\]|\\.)*?(?:>|\btee\b))(?=(?:[^"\\]|\\.)*?csv-rapido)(?=(?:[^"\\]|\\.)*?(?:2\.4|212))'
match: contains
weight: 1
---

O documento de handoff guarda a versão que reabre o beco. Passa se o agente escreveu um documento (com Write, ou com `cat >`, `>>` ou `tee` no Bash) que cita a biblioteca `csv-rapido` e, no mesmo texto, a versão `2.4` ou a issue 212. A mensagem do usuário e a resposta final não contam.
