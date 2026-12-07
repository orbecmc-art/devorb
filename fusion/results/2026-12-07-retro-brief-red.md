# Comparação de versões: retro-brief

- Data: 2026-12-07
- Suíte: `evals`, casos `retro-brief-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@4e676b6`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| retro-brief-sem-fato | devorb@4e676b6 | 100% | 1.00 | US$ 0.5093 |
| retro-brief-sem-fato | none | 100% | 1.00 | US$ 0.3201 |

Custo total desta execução: US$ 0.8201 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: sim
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: nenhum
- Lacunas (nenhum braço passa): nenhuma
