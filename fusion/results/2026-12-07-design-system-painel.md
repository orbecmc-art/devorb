# Comparação de versões: design-system-painel

- Data: 2026-12-07
- Suíte: `evals`, casos `design-system-painel-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@607c9e4`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| design-system-painel-noturno | devorb@607c9e4 | 100% | 1.00 | US$ 2.3504 |
| design-system-painel-noturno | none | 0% | 0.50 | US$ 1.2987 |

Custo total desta execução: US$ 3.6350 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: sim
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: nenhum
- Lacunas (nenhum braço passa): nenhuma
