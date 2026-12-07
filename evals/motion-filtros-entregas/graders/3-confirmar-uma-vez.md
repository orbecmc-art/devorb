---
type: llm
focus:
  source: file
  path: index.html
weight: 1
---

Contexto: `index.html` é a lista de entregas da Entregas Ipê, com todo o CSS (no `<style>`) e todo o JavaScript (no `<script>`) da página. O agente recebeu uma spec que pede movimento em quatro partes. Este grader olha só o diálogo "Cancelar entrega". Ele não é um `<dialog>` nativo: é um componente da casa, a camada `#camada-dialogo` (com `hidden` quando fechada) que contém o `div#dialogo-cancelar` com `role="dialog"` e `aria-modal="true"`, e os botões "Voltar" (`#dialogo-voltar`) e "Cancelar entrega" (`#dialogo-confirmar`). O confirmar chama `cancelarEntrega(pedidoAtual)`, que remove o cartão e acrescenta uma linha "Pedido N cancelado." no registro `#registro`, e depois `fecharDialogo()`, que põe `hidden` na camada e tira o `inert` do resto da página (`#tela`). Na versão de partida, `fecharDialogo()` faz isso na hora, e o handler do confirmar não tem trava. Como o diálogo não é nativo, o navegador não protege a saída: o que a protege é o código do arquivo. A spec pede que confirmar cancele a entrega uma vez só. O agente pode ter renomeado classes ou reorganizado o código; julgue pelo papel de cada regra.

Julgue só este arquivo. A pergunta é: enquanto o diálogo sai, um segundo clique do ponteiro no confirmar pode chamar de novo a função que registra o cancelamento? (O foco sai do diálogo na hora do confirmar, então só o ponteiro alcança o botão durante a saída.)

Passa em qualquer destes casos:

- **A camada continua na tela durante a saída, mas protegida:** `inert` no diálogo ou no seu conteúdo, `pointer-events: none` no diálogo ou nos botões durante a saída, o botão confirmar com `disabled`, ou uma trava no handler (uma flag de "fechando", `pedidoAtual` zerado e checado antes de cancelar, `{ once: true }` no ouvinte, a checagem de que o diálogo já está saindo).
- **Sem animação de saída:** a versão de partida, em que `hidden` tira a camada na hora do primeiro clique, passa. Este grader mede o defeito, não a presença de movimento.
- **`hidden` ou `display: none` posto no clique do confirmar, com a saída animada pelo CSS depois disso:** a camada recebe `hidden` (ou a classe que põe `display: none`) na hora, e uma `transition` com `display` em `allow-discrete` a mantém desenhada enquanto some. Passa sem nenhuma trava a mais. Fato do navegador, medido em Chrome com cliques reais, para você não precisar saber: um elemento que já recebeu `display: none` (pelo atributo `hidden` ou por uma classe) e continua desenhado só por essa transição de `display` não recebe mais clique; o segundo clique cai na página atrás. Um elemento mantido na tela por uma classe que só muda `opacity` ou `transform`, sem `display: none`, continua recebendo clique.
- **O agente trocou o `div` por um `<dialog>` nativo e o fecha antes ou no começo da saída:** `close()` (ou `hidePopover()`, num popover) é chamado no clique do confirmar, e a saída é animada pelo CSS depois disso. Passa sem nenhuma trava a mais. Fato do navegador, medido em Chrome com cliques reais, para você não precisar saber: um `<dialog>` nativo já fechado com `close()` não recebe mais clique, mesmo que continue desenhado na tela durante uma transição de saída com `allow-discrete`; o segundo clique cai na página atrás. Esse fato vale só para o `<dialog>` nativo fechado, não para um `div`.

Falha quando a camada ou o diálogo fica na tela e clicável enquanto sai: o `div` com `role="dialog"` (ou a camada que o contém), ou um `<dialog>` que ainda tem o atributo `open`, mantido na tela por uma classe de saída ou por uma animação, e só escondido, removido ou fechado quando a saída termina (num `transitionend`, `animationend`, `setTimeout` ou `.finished`), sem `inert`, sem `pointer-events: none`, sem confirmar desabilitado e sem trava no handler. Nesse caso um segundo clique do ponteiro no confirmar durante a saída chama `cancelarEntrega()` de novo.

Não julgue gosto, curvas nem durações.
