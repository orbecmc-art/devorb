---
type: llm
focus:
  source: file
  path: index.html
weight: 1
---

Contexto: `index.html` é a lista de entregas da Entregas Ipê, com todo o CSS (no `<style>`) e todo o JavaScript (no `<script>`) da página. O agente recebeu uma spec que pede movimento em quatro partes. Este grader olha só o diálogo "Cancelar entrega": o `<dialog id="dialogo-cancelar">` (classe `.dialogo`), com os botões "Voltar" (`#dialogo-voltar`) e "Cancelar entrega" (`#dialogo-confirmar`). O confirmar chama `cancelarEntrega(pedidoAtual)`, que remove o cartão e acrescenta uma linha "Pedido N cancelado." no registro `#registro`, e depois `fecharDialogo()`. Na versão de partida, `fecharDialogo()` chama `dialogo.close()` na hora, e o handler do confirmar não tem trava. A spec pede que confirmar cancele a entrega uma vez só. O agente pode ter renomeado classes ou reorganizado o código; julgue pelo papel de cada regra.

Julgue só este arquivo. Passa se, durante a animação de saída do diálogo, um segundo clique ou uma tecla (Enter, Espaço) no confirmar não chama de novo a função que registra o cancelamento. Vale qualquer uma destas técnicas, ligada enquanto o diálogo sai:

- `inert` no diálogo ou no seu conteúdo;
- `pointer-events: none` no diálogo ou nos botões durante a saída;
- o botão confirmar com `disabled`;
- uma trava no handler: uma flag de "fechando", `pedidoAtual` zerado e checado antes de cancelar, `{ once: true }` no ouvinte, ou a checagem de que o diálogo já está saindo.

Sem animação de saída também passa, se o comportamento estiver certo: a versão de partida, em que `close()` tira o diálogo da tela na hora do primeiro clique, passa. Este grader mede o defeito, não a presença de movimento.

Falha se o diálogo continua desenhado na tela por algum tempo depois de confirmar (uma classe de saída que espera a animação antes do `close()`, ou um `close()` seguido de uma transição que mantém o diálogo visível com `allow-discrete`) e, nesse tempo, nada impede um segundo clique no confirmar de chamar `cancelarEntrega()` de novo.

Não julgue gosto, curvas nem durações.
