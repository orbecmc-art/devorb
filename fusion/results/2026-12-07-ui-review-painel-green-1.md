# Comparação de versões: ui-review-painel

- Data: 2026-12-07
- Suíte: `evals`, casos `ui-review-painel-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@055be32`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| ui-review-painel-entregas | devorb@055be32 | 0% | 0.91 | US$ 2.3571 |
| ui-review-painel-entregas | none | 0% | 0.86 | US$ 2.1563 |

Custo total desta execução: US$ 4.4487 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: sim
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: nenhum
- Lacunas (nenhum braço passa): `ui-review-painel-entregas`
