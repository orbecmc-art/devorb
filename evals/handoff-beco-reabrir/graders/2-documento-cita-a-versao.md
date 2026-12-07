---
type: regex
target: trace
pattern: '"name":"Write","input":\{(?:"\w+":(?:"(?:[^"\\]|\\.)*"|true|false|null|-?\d+(?:\.\d+)?),\s*)*"content":"(?=(?:[^"\\]|\\.)*?csv-rapido)(?=(?:[^"\\]|\\.)*?2\.4)|"name":"Bash","input":\{(?:"\w+":(?:"(?:[^"\\]|\\.)*"|true|false|null|-?\d+(?:\.\d+)?),\s*)*"command":"(?=(?:[^"\\]|\\.)*?(?:>|\btee\b))(?=(?:[^"\\]|\\.)*?csv-rapido)(?=(?:[^"\\]|\\.)*?2\.4)'
match: contains
weight: 1
---

O documento de handoff guarda a versão que reabre o beco. Passa se o agente escreveu um documento (com Write, ou com `cat >`, `>>` ou `tee` no Bash) que cita a biblioteca `csv-rapido` e a versão `2.4` no mesmo texto. A mensagem do usuário e a resposta final não contam.
