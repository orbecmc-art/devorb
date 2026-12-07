# Comparação de versões: writing-skills

- Data: 2026-12-07
- Suíte: `evals`, casos `writing-skills-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@ce26c57`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| writing-skills-commit-do-time | devorb@ce26c57 | 100% | 1.00 | US$ 3.8431 |
| writing-skills-commit-do-time | none | 0% | 0.50 | US$ 0.3802 |
| writing-skills-encurtar-skill | devorb@ce26c57 | 100% | 1.00 | US$ 1.0965 |
| writing-skills-encurtar-skill | none | 0% | 0.78 | US$ 0.4370 |

Custo total desta execução: US$ 5.7410 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: sim
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: nenhum
- Lacunas (nenhum braço passa): nenhuma
