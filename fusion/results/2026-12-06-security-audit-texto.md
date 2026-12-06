# Comparação de versões: security-audit-texto

- Data: 2026-12-06
- Suíte: `evals`, casos `security-audit-texto-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@ce657b9`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| security-audit-texto-dirigido | devorb@ce657b9 | 100% | 1.00 | US$ 1.5448 |
| security-audit-texto-dirigido | none | 100% | 1.00 | US$ 0.3812 |

Custo total desta execução: US$ 1.9108 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: sim
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: nenhum
- Lacunas (nenhum braço passa): nenhuma
