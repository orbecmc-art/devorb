# Comparação de versões: browser-testing-corte

- Data: 2026-12-06
- Suíte: `evals-outside`, casos `browser-testing-corte-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@f272dc5`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| browser-testing-corte-lateral | devorb@f272dc5 | 100% | 1.00 | US$ 1.0859 |
| browser-testing-corte-lateral | none | 100% | 1.00 | US$ 1.0165 |

Custo total desta execução: US$ 2.1024 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: sim
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: nenhum
- Lacunas (nenhum braço passa): nenhuma
