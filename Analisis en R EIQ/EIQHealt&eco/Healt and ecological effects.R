library(ggplot2)
library(reshape2)
library(dplyr)
attach(Analisis_by_factors)
EIQhealt <- select(Analisis_by_factors, Active_ingredients, Dermal_Toxicity, Chronic_Toxicidy, 
                   Reproductive_Development_effects, Teratogenic, Genotoxic, Carcinogenic, 
                   Endocrine_disruptor, Acetyl_cholinesterase_inhibitor, Neurotoxicant,
                   Other_chronic_effects)
EIQEcological <- select(Analisis_by_factors, Active_ingredients, ToxicityF, ToxicityBi, ToxicityBee, ToxicityBe)

#Health Risck

categorical_vars <- c("Dermal_Toxicity", "Chronic_Toxicidy", "Reproductive_Development_effects", 
                      "Teratogenic", "Genotoxic", "Carcinogenic", "Endocrine_disruptor", 
                      "Acetyl_cholinesterase_inhibitor", "Neurotoxicant", "Other_chronic_effects")

# Convertir las columnas a factores si no lo son
EIQhealt[categorical_vars] <- lapply(EIQhealt[categorical_vars], factor)

# Reestructurar los datos para facilitar el gráfico
library(reshape2)
data_long <- melt(EIQhealt, id.vars = "Active_ingredients", measure.vars = categorical_vars)

# Calcular las frecuencias relativas para cada nivel
freq_table <- data_long %>%
  group_by(variable, value) %>%
  summarise(Frequency = n()) %>%
  mutate(RelativeFreq = Frequency / sum(Frequency)) 

# Crear el gráfico de barras en escala de grises
ggplot(freq_table, aes(x = variable, y = RelativeFreq, fill = as.factor(value))) +
  geom_bar(stat = "identity", position = "dodge") +
  scale_fill_grey(start = 0.8, end = 0.2, name = "Levels") +
  labs(
       x = "Health Risk", y = "Relative frequency") +
  theme_minimal() +
  theme (
    axis.text.x = element_text(angle = 20, hjust = 1, vjust = 1, family = "Arial", size = 12),
    axis.text.y = element_text(family = "Arial", size = 12),
    axis.title.x = element_text(face = "bold", family = "Arial", size = 12),
    axis.title.y = element_text(face = "bold", family = "Arial", size = 12),
    legend.title = element_text(face = "bold", family = "Arial", size = 12),
    legend.text = element_text(family = "Arial", size = 12),
    plot.title = element_text(face = "bold", family = "Arial", size = 14, hjust = 0.5)
)
ggsave("EIQhealt_frecuencias_relativas.png", plot = p, dpi = 300, width = 10, height = 6, units = "in")
ggsave("my_plot.jpeg", dpi = 300, width = 10, height = 6)



#Ecological Risk

categorical_varsecol <- c("ToxicityF", "ToxicityBi", "ToxicityBee", "ToxicityBe")


# Cambiar niveles para las etiquetas de la leyenda
EIQEcological$ToxicityF <- factor(EIQEcological$ToxicityF, levels = c("1", "2", "3"), labels = c("Bajo", "Medio", "Alto"))
EIQEcological$ToxicityBi <- factor(EIQEcological$ToxicityBi, levels = c("1", "3", "5"), labels = c("Bajo", "Medio", "Alto"))
EIQEcological$ToxicityBee <- factor(EIQEcological$ToxicityBee, levels = c("1", "3", "5"), labels = c("Bajo", "Medio", "Alto"))
EIQEcological$ToxicityBe <- factor(EIQEcological$ToxicityBe, levels = c("1", "3", "5"), labels = c("Bajo", "Medio", "Alto"))
# Transformar los datos a formato largo
data_long <- melt(EIQEcological, id.vars = "Active_ingredients", measure.vars = categorical_varsecol)

# Calcular frecuencias relativas
freq_table <- data_long %>%
  group_by(variable, value) %>%
  summarise(Frequency = n(), .groups = "drop") %>%
  group_by(variable) %>%
  mutate(RelativeFreq = Frequency / sum(Frequency))

# Crear el gráfico
p <- ggplot(freq_table, aes(x = variable, y = RelativeFreq, fill = factor(value, levels = c("Bajo", "Medio", "Alto")))) +
  geom_bar(stat = "identity", position = "dodge") +
  scale_fill_grey(start = 0.8, end = 0.2, name = "Ecotoxicity") +
  scale_x_discrete(guide = guide_axis(n.dodge = 2)) + # Agrupar etiquetas en varias líneas
  labs(
    title = "",
    x = "Ecological Risk",
    y = "Relative Frequency"
  ) +
  theme_minimal() +
  theme(
    # Etiquetas del eje X ajustadas
    axis.text.x = element_text(hjust = 0.5, vjust = 1, family = "Arial", size = 12),
    # Formato Arial para eje Y
    axis.text.y = element_text(family = "Arial", size = 12),
    # Ejes en negrita
    axis.title.x = element_text(face = "bold", family = "Arial", size = 12),
    axis.title.y = element_text(face = "bold", family = "Arial", size = 12),
    # Leyenda en negrita
    legend.title = element_text(face = "bold", family = "Arial", size = 12),
    legend.text = element_text(family = "Arial", size = 12),
    # Título del gráfico
    plot.title = element_text(face = "bold", family = "Arial", size = 14, hjust = 0.5)
  )
p
# Guardar el gráfico en alta resolución (300 DPI)
ggsave("EIQEcological_frecuencias_relativas.jpeg", plot = p, dpi = 300, width = 10, height = 6, units = "in")
