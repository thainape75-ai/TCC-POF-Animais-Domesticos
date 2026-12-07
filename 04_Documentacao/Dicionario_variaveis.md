
# Dicionário de variáveis e indicadores

## 1. Apresentação

Este documento apresenta a descrição das principais
variáveis, classificações, códigos de despesas e
indicadores utilizados na pesquisa sobre os custos
de manutenção de animais domésticos no estado do Paraná.

As informações foram obtidas a partir dos microdados
e da documentação da Pesquisa de Orçamentos Familiares
(POF) 2017–2018, disponibilizados pelo Instituto
Brasileiro de Geografia e Estatística (IBGE).

Também são apresentadas as variáveis construídas
durante o tratamento dos dados no software R.

## 2. Variáveis de identificação

| Variável | Descrição |
| --- | --- |
| UF | Unidade da Federação |
| ESTRATO_POF | Estrato amostral da pesquisa |
| TIPO_SITUACAO_REG | Situação do domicílio |
| COD_UPA | Código da Unidade Primária de Amostragem |
| NUM_DOM | Número de identificação do domicílio |
| NUM_UC | Número da Unidade de Consumo |

O código 41 da variável UF corresponde ao estado
do Paraná.

As variáveis de identificação foram utilizadas
para construir um identificador das Unidades de
Consumo, permitindo o agrupamento dos registros
e evitando a duplicação das informações de renda.

## 3. Variáveis econômicas

| Variável | Descrição | Unidade |
| --- | --- | --- |
| RENDA_TOTAL | Rendimento bruto total mensal da Unidade de Consumo | R$ |
| V9001 | Código de identificação do produto ou serviço | Código IBGE |
| V8000_DEFLA | Valor deflacionado da despesa ou aquisição | R$ |
| FATOR_ANUALIZACAO | Fator de anualização da despesa | Fator numérico |
| PESO_FINAL | Peso amostral disponibilizado pela POF | Fator numérico |

A variável RENDA_TOTAL corresponde à renda total
mensal da Unidade de Consumo, e não à renda per capita.

A variável PESO_FINAL está disponível nos microdados
da POF, mas não foi incorporada às análises realizadas
nesta pesquisa.

## 4. Variáveis construídas durante a pesquisa

| Variável ou indicador | Descrição |
| --- | --- |
| Identificador da UC | Identificação individual da Unidade de Consumo |
| Despesa mensal equivalente | Valor deflacionado multiplicado pelo fator de anualização e dividido por 12 |
| Despesa total mensal equivalente | Soma das despesas mensais equivalentes da Unidade de Consumo |
| Categoria de renda | Classificação da Unidade de Consumo em uma das seis categorias estabelecidas |
| Comprometimento da renda | Percentual da renda total mensal destinado às despesas identificadas |
| log_renda | Logaritmo natural da renda total mensal |
| log_pet | Logaritmo natural da despesa total mensal equivalente no modelo geral |
| log_gastos | Logaritmo natural da despesa mensal equivalente nos modelos individuais |
| media_gasto_pet_mensal | Valor médio mensal da despesa por código |

As variáveis em logaritmo foram utilizadas para
a estimação dos modelos econométricos log-log.

## 5. Categorias de renda

As categorias foram construídas considerando o
salário mínimo vigente em 2018, correspondente
a R$ 954,00.

| Categoria | Faixa em salários mínimos | Faixa monetária de 2018 |
| --- | --- | --- |
| 1 | Até 3 SM | Até R$ 2.862,00 |
| 2 | Mais de 3 até 5 SM | R$ 2.862,01 a R$ 4.770,00 |
| 3 | Mais de 5 até 7 SM | R$ 4.770,01 a R$ 6.678,00 |
| 4 | Mais de 7 até 10 SM | R$ 6.678,01 a R$ 9.540,00 |
| 5 | Mais de 10 até 15 SM | R$ 9.540,01 a R$ 14.310,00 |
| 6 | Mais de 15 SM | Acima de R$ 14.310,00 |

A classificação considera a renda total mensal
das Unidades de Consumo.

## 6. Códigos de despesas com animais domésticos

A variável V9001 identifica os produtos e serviços
registrados nos microdados da POF 2017–2018.

Os códigos abaixo correspondem aos itens que
apresentaram registros no recorte analisado.

| Código V9001 | Descrição | Grupo | Registros |
| --- | --- | --- | ---: |
| 1300201 | Tratamento de saúde de animal doméstico | Saúde | 670 |
| 1300207 | Remédio para animal doméstico | Saúde | 1 |
| 1300208 | Plano de saúde para animal doméstico | Saúde | 1 |
| 1300301 | Serviços de higiene, como banho e tosa | Higiene | 200 |
| 1300401 | Transporte de animal doméstico | Serviços | 8 |
| 1300501 | Adestramento de animal doméstico | Serviços | 1 |
| 1300601 | Aquisição de tosadeira | Serviços | 14 |
| 1300701 | Utensílios, como coleiras e gaiolas | Utensílios | 166 |
| 1300707 | Casa para animal doméstico | Utensílios | 1 |
| 8700102 | Ração de cão | Alimentação de cães | 78 |
| 8700104 | Ração para cão | Alimentação de cães | 60 |
| 8700202 | Ração de gato | Alimentação de gatos | 20 |
| 8700204 | Ração para gato | Alimentação de gatos | 8 |

As descrições foram apresentadas conforme a
identificação dos produtos e serviços utilizada
no Trabalho de Conclusão de Curso, com base no
Cadastro de Produtos da POF 2017–2018.

Os códigos com descrições semelhantes foram
mantidos separadamente, respeitando a identificação
original dos registros nos microdados.

O número de registros não corresponde necessariamente
ao número de Unidades de Consumo distintas.

## 7. Indicadores da análise descritiva

| Indicador | Descrição | Unidade |
| --- | --- | --- |
| Total de UCs | Número de Unidades de Consumo analisadas | Quantidade |
| UCs por categoria | Número de unidades pertencentes à categoria de renda | Quantidade |
| UCs com despesas | Número de unidades com pelo menos uma despesa selecionada | Quantidade |
| Percentual com despesas | Proporção de unidades com despesas dentro da categoria de renda | % |
| Distribuição das UCs com despesas | Participação da categoria no total de UCs com despesas | % |
| Renda média | Média da renda total mensal | R$ |
| Renda mediana | Mediana da renda total mensal | R$ |
| Despesa média mensal | Média das despesas mensais equivalentes das UCs com gastos | R$ |
| Despesa mediana mensal | Mediana das despesas mensais equivalentes das UCs com gastos | R$ |
| Despesa média por código | Média mensal equivalente dos registros do respectivo código | R$ |
| Comprometimento médio da renda | Média dos percentuais individuais de comprometimento da renda | % |

## 8. Fórmulas dos indicadores

### 8.1 Despesa mensal equivalente

Despesa mensal equivalente =
(V8000_DEFLA × FATOR_ANUALIZACAO) / 12

### 8.2 Despesa total mensal equivalente

Soma das despesas mensais equivalentes pertencentes
à mesma Unidade de Consumo.

### 8.3 Percentual de UCs com despesas

Percentual com despesas =
(UCs com despesas na categoria / Total de UCs na categoria) × 100

### 8.4 Distribuição das UCs com despesas

Distribuição percentual =
(UCs com despesas na categoria / Total de UCs com despesas) × 100

O denominador desse indicador corresponde às 905
Unidades de Consumo que apresentaram despesas.

### 8.5 Comprometimento da renda

Comprometimento individual da renda =
(Despesa total mensal equivalente / RENDA_TOTAL) × 100

O comprometimento médio por categoria corresponde
à média dos percentuais individuais das Unidades
de Consumo que apresentaram despesas.

## 9. Arquivos de resultados descritivos

| Arquivo | Conteúdo |
| --- | --- |
| Despesas_por_categoria.csv | Quantidade de UCs, ocorrência das despesas, valores médios e comprometimento da renda por categoria |
| Despesas_por_codigo.csv | Valores médios mensais das despesas por código V9001 |
| Distribuicao_renda.csv | Distribuição das UCs com despesas entre as categorias de renda |

Os percentuais de ocorrência das despesas e de
distribuição das Unidades de Consumo possuem
denominadores diferentes e não devem ser confundidos.

## 10. Identificação dos modelos econométricos

| Modelo | Código V9001 | Descrição | Observações |
| --- | --- | --- | ---: |
| modelo | Geral | Total das despesas | 905 |
| modelo1 | 1300201 | Tratamento de saúde | 670 |
| modelo4 | 1300301 | Serviços de higiene | 200 |
| modelo5 | 1300401 | Transporte de animal doméstico | 8 |
| modelo7 | 1300601 | Aquisição de tosadeira | 14 |
| modelo8 | 1300701 | Utensílios | 166 |
| modelo10 | 8700102 | Ração de cão | 78 |
| modelo11 | 8700104 | Ração para cão | 60 |
| modelo12 | 8700202 | Ração de gato | 20 |
| modelo13 | 8700204 | Ração para gato | 8 |

O modelo geral considera as despesas agrupadas
por Unidade de Consumo.

Os modelos individuais consideram os registros
de despesas de cada código, podendo existir mais
de uma observação pertencente à mesma Unidade
de Consumo.

Os códigos 1300207, 1300208, 1300501 e 1300707
apresentaram apenas um registro cada, impossibilitando
a estimação das regressões individuais.

## 11. Indicadores econométricos

| Indicador | Descrição |
| --- | --- |
| Estimate | Coeficiente estimado |
| Intercept | Intercepto da regressão |
| Std. Error | Erro-padrão do coeficiente |
| t value | Estatística do teste t |
| Pr(>|t|) | Valor-p associado ao teste t |
| Residual standard error | Erro-padrão residual |
| Multiple R-squared | Coeficiente de determinação |
| Adjusted R-squared | Coeficiente de determinação ajustado |
| F-statistic | Estatística do teste F |
| p-value | Valor-p associado ao teste estatístico |
| df | Graus de liberdade |
| GQ | Estatística do teste de Goldfeld-Quandt |
| BP | Estatística do teste de Breusch-Pagan |
| HC1 | Estimador de covariância robusto à heterocedasticidade |

O coeficiente associado à variável log_renda
representa a elasticidade estimada da despesa
em relação à renda.

O nível de significância adotado na pesquisa
foi de 5%.

Os resultados originais do TCC não incorporam
correções dos erros-padrão.

Eventuais resultados robustos HC1 disponibilizados
no repositório possuem caráter complementar.

## 12. Classificação interpretativa dos coeficientes

| Coeficiente | Classificação interpretativa |
| --- | --- |
| β > 1 | Comportamento associado aos bens superiores ou de luxo |
| 0 < β < 1 | Comportamento associado aos bens normais necessários |
| β < 0 | Comportamento associado aos bens inferiores |

A classificação considera a direção e a magnitude
dos coeficientes estimados.

Entretanto, como a pesquisa utiliza valores
monetários das despesas, a classificação representa
uma aproximação interpretativa e não permite
estabelecer definitivamente a natureza econômica
dos bens.

Também deve ser considerada a significância
estatística dos coeficientes.

## 13. Indicadores da atualização monetária

| Indicador | Descrição |
| --- | --- |
| Salários mínimos | Limites utilizados na classificação da renda |
| Categoria | Categoria de renda |
| V9001 | Código de identificação da despesa |
| Indicador monetário | Identificação do valor submetido à atualização |
| Valor original | Valor monetário utilizado como referência inicial |
| Valor atualizado | Equivalência monetária em outubro de 2026 |
| Data | Mês de referência do índice |
| IPCA mensal | Variação mensal do IPCA em percentual |
| Fator mensal | Fator correspondente à variação mensal do IPCA |
| Fator acumulado | Produto dos fatores mensais de atualização |
| Inflação acumulada | Variação acumulada do nível geral de preços |

### 13.1 Fator mensal

Fator mensal = 1 + (IPCA mensal / 100)

### 13.2 Fator acumulado

Produto dos fatores mensais do período considerado.

### 13.3 Valor atualizado

Valor atualizado = Valor original × Fator acumulado

### 13.4 Inflação acumulada

Inflação acumulada (%) = (Fator acumulado - 1) × 100

## 14. Parâmetros da atualização monetária

| Parâmetro | Informação |
| --- | --- |
| Índice utilizado | IPCA |
| Série SGS | 433 |
| Mês-base | Janeiro de 2018 |
| Primeiro índice aplicado | Fevereiro de 2018 |
| Último índice aplicado | Outubro de 2026 |
| Fator acumulado | 1,562969 |
| Inflação acumulada | Aproximadamente 56,30% |

## 15. Abreviaturas e siglas

| Sigla | Significado |
| --- | --- |
| ABINPET | Associação Brasileira da Indústria de Produtos para Animais de Estimação |
| IBGE | Instituto Brasileiro de Geografia e Estatística |
| IPB | Instituto Pet Brasil |
| POF | Pesquisa de Orçamentos Familiares |
| UC | Unidade de Consumo |
| UPA | Unidade Primária de Amostragem |
| UF | Unidade da Federação |
| PR | Paraná |
| SM | Salário mínimo |
| IPCA | Índice Nacional de Preços ao Consumidor Amplo |
| BCB | Banco Central do Brasil |
| SGS | Sistema Gerenciador de Séries Temporais |
| MQO | Mínimos Quadrados Ordinários |
| GQ | Goldfeld-Quandt |
| BP | Breusch-Pagan |
| CSV | Comma-Separated Values |
| TCC | Trabalho de Conclusão de Curso |

## 16. Observações

As quantidades de Unidades de Consumo correspondem
às observações da amostra analisada, uma vez que
não foram utilizados os pesos amostrais da POF.

Os valores monetários são expressos em reais,
respeitando os períodos de referência indicados
nos respectivos arquivos.

A ausência de registros de despesas não significa
necessariamente a ausência de animais domésticos
na Unidade de Consumo.

Este documento complementa os scripts, os resultados
e os procedimentos metodológicos disponibilizados
no repositório.
