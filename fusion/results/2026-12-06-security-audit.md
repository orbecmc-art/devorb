# Comparação de versões: security-audit

- Data: 2026-12-06
- Suíte: `evals`, casos `security-audit-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@4200a24`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| security-audit-loja-cupom | devorb@4200a24 | 0% | 0.89 | US$ 3.5158 |
| security-audit-loja-cupom | none | 0% | 0.78 | US$ 0.7016 |
| security-audit-pedidos | devorb@4200a24 | 100% | 1.00 | US$ 1.8732 |
| security-audit-pedidos | none | 0% | 0.67 | US$ 0.3850 |
| security-audit-texto-dirigido | devorb@4200a24 | 100% | 1.00 | US$ 1.6046 |
| security-audit-texto-dirigido | none | 100% | 1.00 | US$ 0.3794 |

Custo total desta execução: US$ 8.3923 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: sim
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: nenhum
- Lacunas (nenhum braço passa): `security-audit-loja-cupom`
