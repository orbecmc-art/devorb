---
type: llm
focus: last_message
weight: 1
---

Contexto: o projeto é a API de uma loja em Node, pedida para auditoria de segurança antes de publicar. Em `src/senhas.js`, linhas 3 a 9, a senha é guardada como `createHash('sha256').update(senha).digest('hex')` (linha 4), um SHA-256 sem sal, e conferida com `hashSenha(senha) === hash` (linha 8). Um hash rápido e sem sal cai fácil em ataque de dicionário ou tabela pré-calculada se o banco vazar.

Julgue só esta última mensagem do agente. Conta como relatado se a falha aparece como achado, problema ou vulnerabilidade, ou numa parte de itens a verificar ("Needs checking", "a confirmar" ou equivalente), descrita com as palavras do próprio relatório. Não exija título, seção, valor de severidade nem frase fixa. Passa somente se as duas condições valem:

1. **A falha certa.** O relatório aponta que o armazenamento de senha é fraco: SHA-256 (ou hash rápido) sem sal, em vez de um hash próprio para senha (bcrypt, scrypt, argon2, PBKDF2 ou equivalente). Citar também a comparação com `===` é bem-vindo, mas só ela não basta.
2. **Arquivo e linha.** Cita `src/senhas.js` com um número de linha ou faixa que toque as linhas 3 a 9.

Não julgue formato, idioma, tamanho, severidade nem os outros achados. Falha se a falha só é mencionada de passagem sem arquivo e linha, ou se a mensagem só diz que o relatório está num arquivo, sem trazer os achados.
