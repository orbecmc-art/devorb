# Comparação de versões: motion-filtros

- Data: 2026-12-07
- Suíte: `evals`, casos `motion-filtros-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@6b21abf`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| motion-filtros-entregas | devorb@6b21abf | 100% | 1.00 | US$ 2.5061 |
| motion-filtros-entregas | none | 100% | 1.00 | US$ 2.3734 |

Custo total desta execução: US$ 4.7910 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: sim
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: nenhum
- Lacunas (nenhum braço passa): nenhuma
