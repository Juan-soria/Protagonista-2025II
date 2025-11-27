#DIAGRAMA DE CAJAS
#LIBRO UA 28 DE NOVIEMBRE 2025

install.packages("ggplot2")
install.packages("scales")

library(ggplot2)
library(scales)

head(chickwts) #visualiza los primeros 6 registros

tail(chickwts) #visualiza los últimos 6 registros

str(chickwts)

levels(chickwts$feed)

boxplot(chickwts$weight ~ chickwts$feed, col = "steelblue") # una forma de hacerlo

boxplot(weight ~ feed, data = chickwts, col = "lightgray")  # otra forma de generar el mismo gráfico


## Un forma de reordenar
## Ascendente
medianas <- reorder(chickwts$feed, chickwts$weight, median)
boxplot(chickwts$weight ~ medianas, las = 2, xlab = "", ylab = "")

## Descendente
medianas <- reorder(chickwts$feed, -chickwts$weight, median)
boxplot(chickwts$weight ~ medianas, las = 2, xlab = "", ylab = "")


#CAJAS PARA LIBROS UA
#DIAGRAMA DE CAJAS

install.packages("ggplot2")
install.packages("scales")

library(ggplot2)
library(scales)

library(readxl)
HABINV <- read_excel("HABINV.xlsx")
View(HABINV)


head(HABINV) 

tail(HABINV) 

str(HABINV)

names(HABINV)

summary(HABINV)

levels(HABINV$Factor)

boxplot(HABINV$HBGI ~ HABINV$FACTOR, col = "steelblue") # una forma de hacerlo
boxplot(HBGI ~ FACTOR, data = HABINV, col = "lightgray")  # otra forma de generar el mismo gráfico








#gráficos a colores
# Instalación de paquetes (solo la primera vez)
# install.packages("ggplot2")
# install.packages("readxl")
library(ggplot2)
library(readxl)

# Cargar datos
HABINV <- read_excel("HABINV.xlsx")

# Asegurar que el factor sea categórico
HABINV$FACTOR <- as.factor(HABINV$FACTOR)

# Paleta de colores personalizada (igual a la del gráfico que muestras)
colores <- c(
  "EBI"      = "#00D28A",
  "ECI"      = "#FF6A5C",
  "INF"    = "#9B00F5",
  "OGI"        = "#0073FF",
  "PICC"= "#1C6B32"
)

# Gráfico Boxplot con Leyenda
ggplot(HABINV, aes(x = FACTOR, y = HBGI, fill = FACTOR)) +
  geom_boxplot(outlier.shape = 16, outlier.alpha = 0.7) +
  scale_fill_manual(values = colores) +
  labs(
    title = "Habilidades de búsqueda y gestión de información",
    x = "Factores",
    y = "Puntuaciones",
    fill = "Dimensiones"
  ) +
  theme_minimal(base_size = 14) +
  theme(
    plot.title = element_text(hjust = 0.5, size = 18, face = "bold"),
    axis.text.x = element_text(angle = 20, hjust = 1),
    legend.title = element_text(size = 12),
    legend.text = element_text(size = 11)
  )

#PARA EL OTRO INSTRUMENTO

#gráficos a colores
# Instalación de paquetes (solo la primera vez)
# install.packages("ggplot2")
# install.packages("readxl")
library(ggplot2)
library(readxl)

library(readxl)
HABINV <- read_excel("HABINV.xlsx")
View(HABINV)
names(HABINV)

# Asegurar que el factor sea categórico
HABINV$FACTO <- as.factor(HABINV$FACTO)

# Paleta de colores personalizada (igual a la del gráfico que muestras)
colores <- c(
  "FPI"      = "#00D28A",
  "RLFT"      = "#FF6A5C",
  "DMCI"        = "#0073FF",
  "RAPPC"= "#1C6B32"
)

# Gráfico Boxplot con Leyenda
ggplot(HABINV, aes(x = FACTO, y = HMEI, fill = FACTO)) +
  geom_boxplot(outlier.shape = 16, outlier.alpha = 0.7) +
  scale_fill_manual(values = colores) +
  labs(
    title = "Habilidades Metodológicas en Investigación",
    x = "Factores",
    y = "Puntuaciones",
    fill = "Dimensiones"
  ) +
  theme_minimal(base_size = 14) +
  theme(
    plot.title = element_text(hjust = 0.5, size = 18, face = "bold"),
    axis.text.x = element_text(angle = 20, hjust = 1),
    legend.title = element_text(size = 12),
    legend.text = element_text(size = 11)
  )
