# Funciones para las autoevaluaciones. En la web se usan las del paquete
# webexercises, sin cambios. En el PDF, las opciones de mcq() y los espacios de
# fitb() se escriben en la misma línea, para que no se desarmen las listas.

library(webexercises)

if (knitr::is_latex_output()) {
  hueco <- "\\_\\_\\_\\_"
  mcq <- function(opts) {
    paste0(hueco, " (", paste(opts, collapse = " / "), ")^[", opts[["answer"]], "]")
  }
  fitb <- function(answer, ...) {
    # Si hay varias escrituras válidas (7.5 y 7,5), se muestra la que tiene coma
    r <- as.character(unlist(answer))
    r <- c(r[grepl(",", r)], r)[1]
    paste0(hueco, "^[", r, "]")
  }
}
