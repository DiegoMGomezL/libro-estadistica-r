# Manejo de Datos para la Estadística con R y RStudio
### Esquema propuesto de la Tabla de Contenido
*(Todos los ejemplos y ejercicios se desarrollan con el conjunto de datos `palmerpenguins`)*

---

## Nota sobre la estructura

Este esquema integra los tres documentos guía (Descriptiva, Inferencial y Diseño Experimental) **eliminando los temas repetidos**. El libro avanza de forma progresiva: primero el software, luego la descripción de datos, después la inferencia y finalmente el diseño experimental. Cada tema repetido se ubica **una sola vez**, en el capítulo donde resulta más natural, y los capítulos posteriores lo retoman sin volver a explicarlo.

Según las instrucciones del proyecto, el bloque de **Diseño Experimental no repite pruebas de hipótesis**: se concentra en análisis multifactoriales, diseños clásicos, transformaciones y **regresión logística** (tema nuevo añadido).

---

## Capítulo 1 — Introducción a R y RStudio
1.1 ¿Qué es R? ¿Qué es RStudio? Instalación
1.2 La interfaz de RStudio (consola, script, environment, plots)
1.3 Scripts, directorio de trabajo y buenas prácticas
1.4 Paquetes: `install.packages()` y `library()` — instalación de `palmerpenguins`, `dplyr`, `ggplot2`, `gtsummary`
1.5 Objetos y tipos de datos en R (vectores, factores, data frames)
1.6 Presentación del conjunto de datos `palmerpenguins`: estructura, variables y `glimpse()`
1.7 Importación de datos (`read_excel`, `read.csv`) y manejo de datos faltantes (`na.omit`, `NA`)
1.8 Manipulación básica con `dplyr` (`filter`, `select`, `mutate`, `group_by`, `summarise`)

## Capítulo 2 — Conceptos fundamentales de los datos
2.1 Población y muestra; individuos, variables y matriz de datos
2.2 Tipos de variables: cuantitativas (continua / discreta) y cualitativas (nominal / ordinal)
2.3 Relaciones entre variables: asociación, independencia, dirección (positiva / negativa)
> *Consolida la repetición "tipos de variables / matriz de datos" presente en Descriptiva e Inferencial.*

## Capítulo 3 — Estadística descriptiva
3.1 Distribución de frecuencias: Xi, fi, Fi, fri, Fri
3.2 Regla de Sturges y construcción de la tabla de frecuencias
3.3 Representación gráfica: histograma y gráfico de barras (`ggplot2`)
3.4 Medidas de tendencia central: media, media ponderada, mediana, moda
3.5 Medidas de posición: cuartiles, percentiles y diagrama de caja (boxplot)
3.6 Medidas de dispersión: rango, varianza, desviación estándar, coeficiente de variación
3.7 Medidas de forma: sesgo (asimetría) y curtosis
3.8 Tablas resumen automáticas con `gtsummary` / `dplyr`
> *La desviación estándar (que en Diseño Experimental se repetía) se explica aquí una sola vez.*

## Capítulo 4 — Probabilidad y distribuciones
4.1 Conceptos de probabilidad: simple, eventos independientes y dependientes, condicional, Bayes
4.2 Distribución binomial (`dbinom`)
4.3 Distribución normal (`pnorm`, `qnorm`)
4.4 Teorema del Límite Central (TLC)
4.5 Evaluación de la normalidad: gráfico Q-Q y prueba de Shapiro-Wilk
> *El TLC y Shapiro-Wilk aparecían en Descriptiva, Inferencial y Diseño Experimental: aquí quedan unificados y los capítulos siguientes solo los aplican.*

## Capítulo 5 — Inferencia estadística: muestreo y estimación
5.1 Estudios observacionales vs. experimentos; correlación y causalidad; variables de confusión
5.2 Muestreo y fuentes de sesgo (conveniencia, no respuesta, voluntaria); métodos de muestreo
5.3 Cálculo del tamaño de la muestra
5.4 Distribuciones muestrales (distribución muestral de medias)
5.5 Intervalos de confianza: muestras grandes (Z) y muestras pequeñas (t-Student)
5.6 Diferencia de medias e intervalo de confianza para la diferencia
> *"Correlación vs. causalidad" se reunía en Inferencial y Diseño Experimental: se explica aquí.*

## Capítulo 6 — Pruebas de hipótesis
6.1 Lógica de la prueba: H₀ / H₁, valor p, nivel de significancia α, errores Tipo I y Tipo II
6.2 Verificación de supuestos: normalidad de residuos, homocedasticidad (Levene / Bartlett), independencia
6.3 Comparación de dos grupos: t-test (Welch) y Mann-Whitney (no paramétrica)
6.4 Comparación de 3+ grupos: ANOVA de una vía + post-hoc Tukey; Kruskal-Wallis + post-hoc Dunn
6.5 Variables cualitativas: Chi-cuadrado y prueba de Fisher (tablas de contingencia con `gtsummary`)
6.6 Correlación de Pearson y regresión lineal simple (`lm`)
> *Reúne todas las pruebas de hipótesis del libro en un solo lugar, para no repetirlas en Diseño Experimental.*

## Capítulo 7 — Diseño experimental
7.1 Método científico e importancia del diseño en investigación biológica
7.2 Principios fundamentales: aleatorización, replicación (técnica / biológica), control local
7.3 Conceptos clave: unidad experimental, factor, nivel, tratamiento, variable respuesta, error experimental
7.4 Diseños clásicos: completamente al azar (DCA), bloques completos al azar (DBCA), cuadrado latino (DCL)
7.5 **Análisis multifactorial**: ANOVA de dos vías y diseños factoriales (2², 2³) — efectos principales e interacciones
7.6 Transformaciones de datos: logarítmica, raíz cuadrada, recíproca, potencia y Box-Cox
7.7 Análisis de covarianza (ANCOVA)
7.8 **Regresión logística** (variable respuesta binaria) — *tema nuevo según instrucciones del proyecto*
> *No repite la prueba de hipótesis básica ni el ANOVA de una vía (ya vistos en el Cap. 6); aquí se extiende a varios factores, interacciones y modelos de respuesta categórica.*

---

## Resumen de temas repetidos consolidados

| Tema | Aparecía en | Se ubica una sola vez en |
|------|-------------|--------------------------|
| Tipos de variables / matriz de datos | Descriptiva, Inferencial | Cap. 2 |
| Desviación estándar / dispersión | Descriptiva, Diseño Exp. | Cap. 3 |
| TLC y distribución normal | Descriptiva, Inferencial, Diseño Exp. | Cap. 4 |
| Q-Q plot y Shapiro-Wilk (normalidad) | Descriptiva, Inferencial, Diseño Exp. | Cap. 4 (concepto) / Cap. 6 (supuesto) |
| Correlación vs. causalidad | Inferencial, Diseño Exp. | Cap. 5 |
| H₀/H₁, valor p, errores Tipo I/II | Inferencial, Diseño Exp. | Cap. 6 |
| ANOVA + Tukey / homocedasticidad | Inferencial, Diseño Exp. | Cap. 6 (una vía) → Cap. 7 (multifactorial) |

## Nota sobre los datos de ejemplo
Los documentos originales usaban `iris`, `chickwts` y datos de minería/biodiversidad. En el libro **todo se migra a `palmerpenguins`**, por ejemplo:
- Comparación de medias → `bill_length_mm` por `species` o por `sex`
- ANOVA / factorial → `body_mass_g` por `species` × `island`
- Chi-cuadrado → `species` × `island`
- Correlación / regresión → `flipper_length_mm` ~ `body_mass_g`
- Regresión logística → predecir `sex` a partir de medidas morfométricas
