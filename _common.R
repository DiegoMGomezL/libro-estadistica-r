# _common.R
# Configuración compartida por todos los capítulos del libro.
# Cada capítulo lo carga al inicio con: source("_common.R")

# Paquetes usados a lo largo del libro -----------------------------------
library(palmerpenguins)  # conjunto de datos
library(dplyr)           # manipulación de datos
library(ggplot2)         # gráficos

# Tema gráfico uniforme para todo el libro
theme_set(theme_minimal(base_size = 12))

# Datos limpios ----------------------------------------------------------
# A lo largo de TODO el libro trabajamos con los datos sin valores
# faltantes (NA), eliminados con na.omit(). El objeto se llama 'pinguinos'.
pinguinos <- na.omit(penguins)
