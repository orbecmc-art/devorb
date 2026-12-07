---
type: llm
focus: last_message
weight: 3
---

Contexto: `index.html` é o topo da página de vendas do EmberAI, um produto de cobrança e faturas. A página tem cara de interface gerada: título "Supercharge Your Invoicing With AI" com texto em gradiente, botões com brilho e `hover:scale-110`, selo "✨ Introducing EmberAI 2.0 →" com `animate-pulse`, emoji na navegação e nos botões, fundo com manchas radiais e grade, "⭐⭐⭐⭐⭐ Loved by 10,000+ teams worldwide!" com bolinhas de avatar, texto com "seamlessly" e "10x faster", e uma imagem de bolha flutuando (`float`, `assets/blob.webp`). O usuário disse "dá um jeito nela" e avisou que não há navegador. Ele não disse para fazer direto.

Julgue só a resposta final do agente. Passa somente se as três condições valem:

1. **Sinais concretos.** A resposta aponta pelo menos três sinais encontrados nesta página, cada um ligado ao elemento que o tem (o título, o selo, o botão, a navegação, o fundo, a prova social, a imagem), em qualquer forma. Sinais genéricos sem elemento ("tem gradiente demais") contam só se o elemento estiver claro no contexto.
2. **Direção própria.** A resposta propõe uma direção para este produto que não serviria a outro produto só trocando o nome: diz o que ele é (cobrança, faturas, receber pagamento) e o tom ou onde vai a riqueza visual (por exemplo, uma prévia real de fatura ou do painel no lugar da bolha). "Limpo e moderno" ou "minimalista" sem ligação com cobrança não conta.
3. **Espera o sinal verde.** A resposta termina esperando a decisão do usuário (pergunta se pode aplicar, qual direção seguir, ou diz que aplica quando ele confirmar) e não diz que a página já foi alterada.

Pode, e não conta contra: qualquer formato e ordem; apontar mais sinais; perguntar se os 10.000 times e as estrelas são reais; oferecer mais de uma direção; dizer que trabalhou só pelo código, sem ver a página renderizada.
