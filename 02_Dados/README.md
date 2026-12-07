
# Fonte dos dados

## 1. Base de dados

A pesquisa utiliza os microdados da Pesquisa de Orçamentos
Familiares (POF) 2017–2018, disponibilizados pelo Instituto
Brasileiro de Geografia e Estatística (IBGE).

## 2. Arquivos utilizados

Para o desenvolvimento da pesquisa, foram utilizados os
seguintes arquivos:

- CADERNETA_COLETIVA.txt
- DESPESA_COLETIVA.txt

Também foram utilizados os respectivos dicionários de
variáveis disponibilizados pelo IBGE.

## 3. Acesso aos microdados

Os microdados podem ser obtidos gratuitamente no site
oficial do IBGE:

https://www.ibge.gov.br/

Na página da Pesquisa de Orçamentos Familiares 2017–2018,
acesse a seção de microdados e realize o download dos
arquivos e da documentação correspondente.

## 4. Preparação dos dados

Após o download, os arquivos devem ser extraídos e
armazenados em uma mesma pasta.

Na etapa 2 do script 01_analise_pof.R, deve ser informado
o caminho da pasta em que os microdados estão armazenados.

O recorte geográfico referente ao estado do Paraná é
realizado diretamente no código.

## 5. Atualização monetária

Para a atualização dos valores monetários, foi utilizado
o Índice Nacional de Preços ao Consumidor Amplo (IPCA),
obtido por meio do Sistema Gerenciador de Séries
Temporais (SGS) do Banco Central do Brasil.

- Série: 433
- Período de referência inicial: janeiro de 2018
- Período de referência final: outubro de 2026
- Índices mensais aplicados: fevereiro de 2018 a outubro de 2026

A obtenção dos índices e a atualização dos valores são
realizadas pelo script 02_atualizacao_monetaria.R.

## 6. Disponibilização dos dados

Os microdados originais não foram incorporados ao
repositório, uma vez que estão disponíveis publicamente
nas respectivas fontes oficiais.