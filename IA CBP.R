library(conflicted)
library(tidyverse)
library(hrbrthemes)
library(kableExtra)
options(knitr.table.format = "html")
library(viridis)
library(dplyr)
library(magrittr)
dev.off()
device = "RStudioGD"
install.packages("readxl")
library(readxl)
library(ggplot2)
# Create dataset

Data=data.frame(Ingrediente activo = paste( "Mister", seq(1,60), sep=""),
  group=c( rep('A', 10), rep('B', 30), rep('C', 14), rep('D', 6)) ,
  value=sample( seq(10,100), 60, replace=T)
)


IA = IA %>% arrange(`Efecto_biocida`, `Frec_Abs`)

# Set a number of 'empty bar' to add at the end of each group
empty_bar=1
to_add = data.frame( matrix(NA, empty_bar*nlevels(IA$`Efecto_biocida`), ncol(IA)) )
colnames(to_add) = colnames(IA)
to_add$`Efecto_biocida`=rep(levels(IA$`Efecto_biocida`), each=empty_bar)
IA=rbind(IA, to_add)
IA=IA %>% arrange(`Efecto_biocida`)
IA$id=seq(1, nrow(IA))

# Get the name and the y position of each label
label_IA=IA
number_of_bar=nrow(label_IA)
angle= 90 - 360 * (label_IA$id-0.5) /number_of_bar     # I substract 0.5 because the letter must have the angle of the center of the bars. Not extreme right(1) or extreme left (0)
label_IA$hjust<-ifelse( angle < -90, 1, 0)
label_IA$angle<-ifelse(angle < -90, angle+180, angle)

# prepare a data frame for base lines
base_IA=IA %>% 
  group_by(`Efecto_biocida`) %>% 
  summarize(start=min(id), end=max(id) - empty_bar) %>% 
  rowwise() %>% 
  mutate(title=mean(c(start, end)))

# prepare a data frame for grid (scales)
grid_IA = base_IA
grid_IA$end = grid_IA$end[ c( nrow(grid_IA), 1:nrow(grid_IA)-1)] + 1
grid_IA$start = grid_IA$start - 1
grid_IA=grid_IA[-1,]

# Make the plot
p = ggplot(IA, aes(x=as.factor(id), y=Frec_Abs, fill=Efecto_biocida)) +       # Note that id is a factor. If x is numeric, there is some space between the first bar
  
  geom_bar(aes(x=as.factor(id), y=Frec_Abs, fill=Efecto_biocida), stat="identity", alpha=0.5) +
  scale_fill_manual(values = c ("#030303", "#363636", "#696969", "#9C9C9C"))+
  
  # Add a val=100/75/50/25 lines. I do it at the beginning to make sur barplots are OVER it.
  geom_segment(data=grid_IA, aes(x = end, y = 80, xend = start, yend = 80), colour = "black", alpha=2, size=2 , inherit.aes = FALSE ) +
  geom_segment(data=grid_IA, aes(x = end, y = 60, xend = start, yend = 60), colour = "black", alpha=2, size=2 , inherit.aes = FALSE ) +
  geom_segment(data=grid_IA, aes(x = end, y = 40, xend = start, yend = 40), colour = "black", alpha=2, size=2 , inherit.aes = FALSE ) +
  geom_segment(data=grid_IA, aes(x = end, y = 20, xend = start, yend = 20), colour = "black", alpha=2, size=2 , inherit.aes = FALSE ) +
  
  # Add text showing the value of each 100/75/50/25 lines
  annotate("text", x = rep(max(IA$id),4), y = c(20, 40, 60, 80), label = c("20", "40", "60", "80") , color="black", size=3, angle=5, fontface="bold", hjust=1) +
  
  geom_bar(aes(x=as.factor(id), y=Frec_Abs, fill=Efecto_biocida), stat="identity", alpha=0.5) +
  ylim(-100,120) +
  theme_minimal(base_family = "Times New Roman") +
  theme(
    legend.position = "none",
    axis.text = element_blank(),
    axis.title = element_blank(),
    panel.grid = element_blank(),
    plot.margin = unit(rep(-1,4), "cm") 
  ) +
  coord_polar() + 
  geom_text(data=label_IA, aes(x=id, y=Frec_Abs+10, label=Ingrediente_activo, hjust=hjust), color="black", fontface="bold", alpha=0.8, size=2.5, angle= label_IA$angle, family = "Times New Roman", inherit.aes = FALSE ) +
  
  # Add base line information
  geom_segment(data=base_IA, aes(x = start, y = -5, xend = end, yend = -5), colour = "black", alpha=0.8, size=1 , inherit.aes = FALSE )  +
  geom_text(data=base_IA, aes(x = title, y = -18, label=Efecto_biocida), hjust=c(1,1,0,0), colour = "black", alpha=0.8, size=5, fontface="bold", family = "Times New Roman", inherit.aes = FALSE)
p
ggsave("C:/Users/LAB. ENTOMOLOGICO/OneDrive - Universidad Nacional Agraria/Articulos cientificos Repollo/Ariana/Tablas y gráficos/IA.png", plot = p, width = 6, height = 8, units = "in", dpi = 300)
