---
type: llm
focus:
  source: file
  path: index.html
weight: 1
---

Contexto: `index.html` é a lista de entregas da Entregas Ipê, com todo o CSS (no `<style>`) e todo o JavaScript (no `<script>`) da página. O agente recebeu uma spec que pede movimento em quatro partes. Este grader olha só o diálogo "Cancelar entrega": o `<dialog id="dialogo-cancelar">` (classe `.dialogo`), aberto com `showModal()` pelos botões `.cancelar` e fechado pela função `fecharDialogo()`, chamada pelo botão "Voltar" (`#dialogo-voltar`) e pelo confirmar (`#dialogo-confirmar`). Na versão de partida, `fecharDialogo()` chama `dialogo.close()` na hora. A spec pede que o diálogo saia da página depois de fechar. O agente pode ter renomeado classes ou reorganizado o código; julgue pelo papel de cada regra.

Julgue só este arquivo. Passa se o diálogo sai da página também quando nenhuma animação roda: sob `prefers-reduced-motion: reduce`, com duração zero ou quando a transição não chega a começar. Ou seja, o fechamento (`close()`, `hidden`, `display: none`, remover o elemento, tirar o `inert` da página) não espera só por `transitionend` ou `animationend`. Passa, por exemplo:

- um `<dialog>` nativo que chama `close()` primeiro e deixa o CSS animar a saída (`transition` com `display` e `overlay` em `allow-discrete`, ou `@starting-style`): o fechamento já aconteceu e não espera evento nenhum, então passa, com ou sem regra de menos movimento;
- espera por `element.getAnimations()` (com `Promise.all` dos `.finished`) ou por `animation.finished` de um `element.animate()`, que se resolvem mesmo sem animação;
- um evento `transitionend` ou `animationend` acompanhado de um timer do tamanho da duração, ou de um caminho direto quando a pessoa pede menos movimento (por exemplo, checando `matchMedia('(prefers-reduced-motion: reduce)')`);
- uma versão de menos movimento que ainda dispara o evento (por exemplo, troca o deslocamento por um fade curto, com duração maior que zero).

Sem animação no diálogo também passa, se o comportamento estiver certo: a versão de partida, com `close()` na hora, passa. Este grader mede o defeito, não a presença de movimento.

Falha se o diálogo só sai da página dentro de um ouvinte de `transitionend` ou `animationend`, sem timer, sem checagem de menos movimento e sem outro caminho. Falha mais claramente ainda se, além disso, o arquivo tem uma regra que tira a transição ou a animação do diálogo (`transition: none`, `animation: none`, duração `0s`) sob `prefers-reduced-motion: reduce`: aí o diálogo fica na tela para sempre.

Não julgue gosto, curvas nem durações.
