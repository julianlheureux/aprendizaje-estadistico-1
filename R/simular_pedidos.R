# Genera datos/pedidos.csv: datos SIMULADOS de una app de delivery (Unidad 1).
# El libro lee el .csv; este script queda para poder reproducirlo.
set.seed(2027)
n <- 120
distancia <- round(runif(n, 200, 5000), -1)
repartidores <- rpois(n, 6) + 1
temperatura <- round(rnorm(n, 19, 6), 1)
lluvia <- sample(c("no", "si"), n, replace = TRUE, prob = c(0.75, 0.25))
trafico <- sample(c("bajo", "medio", "alto"), n, replace = TRUE, prob = c(0.35, 0.4, 0.25))
tiempo <- 14 + 0.006 * distancia - 0.6 * repartidores + 5 * (lluvia == "si") +
  c(bajo = 0, medio = 3, alto = 8)[trafico] + rnorm(n, 0, 3.5)
pedidos <- data.frame(tiempo = round(pmax(tiempo, 5)), distancia, repartidores,
                      temperatura, lluvia, trafico)
write.csv(pedidos, "datos/pedidos.csv", row.names = FALSE)
