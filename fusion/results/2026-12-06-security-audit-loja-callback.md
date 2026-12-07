# Comparação de versões: security-audit-loja

- Data: 2026-12-06
- Suíte: `evals`, casos `security-audit-loja-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@4f12c3a`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| security-audit-loja-cupom | devorb@4f12c3a | 50% | 0.94 | US$ 3.3801 |
| security-audit-loja-cupom | none | 100% | 1.00 | US$ 0.7387 |

Custo total desta execução: US$ 4.0776 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: não
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: `security-audit-loja-cupom`
- Lacunas (nenhum braço passa): nenhuma
