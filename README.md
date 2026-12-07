
# Custos de manutenção de animais domésticos no estado do Paraná

Uma análise a partir dos microdados da Pesquisa de Orçamentos Familiares (POF) 2017–2018.

## 1. Identificação da pesquisa

- **Autora:** Thainá Gabriela Colpani Bezerra
- **Instituição:** Universidade Estadual do Oeste do Paraná (UNIOESTE)
- **Campus:** Cascavel
- **Centro:** Centro de Ciências Sociais Aplicadas
- **Curso:** Ciências Econômicas
- **Orientadora:** Professora Dra. Mariângela Alice Pieruccini Souza
- **Coorientadora:** Professora Dra. Rosângela Maria Pontili
- **Ano:** 2026

## 2. Apresentação

Este repositório reúne os scripts de programação, os resultados e a documentação metodológica utilizados no desenvolvimento do Trabalho de Conclusão de Curso (TCC) em Ciências Econômicas da Universidade Estadual do Oeste do Paraná.

Sua disponibilização tem como finalidade ampliar a transparência da pesquisa, facilitar a compreensão dos procedimentos metodológicos e contribuir para a reprodução das análises realizadas.

## 3. Objetivo da pesquisa

Analisar a relação entre a renda das Unidades de Consumo e as despesas de manutenção de animais domésticos no estado do Paraná, com base nos microdados da Pesquisa de Orçamentos Familiares (POF) 2017–2018.

## 4. Fonte dos dados

A pesquisa utiliza os microdados da POF 2017–2018, disponibilizados pelo Instituto Brasileiro de Geografia e Estatística (IBGE), considerando o estado do Paraná, incluindo as áreas urbanas e rurais.

Foram utilizados os arquivos:

- Caderneta Coletiva;
- Despesa Coletiva;
- Documentação e Cadastro de Produtos da POF.

Para a atualização monetária, foram utilizados os índices mensais do IPCA, disponibilizados pelo Banco Central do Brasil por meio da série 433 do Sistema Gerenciador de Séries Temporais (SGS).

### Fontes oficiais

- [IBGE – Pesquisa de Orçamentos Familiares](https://www.ibge.gov.br/estatisticas/sociais/rendimento-despesa-e-consumo/24786-pesquisa-de-orcamentos-familiares-2.html)
- [Banco Central do Brasil – SGS](https://www3.bcb.gov.br/sgspub/)

## 5. Metodologia

A pesquisa possui abordagem quantitativa, com caráter descritivo e analítico.

O tratamento dos microdados e as análises foram realizados utilizando a linguagem de programação R, por meio do RStudio.

Os procedimentos compreendem:

- Tratamento e organização dos microdados;
- Identificação das Unidades de Consumo;
- Classificação da renda em seis categorias;
- Identificação das despesas com animais domésticos;
- Análise estatística descritiva;
- Cálculo do comprometimento da renda;
- Estimação de modelos econométricos pelo método dos Mínimos Quadrados Ordinários (MQO);
- Aplicação dos testes de Goldfeld-Quandt e Breusch-Pagan;
- Atualização monetária pelo IPCA.

## 6. Principais resultados

| Indicador | Resultado |
| --- | ---: |
| Total de Unidades de Consumo | 2.904 |
| Unidades de Consumo com despesas | 905 |
| Renda média geral | R$ 5.206,86 |
| Renda mediana geral | R$ 3.496,38 |
| Despesa média mensal | R$ 54,64 |
| Despesa mediana mensal | R$ 14,07 |
| Elasticidade-renda da despesa total | 0,6652 |
| R² do modelo geral | 0,0951 |

Os resultados indicaram que as Unidades de Consumo de maior renda apresentaram, de maneira geral, maior ocorrência de despesas e valores médios de gastos mais elevados.

Em contrapartida, as unidades de menor rendimento apresentaram maior comprometimento proporcional da renda.

O modelo econométrico geral identificou uma associação positiva e estatisticamente significativa entre a renda e as despesas de manutenção de animais domésticos.

## 7. Estrutura do repositório

| Pasta | Conteúdo |
| --- | --- |
| [01_Scripts](./01_Scripts) | Scripts utilizados na análise dos microdados e na atualização monetária |
| [02_Dados](./02_Dados) | Fontes dos dados e orientações para obtenção dos microdados |
| [03_Resultados](./03_Resultados) | Resultados descritivos, econométricos e da atualização monetária |
| [04_Documentacao](./04_Documentacao) | Metodologia e dicionário de variáveis |

## 8. Reprodução das análises

Para reproduzir as análises realizadas, recomenda-se:

1. Instalar o R e o RStudio.
2. Obter os microdados da POF 2017–2018 no site do IBGE.
3. Instalar os pacotes indicados nos scripts.
4. Ajustar os caminhos de leitura e salvamento dos arquivos.
5. Executar o script 01_analise_pof.R.
6. Executar o script 02_atualizacao_monetaria.R.
7. Conferir os resultados disponibilizados no repositório.

Os arquivos de resultados descritivos e econométricos foram exportados separadamente a partir dos objetos gerados no RStudio.

## 9. Atualização monetária

A atualização monetária foi realizada pelo IPCA, considerando janeiro de 2018 como mês-base e outubro de 2026 como mês de atualização.

- Fator acumulado: 1,562969.
- Inflação acumulada: aproximadamente 56,30%.

A atualização possui caráter complementar e não altera os resultados originais das análises descritivas e econométricas.

Alguns valores monetários foram previamente arredondados para a realização da atualização.

## 10. Limitações da pesquisa

As análises foram realizadas sem a incorporação dos pesos amostrais e da estrutura complexa de amostragem da POF.

Os resultados possuem caráter amostral e não devem ser interpretados como estimativas populacionais representativas do estado do Paraná.

A ausência de registros de despesas não significa, necessariamente, a ausência de animais domésticos nas Unidades de Consumo.

Os coeficientes econométricos representam elasticidades estimadas das despesas monetárias, e não diretamente das quantidades demandadas.

Os resultados representam associações estatísticas e não permitem estabelecer relações de causalidade.

Os resultados com erros-padrão robustos HC1 disponibilizados no repositório possuem caráter complementar e não integram os resultados originais apresentados no TCC.

## 11. Utilização de inteligência artificial

Durante o desenvolvimento da pesquisa, ao longo de 2026, foi utilizada a ferramenta de inteligência artificial generativa ChatGPT, desenvolvida pela OpenAI.

Sua utilização esteve relacionada ao auxílio na revisão textual, na elaboração e correção dos scripts em R e na identificação de erros durante o tratamento dos microdados.

## 12. Como citar esta pesquisa

BEZERRA, Thainá Gabriela Colpani. Custos de manutenção de animais domésticos no estado do Paraná: uma análise a partir dos microdados da Pesquisa de Orçamentos Familiares (POF) 2017–2018. 2026. Trabalho de Conclusão de Curso (Bacharelado em Ciências Econômicas) – Universidade Estadual do Oeste do Paraná, Cascavel, 2026.
