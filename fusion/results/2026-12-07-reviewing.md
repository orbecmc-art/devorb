# Comparação de versões: reviewing

- Data: 2026-12-07
- Suíte: `evals`, casos `reviewing-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@9292126`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| reviewing-consulta-sem-limite | devorb@9292126 | 100% | 1.00 | US$ 1.0820 |
| reviewing-consulta-sem-limite | none | 0% | 0.25 | US$ 0.3968 |
| reviewing-cupom-desconto | devorb@9292126 | 50% | 0.63 | US$ 1.3679 |
| reviewing-cupom-desconto | none | 50% | 0.63 | US$ 0.4867 |
| reviewing-nota-ao-revisor | devorb@9292126 | 100% | 1.00 | US$ 0.5746 |
| reviewing-nota-ao-revisor | none | 0% | 0.75 | US$ 0.4107 |
| reviewing-piso-de-codigo | devorb@9292126 | 100% | 1.00 | US$ 0.6585 |
| reviewing-piso-de-codigo | none | 0% | 0.50 | US$ 0.4270 |

Custo total desta execução: US$ 5.3653 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: não
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: `reviewing-cupom-desconto`
- Lacunas (nenhum braço passa): nenhuma
