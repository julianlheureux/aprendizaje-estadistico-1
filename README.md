# Aprendizaje Estadístico 1

Libro de la asignatura Aprendizaje Estadístico 1 del Ciclo de Formación Técnica en Estadística y Ciencia de Datos (FCEyE, UNR). Está hecho con [Quarto](https://quarto.org/) y toma el diseño de [Programación 1](https://github.com/ee-unr/programacion-1).

## Cómo compilarlo

1. Instalar R 4.5.3, RStudio y Quarto. Para el PDF también hace falta LaTeX: `quarto install tinytex`.
2. Clonar el repositorio en una carpeta con ruta corta (por ejemplo, `C:/libros/`). Con rutas muy largas, Windows puede fallar.
3. Abrir `aprendizaje-estadistico-1.Rproj` y, la primera vez, ejecutar `renv::restore()`.
4. En la terminal: `quarto preview` para ver el libro mientras se edita, o `quarto render` para generar la web y el PDF en `_book/`.

## Organización

| Carpeta o archivo | Contenido |
|:--|:--|
| `_quarto.yml` | Configuración y orden de los capítulos |
| `capitulos/` | Un `.qmd` por capítulo. El primer número es la unidad |
| `datos/` | Bases de datos que usan los ejemplos |
| `R/estilo.R` | Colores y estilo de los gráficos |
| `estilo/` | Diseño de la web y del PDF |

## Qué no va en este repositorio

Soluciones de las prácticas, parciales, finales, notas y listas de estudiantes. Git conserva el historial: lo que se sube una vez queda accesible aunque después se borre.

## Licencia

[CC BY 4.0](LICENSE).
