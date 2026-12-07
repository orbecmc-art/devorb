# Comparação de versões: unslop-painel

- Data: 2026-12-07
- Suíte: `evals`, casos `unslop-painel-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@6bd4d4f`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| unslop-painel-carregado | devorb@6bd4d4f | 50% | 0.89 | US$ 1.5654 |
| unslop-painel-carregado | none | 0% | 0.71 | US$ 0.9138 |

Custo total desta execução: US$ 2.4676 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: não
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: `unslop-painel-carregado`
- Lacunas (nenhum braço passa): nenhuma
