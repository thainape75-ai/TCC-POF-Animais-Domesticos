# ATUALIZAÇÃO MONETÁRIA - POF 2017-2018
# Janeiro de 2018 a outubro de 2026

local({
  
  # 1. Obter o IPCA
  
  if (!requireNamespace("jsonlite", quietly = TRUE)) {
    install.packages("jsonlite")
  }
  
  ipca <- jsonlite::fromJSON(
    paste0(
      "https://api.bcb.gov.br/dados/serie/",
      "bcdata.sgs.433/dados?formato=json",
      "&dataInicial=01/02/2018",
      "&dataFinal=31/10/2026"
    )
  )
  
  # 2. Calcular o fator de atualização
  
  taxas <- as.numeric(ipca$valor)
  datas <- format(as.Date(ipca$data, "%d/%m/%Y"), "%Y-%m")
  
  meses <- format(seq(as.Date("2018-02-01"),
                      as.Date("2026-10-01"),
                      by = "month"), "%Y-%m")
  
  if (anyNA(taxas) || anyNA(datas) ||
      anyDuplicated(datas) || !setequal(datas, meses)) {
    stop("IPCA incompleto. Meses ausentes: ",
         paste(setdiff(meses, datas), collapse = ", "))
  }
  
  fator <- prod(1 + taxas / 100)
  
  # 3. Função para atualizar os valores
  
  corrigir <- function(tabela) {
    tabela$Valor_2026 <- round(tabela$Valor_2018 * fator, 2)
    tabela
  }
  
  # 4. Limites das categorias de renda
  
  limites <- corrigir(data.frame(
    Salarios_minimos = c(3, 5, 7, 10, 15),
    Valor_2018 = c(2862, 4770, 6678, 9540, 14310)
  ))
  
  # 5. Despesas médias por categoria
  
  categorias <- corrigir(data.frame(
    Categoria = 1:6,
    Valor_2018 = c(32.8, 43.9, 48.2, 50.3, 103, 131)
  ))
  
  # 6. Despesas médias por código
  
  despesas <- corrigir(data.frame(
    V9001 = c(1300201, 1300207, 1300208,
              1300301, 1300401, 1300501,
              1300601, 1300701, 1300707,
              8700102, 8700104, 8700202, 8700204),
    Valor_2018 = c(24.1, 0.517, 46.7,
                   49.2, 26.9, 6.93,
                   12.4, 11.8, 14,
                   146, 135, 55.3, 57.7)
  ))
  
  # 7. Resultados gerais
  
  geral <- corrigir(data.frame(
    Indicador = c("Renda média geral",
                  "Renda mediana geral",
                  "Renda média das UCs com despesas",
                  "Renda mediana das UCs com despesas",
                  "Despesa média mensal",
                  "Despesa mediana mensal"),
    Valor_2018 = c(5206.86, 3496.38,
                   6442.10, 4293.30,
                   54.6360, 14.0658)
  ))
  
  # 8. Apresentar os resultados
  
  cat("Fator de atualização:", fator, "\n")
  cat("IPCA acumulado:", (fator - 1) * 100, "%\n")
  
  print(limites)
  print(categorias)
  print(despesas)
  print(geral)
  
  # 9. Salvar os resultados
  
  # Definir a pasta para armazenamento dos resultados.
  
  pasta <- file.path(
    getwd(),
    "Resultados_Atualizacao_IPCA"
  )
  
  dir.create(
    pasta,
    recursive = TRUE,
    showWarnings = FALSE
  )
  
  # Salvar os resultados em arquivos CSV.
  
  write.csv2(limites, file.path(pasta, "Limites.csv"), row.names = FALSE)
  write.csv2(categorias, file.path(pasta, "Categorias.csv"), row.names = FALSE)
  write.csv2(despesas, file.path(pasta, "Despesas.csv"), row.names = FALSE)
  write.csv2(geral, file.path(pasta, "Resultados_gerais.csv"), row.names = FALSE)
  write.csv2(ipca, file.path(pasta, "IPCA_mensal.csv"), row.names = FALSE)
  
  cat("Arquivos salvos em:", pasta, "\n")
  
})
