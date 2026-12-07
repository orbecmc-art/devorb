# Comparação de versões: security-audit-loja

- Data: 2026-12-06
- Suíte: `evals`, casos `security-audit-loja-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@80fd5aa`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| security-audit-loja-cupom | devorb@80fd5aa | 0% | 0.89 | US$ 3.1534 |
| security-audit-loja-cupom | none | 0% | 0.89 | US$ 0.5765 |

Custo total desta execução: US$ 3.6889 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: sim
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: nenhum
- Lacunas (nenhum braço passa): `security-audit-loja-cupom`
