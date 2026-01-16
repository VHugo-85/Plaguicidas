# Libraries
library(tidyverse)
library(hrbrthemes)
library(kableExtra)
options(knitr.table.format = "html")
library(viridis)
library(magrittr)
library(dplyr)
install.packages("showtext")
library(showtext)
font_add("Times New Roman", regular = "C:/Windows/Fonts/times.ttf")
showtext_auto()

# Load dataset from github
data <- read.table("C:/Users/LAB. ENTOMOLOGICO/Desktop/Datos Jovanesly/Ingredients_Actives.csv", header=TRUE, sep=",")

# Order data
tmp <- data %>%
  filter(!is.na(Diferencia)) %>%
  arrange(desc(Diferencia)) %>%
  mutate(Ingrediente_activo = factor(Ingrediente_activo))

# Set a number of 'empty bar'
empty_bar = 0

# Add lines to the initial tmpset
to_add = matrix(NA, empty_bar, ncol(tmp))
colnames(to_add) = colnames(tmp)
tmp = rbind(tmp, to_add)
tmp$id = seq(1, nrow(tmp))

# Define color para barras positivas y negativas
tmp <- tmp %>%
  mutate(bar_color = ifelse(Diferencia > 0, "gris_claro", "negro"))

# Get the name and the y position of each label
label_tmp = tmp
number_of_bar = nrow(label_tmp)
angle = 90 - 360 * (label_tmp$id - 0.5) / number_of_bar
label_tmp$hjust <- ifelse(angle < -90, 1, 0)
label_tmp$angle <- ifelse(angle < -90, angle + 180, angle)
label_tmp$Ingrediente_activo <- gsub("Oxalato de hidrógeno de tiociclam", "OHT", label_tmp$Ingrediente_activo)
label_tmp$Ingrediente_activo <- paste(label_tmp$Ingrediente_activo, " (", label_tmp$Diferencia, ")", sep = "")

# Make the plot con colores específicos para cada barra
figura_3 <- ggplot(tmp, aes(x=as.factor(id), y=Diferencia, fill=bar_color)) +
  geom_bar(stat="identity", width=1, color = "white", show.legend=FALSE) +
  scale_fill_manual(values = c("gris_claro" = "#808080", "negro" = "#000000")) +
  ylim(-200, 200) +
  theme_minimal(base_size = 16, base_family = "Times New Roman") +
  theme(
    axis.text = element_blank(),
    axis.title = element_blank(),
    panel.grid = element_blank(),
    plot.margin = unit(rep(-1, 5,4), "cm")
  ) +
  coord_polar(start = 0) + 
  geom_text(data = label_tmp, 
            aes(x = id, y = Diferencia + 30, label = Ingrediente_activo, angle = label_tmp$angle, hjust = label_tmp$hjust), 
            family = "Times New Roman", color = "black", fontface = "bold", alpha = 0.8, size = 3.5, inherit.aes = FALSE) +
  geom_text(aes(x = 24, y = 8000, label = ""), color = "black", inherit.aes = FALSE)

ggsave("figura_3.png", plot = figura_3, width = 10, height = 10, units = "in", dpi = 300)
