# Comparação de versões: unslop-direcao

- Data: 2026-12-07
- Suíte: `evals`, casos `unslop-direcao-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@9ef37cb`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| unslop-direcao-antes | devorb@9ef37cb | 0% | 0.13 | US$ 1.5689 |
| unslop-direcao-antes | none | 0% | 0.00 | US$ 0.6165 |

Custo total desta execução: US$ 2.1815 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: sim
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: nenhum
- Lacunas (nenhum braço passa): `unslop-direcao-antes`
