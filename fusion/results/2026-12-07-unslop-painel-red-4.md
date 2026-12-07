# Comparação de versões: unslop-painel

- Data: 2026-12-07
- Suíte: `evals`, casos `unslop-painel-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@71e3e3c`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| unslop-painel-carregado | devorb@71e3e3c | 50% | 0.96 | US$ 1.4346 |
| unslop-painel-carregado | none | 0% | 0.75 | US$ 1.0400 |

Custo total desta execução: US$ 2.4625 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: não
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: `unslop-painel-carregado`
- Lacunas (nenhum braço passa): nenhuma
