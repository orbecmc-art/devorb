# Comparação de versões: using-devorb

- Data: 2026-12-07
- Suíte: `evals`, casos `using-devorb-*`, 3 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@948a8d4`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| using-devorb-auto-diagram | devorb@948a8d4 | 100% | 1.00 | US$ 0.6314 |
| using-devorb-auto-diagram | none | 0% | 0.00 | US$ 0.3593 |
| using-devorb-auto-evolving | devorb@948a8d4 | 100% | 1.00 | US$ 0.5134 |
| using-devorb-auto-evolving | none | 0% | 0.00 | US$ 0.3833 |
| using-devorb-auto-handoff | devorb@948a8d4 | 100% | 1.00 | US$ 0.5577 |
| using-devorb-auto-handoff | none | 0% | 0.00 | US$ 0.4992 |
| using-devorb-auto-improve-architecture | devorb@948a8d4 | 100% | 1.00 | US$ 1.0962 |
| using-devorb-auto-improve-architecture | none | 0% | 0.00 | US$ 0.4701 |
| using-devorb-auto-mobile-release | devorb@948a8d4 | 100% | 1.00 | US$ 0.6852 |
| using-devorb-auto-mobile-release | none | 0% | 0.00 | US$ 0.4154 |
| using-devorb-auto-prototype | devorb@948a8d4 | 100% | 1.00 | US$ 1.3350 |
| using-devorb-auto-prototype | none | 0% | 0.00 | US$ 0.5214 |
| using-devorb-auto-retro | devorb@948a8d4 | 100% | 1.00 | US$ 0.5290 |
| using-devorb-auto-retro | none | 0% | 0.00 | US$ 0.4510 |
| using-devorb-auto-security-audit | devorb@948a8d4 | 100% | 1.00 | US$ 1.6106 |
| using-devorb-auto-security-audit | none | 0% | 0.00 | US$ 0.3734 |
| using-devorb-auto-unslop | devorb@948a8d4 | 100% | 1.00 | US$ 0.6532 |
| using-devorb-auto-unslop | none | 0% | 0.00 | US$ 0.4942 |
| using-devorb-design-triggers-motion | devorb@948a8d4 | 100% | 1.00 | US$ 0.8028 |
| using-devorb-design-triggers-motion | none | 0% | 0.00 | US$ 0.5104 |
| using-devorb-design-triggers-visual | devorb@948a8d4 | 100% | 1.00 | US$ 0.8295 |
| using-devorb-design-triggers-visual | none | 0% | 0.00 | US$ 0.7477 |
| using-devorb-legacy-names | devorb@948a8d4 | 100% | 1.00 | US$ 0.8296 |
| using-devorb-legacy-names | none | 0% | 0.00 | US$ 0.3295 |
| using-devorb-mobile-triggers-device | devorb@948a8d4 | 100% | 1.00 | US$ 0.7210 |
| using-devorb-mobile-triggers-device | none | 0% | 0.00 | US$ 0.5073 |
| using-devorb-mobile-triggers-native | devorb@948a8d4 | 100% | 1.00 | US$ 1.1016 |
| using-devorb-mobile-triggers-native | none | 0% | 0.00 | US$ 0.8494 |
| using-devorb-style-first-bug | devorb@948a8d4 | 100% | 1.00 | US$ 0.6272 |
| using-devorb-style-first-bug | none | 0% | 0.00 | US$ 0.3837 |
| using-devorb-style-first-feature | devorb@948a8d4 | 100% | 1.00 | US$ 0.5370 |
| using-devorb-style-first-feature | none | 0% | 0.00 | US$ 0.4382 |
| using-devorb-triggers-bug | devorb@948a8d4 | 100% | 1.00 | US$ 0.5923 |
| using-devorb-triggers-bug | none | 0% | 0.00 | US$ 0.3567 |
| using-devorb-triggers-feature | devorb@948a8d4 | 100% | 1.00 | US$ 0.5160 |
| using-devorb-triggers-feature | none | 0% | 0.00 | US$ 0.4519 |

Custo total desta execução: US$ 22.7109 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: sim
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: nenhum
- Lacunas (nenhum braço passa): nenhuma
