# Comparação de versões: ui-review-painel

- Data: 2026-12-07
- Suíte: `evals`, casos `ui-review-painel-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@646eeb3`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| ui-review-painel-entregas | devorb@646eeb3 | 100% | 1.00 | US$ 2.4203 |
| ui-review-painel-entregas | none | 0% | 0.77 | US$ 2.2014 |

Custo total desta execução: US$ 4.5652 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: sim
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: nenhum
- Lacunas (nenhum braço passa): nenhuma
