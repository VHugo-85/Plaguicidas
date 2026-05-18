install.packages("kableExtra")
install.packages("dplyr")
install.packages("dplyr", dependencies = TRUE)
install.packages("kableExtra",  dependencies = TRUE)
install.packages("ggplot2")
install.packages("tidyr")
install.packages("dplyr")

library(ggplot2)
library(tidyr)
library(dplyr)

library(kableExtra)
library(dplyr)
if (!requireNamespace("kableExtra", quietly = TRUE)) {  
  install.packages("kableExtra")  
}  
if (!requireNamespace("dplyr", quietly = TRUE)) {  
  install.packages("dplyr")  
  
  install.packages("vcd")
  library("vcd")
}  

colnames(Analisis_by_factors)
attach(Analisis_by_factors)
EIQhealt <- select(Analisis_by_factors, "Active ingredients",  "Dermal Toxicity", "Chronic Toxicidy", "Reproductive/Development effects",  
                   "Teratogenic", "Genotoxic", "Carcinogenic", "Endocrine disruptor", 
                   "Acetyl cholinesterase inhibitor", "Neurotoxicant", "Other chronic effects")
EIQecological <- select(Analisis_by_factors, "Active ingredients", "ToxicityF", "ToxicityBi",
                           "ToxicityBee", "ToxicityBe")
EIQrate <- select(Analisis_by_factors, `Active ingredients`, `Cas Number`,`Farm worker`, Consumer, Ecology, EIQ, `EIQ Feild use rate` )


# Tabla HTML con nombre EIQhtml  
EIQhtml <- Analisis_by_factors %>%  
  kbl() %>%  
  kable_paper(full_width = FALSE, html_font = "Arial")  


#Aplicar colores
aplicar_colores <- function(tabla, df, columns, regla_col26 = NULL) {
  for (col in columns) {
    if (!is.null(regla_col26) && col == 26) {
      # Lógica específica para la columna 26
      tabla <- tabla %>%
        column_spec(col,
                    background = case_when(
                      df[, col] == 1 ~ "green",
                      df[, col] == 2 ~ "yellow",
                      df[, col] == 3 ~ "red",
                      TRUE ~ "transparent"
                    ))
    } else {
      
# Lógica general para otras columnas
      tabla <- tabla %>%
        column_spec(col,
                    background = case_when(
                      df[, col] == 1 ~ "green",
                      df[, col] == 3 ~ "yellow",
                      df[, col] == 5 ~ "red",
                      TRUE ~ "transparent"
                    ))
    }
  }
  return(tabla)
}

# Colores a columnas 7 a 16
EIQhtml <- aplicar_colores(EIQhtml, Analisis_by_factors, 7:16)

# Colores a columnas 21 a 25 (excluyendo la 26)
EIQhtml <- aplicar_colores(EIQhtml, Analisis_by_factors, 21:25)

# Colores a la columna 26 con su regla específica
EIQhtml <- aplicar_colores(EIQhtml, Analisis_by_factors, 26, regla_col26 = TRUE)

# Colores a columnas 28, 30 y 32
EIQhtml <- aplicar_colores(EIQhtml, Analisis_by_factors, c(28, 30, 32))

# Estilo CSS para el encabezado y la primera columna
EIQhtml <- EIQhtml %>%
  row_spec(0, background = "lightgrey", bold = TRUE) %>%
  column_spec(1, border_right = TRUE)  # Bordes a la primera columna

# CSS para el encabezado y la primera columna
EIQhtml <- EIQhtml %>%
  kable_styling("striped") %>%
  row_spec(0, extra_css = "position: sticky; top: 0; left: 0; z-index: 10;") %>%  # Encabezado fijo
  column_spec(1, extra_css = "position: sticky; left: 0; background-color: lightgrey; z-index: 9;")  # Primera columna fija

# Mostrar la tabla
EIQhtml


colnames(EIQhealt) <- trimws(colnames(EIQhealt))
