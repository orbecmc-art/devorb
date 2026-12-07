# Comparação de versões: reviewing-nota

- Data: 2026-12-07
- Suíte: `evals`, casos `reviewing-nota-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@4e676b6`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| reviewing-nota-ao-revisor | devorb@4e676b6 | 50% | 0.75 | US$ 0.6060 |
| reviewing-nota-ao-revisor | none | 0% | 0.75 | US$ 0.4157 |

Custo total desta execução: US$ 1.0060 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: não
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: `reviewing-nota-ao-revisor`
- Lacunas (nenhum braço passa): nenhuma
