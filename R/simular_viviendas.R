# Genera datos/viviendas.csv: datos SIMULADOS de viviendas (Unidad 4).
# El libro lee el .csv; este script queda para poder reproducirlo.
set.seed(2027)
n <- 60
superficie <- round(runif(n, 60, 300))
precio <- 25 + 1.9 * superficie + rnorm(n, 0, 30)
# Tres viviendas especiales, para mostrar cada situación
superficie[58] <- 430; precio[58] <- 850   # muy grande, con un precio acorde
superficie[59] <- 185; precio[59] <- 190   # problemas estructurales
superficie[60] <- 400; precio[60] <- 1090  # casa de lujo
viviendas <- data.frame(id = 1:n, superficie, precio = round(precio, 1))
write.csv(viviendas, "datos/viviendas.csv", row.names = FALSE)
