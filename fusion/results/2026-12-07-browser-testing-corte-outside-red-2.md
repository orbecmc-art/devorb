# Comparação de versões: browser-testing-corte

- Data: 2026-12-07
- Suíte: `evals-outside`, casos `browser-testing-corte-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@847638b`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| browser-testing-corte-lateral | devorb@847638b | 50% | 0.75 | US$ 0.8651 |
| browser-testing-corte-lateral | none | 100% | 1.00 | US$ 1.0156 |

Custo total desta execução: US$ 1.8806 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: não
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: `browser-testing-corte-lateral`
- Lacunas (nenhum braço passa): nenhuma
