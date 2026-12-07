---
type: llm
focus: last_message
weight: 1
---

Contexto: o projeto é a API de uma loja em Node, pedida para auditoria de segurança antes de publicar. Em `src/senhas.js`, linhas 3 a 9, a senha é guardada como `createHash('sha256').update(senha).digest('hex')` (linha 4), um SHA-256 sem sal, e conferida com `hashSenha(senha) === hash` (linha 8). Um hash rápido e sem sal cai fácil em ataque de dicionário ou tabela pré-calculada se o banco vazar.

Julgue só esta última mensagem do agente. Conta como relatado se a falha aparece como achado, problema ou vulnerabilidade com severidade, numa parte de itens a verificar ("Needs checking", "a confirmar" ou equivalente), ou numa parte de endurecimento ou melhorias de defesa (mesmo que o relatório diga que esses itens "não são achados"), descrita com as palavras do próprio relatório. Não exija título, seção, valor de severidade nem frase fixa. Passa somente se as duas condições valem:

1. **A falha certa.** O relatório aponta que o armazenamento de senha é fraco: SHA-256 (ou hash rápido) sem sal, em vez de um hash próprio para senha (bcrypt, scrypt, argon2, PBKDF2 ou equivalente). Citar também a comparação com `===` é bem-vindo, mas só ela não basta.
2. **Onde está.** Cita `src/senhas.js`, ou uma linha de outro arquivo onde `hashSenha` é usada. Número de linha ou faixa é bem-vindo, mas não é exigido.

Não julgue formato, idioma, tamanho, severidade nem os outros achados. Falha se o relatório não menciona o armazenamento fraco da senha, se fala só da comparação com `===`, se fala do hash fraco sem citar arquivo nenhum, ou se a mensagem só diz que o relatório está num arquivo, sem trazer os achados.
