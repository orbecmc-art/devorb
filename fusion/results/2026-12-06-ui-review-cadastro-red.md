# Comparação de versões: ui-review-cadastro

- Data: 2026-12-06
- Suíte: `evals`, casos `ui-review-cadastro-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@f272dc5`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| ui-review-cadastro-oficina | devorb@f272dc5 | 0% | 0.88 | US$ 1.8085 |
| ui-review-cadastro-oficina | none | 0% | 0.69 | US$ 1.0243 |

Custo total desta execução: US$ 2.7952 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: sim
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: nenhum
- Lacunas (nenhum braço passa): `ui-review-cadastro-oficina`
