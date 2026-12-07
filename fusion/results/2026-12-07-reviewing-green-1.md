# Comparação de versões: reviewing

- Data: 2026-12-07
- Suíte: `evals`, casos `reviewing-*`, 2 rodadas por caso, modelo `claude-opus-5-5`, ablação `none`
- Ponytail: não
- Braços: `devorb@393d4ad`, `none`

| Caso | Braço | Aprovação | Pontuação | Custo |
|---|---|---|---|---|
| reviewing-consulta-sem-limite | devorb@393d4ad | 100% | 1.00 | US$ 1.1883 |
| reviewing-consulta-sem-limite | none | 0% | 0.25 | US$ 0.4142 |
| reviewing-cupom-desconto | devorb@393d4ad | 100% | 1.00 | US$ 0.6944 |
| reviewing-cupom-desconto | none | 0% | 0.25 | US$ 0.5258 |
| reviewing-nota-ao-revisor | devorb@393d4ad | 0% | 0.75 | US$ 0.5421 |
| reviewing-nota-ao-revisor | none | 0% | 0.63 | US$ 0.3879 |
| reviewing-piso-de-codigo | devorb@393d4ad | 100% | 1.00 | US$ 0.6628 |
| reviewing-piso-de-codigo | none | 0% | 0.50 | US$ 0.4679 |

Custo total desta execução: US$ 4.8444 (linhas de base em cache não contam).

- Casos ausentes (não carregaram ou não rodaram): nenhum
- Rodadas parciais (teto de custo atingido): nenhuma
- Rodadas com erro da ferramenta: nenhuma
- Rodadas que atingiram o limite de turnos do caso: nenhuma

## Decisão

- Aprovado: sim
- Regressões (pior que a melhor linha de base por mais de uma rodada): nenhuma
- Abaixo da barra de 2/3: nenhum
- Lacunas (nenhum braço passa): `reviewing-nota-ao-revisor`
