# Configuración común de los capítulos. Se carga en un bloque oculto al inicio
# de cada uno, para que el código visible quede lo más simple posible.

suppressPackageStartupMessages({
  library(dplyr)
  library(ggplot2)
  library(patchwork)
})

# Usados por Quarto para enlazar las funciones a su documentación (code-link).
# Se nombran acá para que renv los registre.
invisible(c(requireNamespace("downlit"), requireNamespace("xml2")))

azul <- "#12355B"
celeste <- "#2E8BC0"
# Único color fuera de la gama: se reserva para destacar
naranja <- "#DD6E42"
gris <- "grey65"

theme_set(theme_minimal(base_size = 12) + theme(panel.grid.minor = element_blank()))
update_geom_defaults("point", list(colour = azul))
update_geom_defaults("smooth", list(colour = celeste, linewidth = 1.2))
update_geom_defaults("bar", list(fill = azul, colour = "white"))
update_geom_defaults("boxplot", list(fill = azul, colour = "black", alpha = 0.6))

# Números con coma decimal: num() para el texto, numm() dentro de fórmulas
num <- function(x, d = 2) formatC(x, format = "f", digits = d, decimal.mark = ",")
numm <- function(x, d = 2) gsub(",", "{,}", num(x, d), fixed = TRUE)
