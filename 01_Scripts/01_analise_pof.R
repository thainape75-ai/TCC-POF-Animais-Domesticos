# ============================================================
# ANÁLISE POF 2017-2018 - PARANÁ
# CADERNETA COLETIVA + DESPESA COLETIVA
# ============================================================

# COMANDOS BÁSICOS:
# <-          guarda um resultado
# %>%         passa o resultado para o próximo comando
# c()         reúne vários valores
# filter()    filtra os dados
# dplyr::mutate()    cria ou modifica variáveis
# select()    seleciona variáveis
# group_by()  agrupa os dados
# summarise() calcula um resultado para cada grupo
# arrange()   ordena os dados
# na.rm=TRUE  ignora valores ausentes


# ============================================================
# 1. LIMPAR O AMBIENTE E CARREGAR PACOTES
# ============================================================

# rm() limpa os objetos existentes no ambiente.

rm(list = ls())
graphics.off()
cat("\014")
gc()


# Caso os pacotes ainda não estejam instalados,
# execute o comando abaixo antes de iniciar a análise:

# install.packages(c(
#   "dplyr", "survey", "sandwich",
#   "AlphaSimR", "car", "lmtest"
# ))

# Carregar os pacotes utilizados na pesquisa.

library(dplyr)
library(survey)
library(sandwich)
library(AlphaSimR)
library(car)
library(lmtest)

# ============================================================
# 2. DEFINIR A PASTA DOS MICRODADOS
# ============================================================

# Os microdados da POF 2017-2018 estão disponíveis
# no site oficial do IBGE.

# Após baixar e extrair os microdados, informe abaixo
# o caminho da pasta em que os arquivos estão armazenados.

pasta_dados <- "INSIRA_AQUI_O_CAMINHO_DOS_MICRODADOS"

# Verificar se a pasta existe.

if (!dir.exists(pasta_dados)) {
  stop("Informe um caminho válido para os microdados da POF.")
}

# Definir o diretório de trabalho.

setwd(pasta_dados)

# Verificar a existência dos arquivos necessários.

arquivos_necessarios <- c(
  "CADERNETA_COLETIVA.txt",
  "DESPESA_COLETIVA.txt"
)

if (!all(file.exists(arquivos_necessarios))) {
  stop("Os arquivos necessários da POF não foram encontrados.")
}

# ============================================================
# 3. DEFINIR AS LARGURAS DOS ARQUIVOS
# ============================================================

# Os arquivos da POF possuem largura fixa.
# Os números abaixo correspondem às larguras das variáveis
# apresentadas nos respectivos dicionários.

widths_caderneta <- c(
  2,4,1,9,2,1,2,3,7,2,10,12,10,1,2,
  14,14,10,9,4,5,9,5
)

widths_despesa <- c(
  2,4,1,9,2,1,2,2,7,2,4,10,2,2,1,10,1,
  12,10,10,1,1,2,14,14,10,5
)


# ============================================================
# 4. LER A CADERNETA COLETIVA
# ============================================================

# read.fwf() lê arquivos de largura fixa.
# col.names informa o nome de cada variável.

CADERNETA_COLETIVA <- read.fwf(
  "CADERNETA_COLETIVA.txt",
  widths = widths_caderneta,
  na.strings = c(" "),
  col.names = c(
    "UF","ESTRATO_POF","TIPO_SITUACAO_REG","COD_UPA",
    "NUM_DOM","NUM_UC","QUADRO","SEQ","V9001","V9002",
    "V8000","DEFLATOR","V8000_DEFLA","COD_IMPUT_VALOR",
    "FATOR_ANUALIZACAO","PESO","PESO_FINAL","RENDA_TOTAL",
    "V9005","V9007","V9009","QTD_FINAL","V9004"
  ),
  dec = "."
)


# ============================================================
# 5. LER A DESPESA COLETIVA
# ============================================================

DESPESA_COLETIVA <- read.fwf(
  "DESPESA_COLETIVA.txt",
  widths = widths_despesa,
  na.strings = c(" "),
  col.names = c(
    "UF","ESTRATO_POF","TIPO_SITUACAO_REG","COD_UPA",
    "NUM_DOM","NUM_UC","QUADRO","SEQ","V9001","V9002",
    "V9005","V8000","V9010","V9011","V9012","V1904",
    "V1905","DEFLATOR","V8000_DEFLA","V1904_DEFLA",
    "COD_IMPUT_VALOR","COD_IMPUT_QUANTIDADE",
    "FATOR_ANUALIZACAO","PESO","PESO_FINAL",
    "RENDA_TOTAL","V9004"
  ),
  dec = "."
)


# ============================================================
# 6. FILTRAR O PARANÁ E CRIAR O IDENTIFICADOR DA UC
# ============================================================

# UF == 41 seleciona somente o Paraná.
# paste() combina as informações que identificam cada
# Unidade de Consumo (UC).

CADERNETA_PR <- CADERNETA_COLETIVA %>%
  filter(UF == 41) %>%
  dplyr::mutate(
    QUADRO = as.numeric(QUADRO),
    V9001 = as.numeric(V9001),
    V9002 = as.numeric(V9002),
    
    id_uc = paste(
      UF, ESTRATO_POF, TIPO_SITUACAO_REG,
      COD_UPA, NUM_DOM, NUM_UC,
      sep = "_"
    )
  )


DESPESA_PR <- DESPESA_COLETIVA %>%
  filter(UF == 41) %>%
  dplyr::mutate(
    QUADRO = as.numeric(QUADRO),
    V9001 = as.numeric(V9001),
    V9002 = as.numeric(V9002),
    
    id_uc = paste(
      UF, ESTRATO_POF, TIPO_SITUACAO_REG,
      COD_UPA, NUM_DOM, NUM_UC,
      sep = "_"
    )
  )


# Conferência simples.

nrow(CADERNETA_PR)
nrow(DESPESA_PR)


# ============================================================
# 7. CRIAR A BASE DE UNIDADES DE CONSUMO
# ============================================================

# Os arquivos possuem várias linhas para uma mesma UC.
# distinct() mantém apenas uma linha por UC.
#
# A Despesa Coletiva é utilizada como base porque contém
# todas as UCs identificadas na análise.
#
# RENDA_TOTAL corresponde à renda total mensal da UC.

base_uc_PR <- DESPESA_PR %>%
  distinct(id_uc, .keep_all = TRUE) %>%
  select(
    id_uc,
    UF,
    ESTRATO_POF,
    TIPO_SITUACAO_REG,
    COD_UPA,
    NUM_DOM,
    NUM_UC,
    RENDA_TOTAL,
    PESO_FINAL
  )

# Conferência.

nrow(base_uc_PR)
summary(base_uc_PR$RENDA_TOTAL)


# ============================================================
# 8. DEFINIR OS CÓDIGOS DE DESPESAS COM ANIMAIS
# ============================================================

# Estes são os códigos de despesas que serão procurados
# na Caderneta e na Despesa Coletiva.

codigos_pet <- c(
  
  # Grupo 13002
  1300201, 1300202, 1300203, 1300204,
  1300205, 1300206, 1300207, 1300208,
  
  # Grupo 13003
  1300301, 1300302, 1300303,
  
  # Grupo 13004 a 13006
  1300401, 1300501, 1300601,
  
  # Grupo 13007
  1300701, 1300702, 1300704, 1300705,
  1300706, 1300707, 1300708,
  
  # Grupos 13008 e 13009
  1300801, 1300901,
  
  # Alimentação
  8700102, 8700104,
  8700202, 8700204
)


# ============================================================
# 9. IDENTIFICAR AS DESPESAS NAS DUAS BASES
# ============================================================

# %in% seleciona somente os registros cujo código V9001
# está na lista definida acima.

gastos_caderneta <- CADERNETA_PR %>%
  filter(V9001 %in% codigos_pet) %>%
  select(
    id_uc, V9001,
    V8000_DEFLA,
    FATOR_ANUALIZACAO
  )


gastos_despesa <- DESPESA_PR %>%
  filter(V9001 %in% codigos_pet) %>%
  select(
    id_uc, V9001,
    V8000_DEFLA,
    FATOR_ANUALIZACAO
  )


# ============================================================
# 10. JUNTAR AS DESPESAS E CALCULAR O VALOR MENSAL
# ============================================================

# bind_rows() empilha os registros das duas bases.
#
# O valor deflacionado é multiplicado pelo fator de
# anualização e dividido por 12 para obter o equivalente mensal.

gastos_pet_total_PR <- bind_rows(
  gastos_caderneta,
  gastos_despesa
) %>%
  dplyr::mutate(
    gasto_pet_mensal =
      (V8000_DEFLA * FATOR_ANUALIZACAO) / 12
  )


# Conferir os códigos encontrados.

table(gastos_pet_total_PR$V9001)


# ============================================================
# 11. MÉDIA DO GASTO MENSAL POR V9001
# ============================================================

# arrange() ordena os registros pelo identificador da UC.

dados_ordenados2 <- gastos_pet_total_PR %>%
  arrange(id_uc)


# Calcula a média de gasto mensal separadamente
# para cada código V9001.

media_gasto_V9001 <- dados_ordenados2 %>%
  group_by(V9001) %>%
  summarise(
    media_gasto_pet_mensal =
      mean(gasto_pet_mensal, na.rm = TRUE),
    .groups = "drop"
  )

media_gasto_V9001


# ============================================================
# 12. SOMAR OS GASTOS DE CADA UC
# ============================================================

# Uma UC pode apresentar vários registros de despesas.
# Aqui todos os gastos mensais da mesma UC são somados.

soma_gastos_pet <- dados_ordenados2 %>%
  group_by(id_uc) %>%
  summarise(
    soma_pet =
      sum(gasto_pet_mensal, na.rm = TRUE),
    .groups = "drop"
  )

summary(soma_gastos_pet$soma_pet)


# ============================================================
# 13. JUNTAR GASTO E RENDA
# ============================================================

# left_join() liga os gastos às informações de renda
# utilizando o identificador da UC.

banco_final <- left_join(
  soma_gastos_pet,
  base_uc_PR,
  by = "id_uc"
)

# Conferências.

nrow(banco_final)
summary(banco_final$RENDA_TOTAL)
summary(banco_final$soma_pet)


# ============================================================
# 14. CRIAR AS CATEGORIAS DE RENDA
# ============================================================

# O salário mínimo em 2018 era R$ 954.
#
# As categorias são formadas por múltiplos do salário mínimo:
#
# 1 = até 3 SM       -> até R$ 2.862
# 2 = mais de 3 a 5  -> até R$ 4.770
# 3 = mais de 5 a 7  -> até R$ 6.678
# 4 = mais de 7 a 10 -> até R$ 9.540
# 5 = mais de 10 a 15 -> até R$ 14.310
# 6 = mais de 15 SM  -> acima de R$ 14.310
#
# RENDA_TOTAL continua com o valor original.
# A nova variável "renda" recebe somente a categoria.

dados <- banco_final %>%
  dplyr::mutate(
    renda = case_when(
      RENDA_TOTAL <= 2862 ~ 1,
      RENDA_TOTAL <= 4770 ~ 2,
      RENDA_TOTAL <= 6678 ~ 3,
      RENDA_TOTAL <= 9540 ~ 4,
      RENDA_TOTAL <= 14310 ~ 5,
      RENDA_TOTAL > 14310 ~ 6,
      TRUE ~ NA_real_
    )
  )

dados2 <- banco_final %>%
  dplyr::mutate(
    renda = case_when(
      RENDA_TOTAL <= 2862 ~ "1 - Até 3 SM",
      RENDA_TOTAL <= 4770 ~ "2 - Mais de 3 a 5 SM",
      RENDA_TOTAL <= 6678 ~ "3 - Mais de 5 a 7 SM",
      RENDA_TOTAL <= 9540 ~ "4 - Mais de 7 a 10 SM",
      RENDA_TOTAL <= 14310 ~ "5 - Mais de 10 a 15 SM",
      RENDA_TOTAL > 14310 ~ "6 - Mais de 15 SM",
      TRUE ~ NA_character_
    )
  )


# ============================================================
# 15. FREQUÊNCIA DAS CATEGORIAS DE RENDA
# ============================================================

# count() conta quantas UCs existem em cada categoria.
# percentual mostra a participação de cada categoria.

tabela_renda <- dados %>%
  count(renda) %>%
  dplyr::mutate(
    percentual =
      round(n / sum(n) * 100, 2)
  )

tabela_renda


# ============================================================
# 16. MÉDIA DE soma_pet POR CATEGORIA DE RENDA
# ============================================================

# Calcula quanto as UCs gastaram em média com os itens
# selecionados dentro de cada categoria de renda.

media_pet_renda <- dados %>%
  group_by(renda) %>%
  summarise(
    media_soma_pet =
      mean(soma_pet, na.rm = TRUE),
    .groups = "drop"
  )

media_pet_renda


# ============================================================
# 17. AQUISIÇÃO DE ANIMAIS
# ============================================================

# A aquisição é analisada separadamente das despesas
# de manutenção.
#
# 1300101 = animal doméstico
# 1300102 = certificado de raça

codigos_aquisicao <- c(
  1300101,
  1300102
)


aquisicao_PR <- DESPESA_PR %>%
  filter(
    QUADRO == 13,
    V9001 %in% codigos_aquisicao
  )

# Conferir os registros.

table(aquisicao_PR$V9001)
table(aquisicao_PR$V9002, useNA = "ifany")


# ============================================================
# 18. CLASSIFICAR A FORMA DE AQUISIÇÃO
# ============================================================

# V9002 informa a forma de aquisição.
#
# Os registros são agrupados em:
# aquisição monetária, doação e outras formas.

aquisicao_animal_PR <- aquisicao_PR %>%
  filter(V9001 == 1300101) %>%
  dplyr::mutate(
    tipo_aquisicao = case_when(
      
      V9002 %in% c(1, 3, 5) ~
        "Aquisição monetária",
      
      V9002 == 7 ~
        "Doação",
      
      V9002 %in% c(9, 10, 11) ~
        "Outras formas",
      
      TRUE ~
        "Não identificado"
    )
  )

table(aquisicao_animal_PR$tipo_aquisicao)


# ============================================================
# 19. CONSOLIDAR AQUISIÇÃO POR UC
# ============================================================

# Uma UC pode apresentar mais de um registro.
# any() verifica se a UC apresentou pelo menos um registro
# de cada tipo de aquisição.

aquisicao_uc_PR <- aquisicao_animal_PR %>%
  group_by(id_uc) %>%
  summarise(
    
    aquisicao_monetaria =
      as.integer(
        any(tipo_aquisicao == "Aquisição monetária")
      ),
    
    doacao =
      as.integer(
        any(tipo_aquisicao == "Doação")
      ),
    
    outras_formas =
      as.integer(
        any(tipo_aquisicao == "Outras formas")
      ),
    
    teve_aquisicao =
      as.integer(
        any(tipo_aquisicao != "Não identificado")
      ),
    
    .groups = "drop"
  )

nrow(aquisicao_uc_PR)


# ============================================================
# 20. CRIAR A BASE FINAL DA ANÁLISE
# ============================================================

# Junta renda, despesas e aquisição em uma única base.
# As UCs sem gasto ou aquisição recebem valor zero.
# Também são criadas as seis categorias de renda.

base_final_PR <- base_uc_PR %>%
  
  left_join(
    soma_gastos_pet,
    by = "id_uc"
  ) %>%
  
  left_join(
    aquisicao_uc_PR,
    by = "id_uc"
  ) %>%
  
  dplyr::mutate(
    
    soma_pet =
      ifelse(is.na(soma_pet), 0, soma_pet),
    
    tem_gasto_pet =
      ifelse(soma_pet > 0, 1, 0),
    
    aquisicao_monetaria =
      ifelse(is.na(aquisicao_monetaria), 0, aquisicao_monetaria),
    
    doacao =
      ifelse(is.na(doacao), 0, doacao),
    
    outras_formas =
      ifelse(is.na(outras_formas), 0, outras_formas),
    
    teve_aquisicao =
      ifelse(is.na(teve_aquisicao), 0, teve_aquisicao),
    
    renda = case_when(
      RENDA_TOTAL <= 2862 ~ 1,
      RENDA_TOTAL <= 4770 ~ 2,
      RENDA_TOTAL <= 6678 ~ 3,
      RENDA_TOTAL <= 9540 ~ 4,
      RENDA_TOTAL <= 14310 ~ 5,
      RENDA_TOTAL > 14310 ~ 6,
      TRUE ~ NA_real_
    ),
    
    impacto_pet_orcamento =
      ifelse(
        RENDA_TOTAL > 0 & soma_pet > 0,
        (soma_pet / RENDA_TOTAL) * 100,
        NA
      )
  )

table(base_final_PR$renda)

# ============================================================
# 21. CONFERIR A BASE FINAL
# ============================================================

# A base deve possuir somente uma linha por UC.

cat(
  "Total de UCs:",
  nrow(base_final_PR),
  "\n"
)

cat(
  "UCs distintas:",
  n_distinct(base_final_PR$id_uc),
  "\n"
)

cat(
  "UCs com despesa:",
  sum(base_final_PR$tem_gasto_pet == 1),
  "\n"
)

cat(
  "UCs com aquisição:",
  sum(base_final_PR$teve_aquisicao == 1),
  "\n"
)

# ============================================================
# 22. DESPESAS POR CATEGORIA DE RENDA
# ============================================================
# Esta parte compara as despesas relacionadas aos animais
# entre as seis categorias de renda.
#
# Para cada categoria, são calculados:
# - total de UCs;
# - UCs que apresentaram despesa;
# - percentual de UCs com despesa;
# - despesa mensal média entre as UCs com despesa;
# - comprometimento médio da renda entre as UCs com despesa.


# Conferir se as variáveis necessárias estão na base final

names(base_final_PR)

tabela_renda_gastos <- base_final_PR %>%
  group_by(renda) %>%
  summarise(
    
    # Total de UCs em cada categoria
    UCs = n(),
    
    # UCs com despesa
    UCs_com_despesa = sum(
      tem_gasto_pet == 1,
      na.rm = TRUE
    ),
    
    # Percentual de UCs com despesa
    percentual_com_despesa =
      UCs_com_despesa / UCs * 100,
    
    # Despesa média entre as UCs com despesa
    despesa_media = mean(
      soma_pet[tem_gasto_pet == 1],
      na.rm = TRUE
    ),
    
    # Comprometimento médio entre as UCs com despesa
    comprometimento_medio = mean(
      impacto_pet_orcamento[tem_gasto_pet == 1],
      na.rm = TRUE
    ),
    
    .groups = "drop"
  ) %>%
  dplyr::mutate(
    percentual_com_despesa =
      round(percentual_com_despesa, 2),
    
    despesa_media =
      round(despesa_media, 2),
    
    comprometimento_medio =
      round(comprometimento_medio, 2)
  )

# Mostrar resultado

tabela_renda_gastos

View(tabela_renda_gastos)

# ============================================================
# 23. MODELO ECONOMÉTRICO
# ============================================================

log <- dados2 %>%
  dplyr::mutate(log_renda = log(RENDA_TOTAL),log_pet = log(soma_pet))

modelo <- lm(log_pet ~ log_renda, data = log)

summary(modelo)

gqtest(modelo)

bptest(modelo)


# Fazer para todos os códigos.

# ============================================================
# REGRESSÕES POR CÓDIGO DE DESPESA
# ============================================================

library(dplyr)
library(lmtest)

# ============================================================
# MODELO 1 - CÓDIGO 1300201
# ============================================================

dados_1300201 <- dados_ordenados2 %>%
  filter(V9001 == 1300201)

dados_1300201_renda <- dados_1300201 %>%
  inner_join(
    base_final_PR %>% select(id_uc, RENDA_TOTAL),
    by = "id_uc"
  )

log_1300201_renda <- dados_1300201_renda %>%
  dplyr::mutate(
    log_renda = log(RENDA_TOTAL),
    log_gastos = log(gasto_pet_mensal)
  ) %>%
  filter(is.finite(log_renda), is.finite(log_gastos))

modelo1 <- lm(log_gastos ~ log_renda, data = log_1300201_renda)

summary(modelo1)
gqtest(modelo1)
bptest(modelo1)


# ============================================================
# MODELO 2 - CÓDIGO 1300207
# ============================================================

dados_1300207 <- dados_ordenados2 %>%
  filter(V9001 == 1300207)

# Apenas 1 registro: regressão não estimável.
nrow(dados_1300207)


# ============================================================
# MODELO 3 - CÓDIGO 1300208
# ============================================================

dados_1300208 <- dados_ordenados2 %>%
  filter(V9001 == 1300208)

# Apenas 1 registro: regressão não estimável.
nrow(dados_1300208)


# ============================================================
# MODELO 4 - CÓDIGO 1300301
# ============================================================

dados_1300301 <- dados_ordenados2 %>%
  filter(V9001 == 1300301)

dados_1300301_renda <- dados_1300301 %>%
  inner_join(
    base_final_PR %>% select(id_uc, RENDA_TOTAL),
    by = "id_uc"
  )

log_1300301_renda <- dados_1300301_renda %>%
  dplyr::mutate(
    log_renda = log(RENDA_TOTAL),
    log_gastos = log(gasto_pet_mensal)
  ) %>%
  filter(is.finite(log_renda), is.finite(log_gastos))

modelo4 <- lm(log_gastos ~ log_renda, data = log_1300301_renda)

summary(modelo4)
gqtest(modelo4)
bptest(modelo4)


# ============================================================
# MODELO 5 - CÓDIGO 1300401
# ============================================================

dados_1300401 <- dados_ordenados2 %>%
  filter(V9001 == 1300401)

dados_1300401_renda <- dados_1300401 %>%
  inner_join(
    base_final_PR %>% select(id_uc, RENDA_TOTAL),
    by = "id_uc"
  )

log_1300401_renda <- dados_1300401_renda %>%
  dplyr::mutate(
    log_renda = log(RENDA_TOTAL),
    log_gastos = log(gasto_pet_mensal)
  ) %>%
  filter(is.finite(log_renda), is.finite(log_gastos))

modelo5 <- lm(log_gastos ~ log_renda, data = log_1300401_renda)

summary(modelo5)
gqtest(modelo5)
bptest(modelo5)


# ============================================================
# MODELO 6 - CÓDIGO 1300501
# ============================================================

dados_1300501 <- dados_ordenados2 %>%
  filter(V9001 == 1300501)

# Apenas 1 registro: regressão não estimável.
nrow(dados_1300501)


# ============================================================
# MODELO 7 - CÓDIGO 1300601
# ============================================================

dados_1300601 <- dados_ordenados2 %>%
  filter(V9001 == 1300601)

dados_1300601_renda <- dados_1300601 %>%
  inner_join(
    base_final_PR %>% select(id_uc, RENDA_TOTAL),
    by = "id_uc"
  )

log_1300601_renda <- dados_1300601_renda %>%
  dplyr::mutate(
    log_renda = log(RENDA_TOTAL),
    log_gastos = log(gasto_pet_mensal)
  ) %>%
  filter(is.finite(log_renda), is.finite(log_gastos))

modelo7 <- lm(log_gastos ~ log_renda, data = log_1300601_renda)

summary(modelo7)
gqtest(modelo7)
bptest(modelo7)


# ============================================================
# MODELO 8 - CÓDIGO 1300701
# ============================================================

dados_1300701 <- dados_ordenados2 %>%
  filter(V9001 == 1300701)

dados_1300701_renda <- dados_1300701 %>%
  inner_join(
    base_final_PR %>% select(id_uc, RENDA_TOTAL),
    by = "id_uc"
  )

log_1300701_renda <- dados_1300701_renda %>%
  dplyr::mutate(
    log_renda = log(RENDA_TOTAL),
    log_gastos = log(gasto_pet_mensal)
  ) %>%
  filter(is.finite(log_renda), is.finite(log_gastos))

modelo8 <- lm(log_gastos ~ log_renda, data = log_1300701_renda)

summary(modelo8)
gqtest(modelo8)
bptest(modelo8)


# ============================================================
# MODELO 9 - CÓDIGO 1300707
# ============================================================

dados_1300707 <- dados_ordenados2 %>%
  filter(V9001 == 1300707)

# Apenas 1 registro: regressão não estimável.
nrow(dados_1300707)


# ============================================================
# MODELO 10 - CÓDIGO 8700102
# ============================================================

dados_8700102 <- dados_ordenados2 %>%
  filter(V9001 == 8700102)

dados_8700102_renda <- dados_8700102 %>%
  inner_join(
    base_final_PR %>% select(id_uc, RENDA_TOTAL),
    by = "id_uc"
  )

log_8700102_renda <- dados_8700102_renda %>%
  dplyr::mutate(
    log_renda = log(RENDA_TOTAL),
    log_gastos = log(gasto_pet_mensal)
  ) %>%
  filter(is.finite(log_renda), is.finite(log_gastos))

modelo10 <- lm(log_gastos ~ log_renda, data = log_8700102_renda)

summary(modelo10)
gqtest(modelo10)
bptest(modelo10)


# ============================================================
# MODELO 11 - CÓDIGO 8700104
# ============================================================

dados_8700104 <- dados_ordenados2 %>%
  filter(V9001 == 8700104)

dados_8700104_renda <- dados_8700104 %>%
  inner_join(
    base_final_PR %>% select(id_uc, RENDA_TOTAL),
    by = "id_uc"
  )

log_8700104_renda <- dados_8700104_renda %>%
  dplyr::mutate(
    log_renda = log(RENDA_TOTAL),
    log_gastos = log(gasto_pet_mensal)
  ) %>%
  filter(is.finite(log_renda), is.finite(log_gastos))

modelo11 <- lm(log_gastos ~ log_renda, data = log_8700104_renda)

summary(modelo11)
gqtest(modelo11)
bptest(modelo11)


# ============================================================
# MODELO 12 - CÓDIGO 8700202
# ============================================================

dados_8700202 <- dados_ordenados2 %>%
  filter(V9001 == 8700202)

dados_8700202_renda <- dados_8700202 %>%
  inner_join(
    base_final_PR %>% select(id_uc, RENDA_TOTAL),
    by = "id_uc"
  )

log_8700202_renda <- dados_8700202_renda %>%
  dplyr::mutate(
    log_renda = log(RENDA_TOTAL),
    log_gastos = log(gasto_pet_mensal)
  ) %>%
  filter(is.finite(log_renda), is.finite(log_gastos))

modelo12 <- lm(log_gastos ~ log_renda, data = log_8700202_renda)

summary(modelo12)
gqtest(modelo12)
bptest(modelo12)


# ============================================================
# MODELO 13 - CÓDIGO 8700204
# ============================================================

dados_8700204 <- dados_ordenados2 %>%
  filter(V9001 == 8700204)

dados_8700204_renda <- dados_8700204 %>%
  inner_join(
    base_final_PR %>% select(id_uc, RENDA_TOTAL),
    by = "id_uc"
  )

log_8700204_renda <- dados_8700204_renda %>%
  dplyr::mutate(
    log_renda = log(RENDA_TOTAL),
    log_gastos = log(gasto_pet_mensal)
  ) %>%
  filter(is.finite(log_renda), is.finite(log_gastos))

modelo13 <- lm(log_gastos ~ log_renda, data = log_8700204_renda)

summary(modelo13)
gqtest(modelo13)
bptest(modelo13)

# ============================================================
# 24. SALVAR OS RESULTADOS
# ============================================================

# Criar uma pasta para armazenar os resultados da pesquisa.

pasta_resultados <- file.path(
  pasta_dados,
  "Resultados_POF"
)

dir.create(
  pasta_resultados,
  recursive = TRUE,
  showWarnings = FALSE
)

# Salvar a base final da análise.

saveRDS(
  base_final_PR,
  file.path(pasta_resultados, "base_final_PR.rds")
)

# Salvar os objetos do ambiente R.

save.image(
  file.path(pasta_resultados, "analise_POF_nova.RData")
)

# Informar onde os resultados foram armazenados.

cat("Resultados salvos em:", pasta_resultados, "\n")
