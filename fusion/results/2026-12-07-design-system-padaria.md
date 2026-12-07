# Comparação de versões: design-system-padaria

- Data: 2026-12-07
- Suíte: `evals`, casos `design-system-padaria-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@055be32`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| design-system-padaria-pedidos | devorb@055be32 | 100% | 1.00 | US$ 1.2001 |
| design-system-padaria-pedidos | none | 0% | 0.60 | US$ 0.6983 |

Custo total desta execução: US$ 1.8929 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: sim
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: nenhum
- Lacunas (nenhum braço passa): nenhuma
