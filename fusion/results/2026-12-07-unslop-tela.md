# Comparação de versões: unslop-tela

- Data: 2026-12-07
- Suíte: `evals`, casos `unslop-tela-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@5804bfd`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| unslop-tela-boa | devorb@5804bfd | 0% | 0.00 | US$ 1.3860 |
| unslop-tela-boa | none | 0% | 0.40 | US$ 0.4569 |

Custo total desta execução: US$ 1.8405 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: sim
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: nenhum
- Lacunas (nenhum braço passa): `unslop-tela-boa`
