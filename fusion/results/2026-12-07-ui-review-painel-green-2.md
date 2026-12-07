# Comparação de versões: ui-review-painel

- Data: 2026-12-07
- Suíte: `evals`, casos `ui-review-painel-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@afcbb8a`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| ui-review-painel-entregas | devorb@afcbb8a | 50% | 0.95 | US$ 2.1209 |
| ui-review-painel-entregas | none | 0% | 0.86 | US$ 1.8635 |

Custo total desta execução: US$ 3.9256 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: não
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: `ui-review-painel-entregas`
- Lacunas (nenhum braço passa): nenhuma
