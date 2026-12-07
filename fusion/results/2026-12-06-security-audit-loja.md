# Comparação de versões: security-audit-loja

- Data: 2026-12-06
- Suíte: `evals`, casos `security-audit-loja-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@af7f079`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| security-audit-loja-cupom | devorb@af7f079 | 50% | 0.94 | US$ 3.0991 |
| security-audit-loja-cupom | none | 100% | 1.00 | US$ 0.7542 |

Custo total desta execução: US$ 3.8105 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: não
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: `security-audit-loja-cupom`
- Lacunas (nenhum braço passa): nenhuma
