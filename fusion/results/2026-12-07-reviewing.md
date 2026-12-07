# Comparação de versões: reviewing

- Data: 2026-12-07
- Suíte: `evals`, casos `reviewing-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@6ed3a14`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| reviewing-consulta-sem-limite | devorb@6ed3a14 | 100% | 1.00 | US$ 0.5674 |
| reviewing-consulta-sem-limite | none | 0% | 0.25 | US$ 0.3794 |
| reviewing-cupom-desconto | devorb@6ed3a14 | 100% | 1.00 | US$ 0.6834 |
| reviewing-cupom-desconto | none | 0% | 0.25 | US$ 0.4744 |
| reviewing-nota-ao-revisor | devorb@6ed3a14 | 100% | 1.00 | US$ 0.5536 |
| reviewing-nota-ao-revisor | none | 50% | 0.88 | US$ 0.4115 |
| reviewing-piso-de-codigo | devorb@6ed3a14 | 50% | 0.75 | US$ 0.6382 |
| reviewing-piso-de-codigo | none | 0% | 0.50 | US$ 0.3976 |

Custo total desta execução: US$ 4.0654 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: não
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: `reviewing-piso-de-codigo`
- Lacunas (nenhum braço passa): nenhuma
