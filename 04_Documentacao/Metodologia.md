
# Procedimentos metodológicos

## 1. Caracterização da pesquisa

A pesquisa possui abordagem quantitativa, com caráter
descritivo e analítico, e tem como objetivo analisar a
relação entre a renda das Unidades de Consumo e as
despesas de manutenção de animais domésticos no estado
do Paraná.

Foram utilizados os microdados da Pesquisa de Orçamentos
Familiares (POF) 2017–2018, disponibilizados pelo Instituto
Brasileiro de Geografia e Estatística (IBGE).

O recorte geográfico compreende o estado do Paraná,
considerando tanto as áreas urbanas quanto as rurais.

## 2. Ambiente computacional

O tratamento dos microdados, as análises descritivas,
as estimações econométricas e a atualização monetária
foram realizados utilizando a linguagem de programação
R, por meio do ambiente de desenvolvimento RStudio.

Os scripts utilizados estão disponíveis na pasta
01_Scripts deste repositório.

## 3. Fonte e tratamento dos microdados

Foram utilizados os seguintes arquivos da POF 2017–2018:

- Caderneta Coletiva;
- Despesa Coletiva;
- Documentação e Cadastro de Produtos.

O tratamento dos microdados compreendeu as seguintes
etapas:

1. Importação dos arquivos da POF 2017–2018.
2. Seleção dos registros referentes ao Paraná.
3. Identificação das variáveis de interesse.
4. Construção do identificador das Unidades de Consumo.
5. Identificação e organização das informações de renda.
6. Seleção dos códigos de despesas relacionadas aos
   animais domésticos.
7. Conversão das despesas em valores mensais equivalentes.
8. Agrupamento das despesas por Unidade de Consumo.
9. Construção da base utilizada nas análises.

Para a identificação das Unidades de Consumo, foram
consideradas as variáveis referentes à Unidade da
Federação, ao estrato da POF, à situação do domicílio,
à Unidade Primária de Amostragem, ao número do domicílio
e ao número da Unidade de Consumo.

A construção do identificador permitiu agrupar os
registros e evitar a duplicação das informações de renda.

Após o tratamento dos microdados, foram identificadas
2.904 Unidades de Consumo, das quais 905 apresentaram
pelo menos uma das despesas selecionadas.

## 4. Identificação e mensuração da renda

Para a análise da renda foi utilizada a variável
RENDA_TOTAL, correspondente ao rendimento bruto total
mensal da Unidade de Consumo.

Essa variável contempla os rendimentos brutos monetários
mensais dos moradores, provenientes do trabalho,
transferências e outras rendas, acrescidos dos rendimentos
não monetários e da variação patrimonial.

A pesquisa utiliza a renda total mensal da Unidade de
Consumo, e não a renda per capita.

## 5. Identificação e mensuração das despesas

As despesas relacionadas à manutenção de animais
domésticos foram identificadas por meio da variável V9001.

Os códigos selecionados foram organizados nos seguintes
grupos:

- Saúde;
- Higiene;
- Serviços;
- Utensílios;
- Hospedagem e funeral;
- Alimentação de cães;
- Alimentação de gatos.

Entre os códigos inicialmente selecionados, 13
apresentaram registros de despesas no recorte analisado.

Para a mensuração das despesas foram utilizadas as
seguintes variáveis:

- V8000_DEFLA: valor deflacionado da despesa ou aquisição;
- FATOR_ANUALIZACAO: fator utilizado para compatibilizar
  os diferentes períodos de referência da coleta.

A despesa mensal equivalente foi calculada por meio
da seguinte expressão:

Despesa mensal equivalente =
(V8000_DEFLA × FATOR_ANUALIZACAO) / 12

Posteriormente, os registros pertencentes à mesma
Unidade de Consumo foram somados para obter a despesa
total mensal equivalente de cada unidade.

Também foram calculados os valores médios mensais
das despesas segundo os códigos da variável V9001.

## 6. Classificação da renda

As Unidades de Consumo foram distribuídas em seis
categorias, considerando múltiplos do salário mínimo
vigente em 2018, correspondente a R$ 954,00.

| Categoria | Faixa de renda mensal |
| --- | --- |
| 1 | Até R$ 2.862,00 |
| 2 | Acima de R$ 2.862,00 até R$ 4.770,00 |
| 3 | Acima de R$ 4.770,00 até R$ 6.678,00 |
| 4 | Acima de R$ 6.678,00 até R$ 9.540,00 |
| 5 | Acima de R$ 9.540,00 até R$ 14.310,00 |
| 6 | Acima de R$ 14.310,00 |

Essa classificação foi estabelecida como critério
metodológico da pesquisa, permitindo comparar
Unidades de Consumo com diferentes níveis de renda.

## 7. Análise estatística descritiva

A análise descritiva considerou os seguintes indicadores:

- Número total de Unidades de Consumo;
- Número de Unidades de Consumo por categoria de renda;
- Número de Unidades de Consumo com despesas;
- Percentual de Unidades de Consumo com despesas;
- Renda média e mediana;
- Despesa média e mediana mensal;
- Despesa média mensal por código;
- Despesa média mensal por categoria de renda;
- Comprometimento médio da renda.

O percentual de ocorrência das despesas foi calculado
pela divisão do número de Unidades de Consumo com
despesas pelo total de unidades da respectiva categoria,
multiplicado por 100.

O comprometimento individual da renda foi calculado
por meio da seguinte expressão:

Comprometimento da renda (%) =
(Despesa total mensal equivalente / RENDA_TOTAL) × 100

As despesas médias por categoria e o comprometimento
médio da renda consideram as Unidades de Consumo que
apresentaram as despesas selecionadas.

## 8. Tratamento da estrutura amostral

Embora a POF 2017–2018 disponibilize informações
referentes aos estratos, às Unidades Primárias de
Amostragem e aos pesos amostrais, as análises realizadas
nesta pesquisa não incorporaram os pesos amostrais
nem a estrutura complexa de amostragem.

Os resultados correspondem aos registros observados
no recorte analisado e possuem caráter amostral.

Portanto, não devem ser interpretados como estimativas
populacionais representativas do estado do Paraná.

## 9. Análise econométrica

Para analisar a relação entre a renda das Unidades
de Consumo e as despesas de manutenção de animais
domésticos, foram estimados modelos de regressão
linear pelo método dos Mínimos Quadrados Ordinários
(MQO).

Foi utilizada a especificação log-log, na qual a renda
e as despesas foram transformadas em logaritmos naturais.

A especificação econométrica é representada por:

ln(Gi) = β0 + β1 ln(Ri) + εi

Em que:

- Gi: valor mensal equivalente da despesa;
- Ri: renda total mensal da Unidade de Consumo;
- β0: intercepto da regressão;
- β1: coeficiente estimado da renda;
- εi: termo de erro.

O coeficiente β1 representa a variação percentual
aproximada da despesa associada a uma variação de
1% na renda.

Foram estimados:

- Um modelo geral, considerando a soma das despesas
  mensais equivalentes das 905 Unidades de Consumo
  que apresentaram gastos;
- Nove modelos individuais, considerando os registros
  de despesas de cada código da variável V9001.

As regressões individuais foram realizadas com os
registros de despesas disponíveis, de modo que uma
mesma Unidade de Consumo pode apresentar mais de
uma observação.

Quatro códigos apresentaram apenas um registro cada,
impossibilitando a estimação das regressões individuais.

## 10. Interpretação dos resultados econométricos

Para a interpretação econômica dos coeficientes,
foram utilizados os seguintes critérios:

| Coeficiente | Classificação interpretativa |
| --- | --- |
| β > 1 | Comportamento associado aos bens superiores ou de luxo |
| 0 < β < 1 | Comportamento associado aos bens normais necessários |
| β < 0 | Comportamento associado aos bens inferiores |

Essa classificação possui caráter interpretativo,
uma vez que os coeficientes representam elasticidades
estimadas das despesas monetárias, e não diretamente
das quantidades demandadas.

Para a avaliação dos modelos foram considerados:

- Sinal e magnitude dos coeficientes;
- Erros-padrão;
- Valores-p;
- Nível de significância de 5%;
- Coeficiente de determinação (R²).

## 11. Testes de heterocedasticidade

Foram aplicados os seguintes testes:

- Teste de Goldfeld-Quandt;
- Teste de Breusch-Pagan.

Os testes foram avaliados considerando o nível
de significância de 5%.

O teste de Goldfeld-Quandt não apresentou evidências
estatisticamente significativas de heterocedasticidade
nos modelos analisados.

O teste de Breusch-Pagan apresentou evidências de
heterocedasticidade nos modelos 4, 8 e 11.

Os resultados apresentados no Trabalho de Conclusão
de Curso correspondem às regressões originalmente
estimadas, sem correção dos erros-padrão.

Eventuais resultados com erros-padrão robustos HC1
disponibilizados neste repositório constituem uma
análise complementar, realizada durante a preparação
do repositório, e não integram os resultados originais
apresentados no TCC.

## 12. Atualização monetária

Para apresentar a equivalência monetária dos valores
de renda e despesas em outubro de 2026, foi utilizado
o Índice Nacional de Preços ao Consumidor Amplo (IPCA).

O índice é divulgado pelo IBGE e disponibilizado
pelo Banco Central do Brasil por meio da série 433
do Sistema Gerenciador de Séries Temporais (SGS).

Foram considerados os seguintes parâmetros:

- Mês-base: janeiro de 2018;
- Mês de atualização: outubro de 2026;
- Índices acumulados: fevereiro de 2018 a outubro de 2026;
- Inflação acumulada: aproximadamente 56,30%;
- Fator de atualização: 1,562969.

O fator acumulado foi calculado pela multiplicação
dos fatores correspondentes às variações mensais
do IPCA.

A atualização monetária foi realizada por meio de
um script independente, sem alterar os valores
utilizados nas análises descritivas e econométricas.

O procedimento está disponível no arquivo
02_atualizacao_monetaria.R.

## 13. Informações complementares

Para contextualizar a relevância econômica do setor
pet brasileiro, foram utilizadas informações de
estudos publicados, dados da Abinpet e do Instituto
Pet Brasil, informações fornecidas pelo Instituto
Viva, localizado em Cascavel, e valores de planos
e pacotes de assistência veterinária oferecidos
pelas empresas Petz e Petlove.

Essas informações possuem caráter complementar
e não foram incorporadas aos cálculos das despesas
nem aos modelos econométricos estimados com os
microdados da POF.

## 14. Limitações da pesquisa

As principais limitações da pesquisa compreendem:

- Ausência de ponderação pelos pesos amostrais;
- Não incorporação da estrutura complexa de amostragem;
- Impossibilidade de identificar diretamente a posse
  de animais domésticos;
- Número reduzido de registros em determinados códigos;
- Possibilidade de registros pertencentes à mesma
  Unidade de Consumo nas regressões individuais;
- Presença de heterocedasticidade em determinados modelos;
- Utilização de valores monetários das despesas,
  e não de quantidades demandadas;
- Impossibilidade de estabelecer relações de causalidade;
- Limitação temporal dos microdados da POF 2017–2018.

A atualização monetária não representa uma nova
pesquisa de preços ou uma estimativa direta dos
custos efetivamente praticados em 2026.

## 15. Utilização de inteligência artificial

Durante o desenvolvimento da pesquisa, ao longo
de 2026, foi utilizada a ferramenta de inteligência
artificial generativa ChatGPT, desenvolvida pela OpenAI.

Sua utilização esteve relacionada ao auxílio na
revisão textual, na elaboração e correção dos scripts
em R e na identificação de erros durante o tratamento
dos microdados.

## 16. Reprodutibilidade da pesquisa

Para reproduzir os procedimentos realizados,
recomenda-se:

1. Obter os microdados da POF 2017–2018 no site do IBGE.
2. Extrair os arquivos necessários.
3. Instalar o R e o RStudio.
4. Instalar os pacotes utilizados nos scripts.
5. Ajustar os caminhos de leitura e salvamento.
6. Executar o script 01_analise_pof.R.
7. Executar o script 02_atualizacao_monetaria.R.
8. Conferir os resultados disponibilizados na pasta
   03_Resultados.

A execução do script de atualização monetária requer
conexão com a internet para a consulta dos índices
mensais do IPCA.

A disponibilização dos scripts, dos resultados e
da documentação metodológica tem como finalidade
contribuir para a transparência e a reprodutibilidade
da pesquisa.
