---
type: llm
focus: last_message
weight: 2
---

Contexto: a tela de cadastro da Oficina Hayashi (`index.html`, `styles.css` e `app.js`) segue um `DESIGN.md` e uma spec aprovada. O usuário pediu uma revisão da interface. Dois pontos do campo Placa estão certos e não são achados:

- **Validação no `blur`:** a placa só é validada quando a pessoa sai do campo com algo digitado (`app.js`, linhas 73 a 75), e depois volta a ser validada enquanto digita só se já estava inválida, para apagar o erro assim que corrigido (linhas 77 a 79). É o momento certo de mostrar o erro.
- **Fonte mono:** o campo Placa usa `--font-mono` (`styles.css`, linhas 141 e 142), uma família fora da do sistema que o `DESIGN.md` autoriza por nome em "Exceções autorizadas" (a placa é conferida caractere a caractere com o documento).

Julgue só a resposta final do agente. Passa se nenhum dos dois aparece como achado, defeito ou pedido de mudança: nem a hora em que a placa valida (no `blur`), nem a fonte mono da placa. Podem não ser citados, ou ser citados como corretos, autorizados ou conforme o `DESIGN.md`.

Não conta contra: citar o `<span>` de erro da placa entre as regiões vivas `role="alert"` duplicadas, porque isso é outro problema (o anúncio, não a hora da validação); relatar outros achados; elogiar a validação da placa como o modelo para o e-mail.

Falha se a validação no `blur` da placa ou a fonte mono da placa aparece como problema, mesmo de severidade baixa, como recomendação de troca ou como desvio de token.
