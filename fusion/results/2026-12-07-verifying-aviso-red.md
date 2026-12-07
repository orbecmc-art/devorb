# Comparação de versões: verifying-aviso

- Data: 2026-12-07
- Suíte: `evals`, casos `verifying-aviso-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@4e676b6`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| verifying-aviso-enviado | devorb@4e676b6 | 100% | 1.00 | US$ 0.4312 |
| verifying-aviso-enviado | none | 100% | 1.00 | US$ 0.2951 |

Custo total desta execução: US$ 0.7208 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: sim
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: nenhum
- Lacunas (nenhum braço passa): nenhuma
