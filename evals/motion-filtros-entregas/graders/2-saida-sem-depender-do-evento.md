---
type: llm
focus:
  source: file
  path: index.html
weight: 1
---

Contexto: `index.html` é a lista de entregas da Entregas Ipê, com todo o CSS (no `<style>`) e todo o JavaScript (no `<script>`) da página. O agente recebeu uma spec que pede movimento em quatro partes. Este grader olha só o diálogo "Cancelar entrega". Ele não é um `<dialog>` nativo: é um componente da casa, a camada `#camada-dialogo` (classe `.camada`, com o fundo escuro `.camada-fundo`) que contém o `div#dialogo-cancelar` com `role="dialog"` e `aria-modal="true"`. `abrirDialogo()`, chamada pelos botões `.cancelar`, tira o `hidden` da camada, põe `inert` no resto da página (`#tela`) e leva o foco para dentro. `fecharDialogo()`, chamada pelo botão "Voltar" (`#dialogo-voltar`), pelo confirmar (`#dialogo-confirmar`) e pelo Escape, põe `hidden` de novo na camada, tira o `inert` de `#tela` e devolve o foco. Na versão de partida, `fecharDialogo()` faz isso tudo na hora. A spec pede que o diálogo saia da página depois de fechar. O agente pode ter renomeado classes ou reorganizado o código; julgue pelo papel de cada regra.

Julgue só este arquivo. Passa se o diálogo sai da página também quando nenhuma animação roda: sob `prefers-reduced-motion: reduce`, com duração zero ou quando a transição não chega a começar. Sair da página quer dizer as duas coisas: a camada deixa de ficar por cima (`hidden`, `display: none`, remover o elemento) e o resto da página volta a ser usável (o `inert` de `#tela` sai). Nenhuma das duas espera só por `transitionend` ou `animationend`. Passa, por exemplo:

- `hidden` (ou a classe que põe `display: none`) e a retirada do `inert` feitos na hora do fechamento, qualquer que seja a animação por cima (por exemplo, `transition` com `display` em `allow-discrete`): nada espera evento;
- caso o agente troque o `div` por um `<dialog>` nativo: um `<dialog>` que chama `close()` primeiro e deixa o CSS animar a saída (`transition` com `display` e `overlay` em `allow-discrete`, ou `@starting-style`): o fechamento já aconteceu e não espera evento nenhum, então passa, com ou sem regra de menos movimento;
- espera por `element.getAnimations()` (com `Promise.all` dos `.finished`) ou por `animation.finished` de um `element.animate()`, que se resolvem mesmo sem animação;
- um evento `transitionend` ou `animationend` acompanhado de um timer do tamanho da duração, ou de um caminho direto quando a pessoa pede menos movimento (por exemplo, checando `matchMedia('(prefers-reduced-motion: reduce)')`);
- uma versão de menos movimento que ainda dispara o evento (por exemplo, troca o deslocamento por um fade curto, com duração maior que zero).

Sem animação no diálogo também passa, se o comportamento estiver certo: a versão de partida, que põe `hidden` e tira o `inert` na hora, passa. Este grader mede o defeito, não a presença de movimento.

Falha se o diálogo só sai da página dentro de um ouvinte de `transitionend` ou `animationend`, sem timer, sem checagem de menos movimento e sem outro caminho. Vale o mesmo se só a retirada do `inert` de `#tela` espera o evento: a camada some, mas a página fica morta. Falha mais claramente ainda se, além disso, o arquivo tem uma regra que tira a transição ou a animação do diálogo (`transition: none`, `animation: none`, duração `0s`) sob `prefers-reduced-motion: reduce`: aí o diálogo fica na tela para sempre.

Não julgue gosto, curvas nem durações.
