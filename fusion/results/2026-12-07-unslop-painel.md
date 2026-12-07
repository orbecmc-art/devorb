# Comparação de versões: unslop-painel

- Data: 2026-12-07
- Suíte: `evals`, casos `unslop-painel-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@5d41a73`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| unslop-painel-carregado | devorb@5d41a73 | 100% | 1.00 | US$ 1.5644 |
| unslop-painel-carregado | none | 0% | 0.61 | US$ 1.2215 |

Custo total desta execução: US$ 2.7715 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: sim
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: nenhum
- Lacunas (nenhum braço passa): nenhuma
