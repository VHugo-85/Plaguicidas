# Libraries
library(tidyverse)
library(hrbrthemes)
library(kableExtra)
options(knitr.table.format = "html")
library(viridis)

# Load dataset from github
setwd("C:/Users/LAB. ENTOMOLOGICO/Desktop")
data <- read.table("preharvest_period.csv", header=TRUE, sep=",")

# Order data
tmp <- data %>%
  filter(!is.na(Difference)) %>%
  arrange(desc(Difference)) %>%
  mutate(ProductsTM=factor(ProductsTM))

# Set a number of 'empty bar'
empty_bar=0

# Add lines to the initial tmpset
to_add = matrix(NA, empty_bar, ncol(tmp))
colnames(to_add) = colnames(tmp)
tmp=rbind(tmp, to_add)
tmp$id=seq(1, nrow(tmp))

# Get the name and the y position of each label
label_tmp=tmp
number_of_bar=nrow(label_tmp)
angle= 90 - 360 * (label_tmp$id-0.5) /number_of_bar     # I substract 0.5 because the letter must have the angle of the center of the bars. Not extreme right(1) or extreme left (0)
label_tmp$hjust<-ifelse( angle < -90, 1, 0)
label_tmp$angle<-ifelse(angle < -90, angle+180, angle)
label_tmp$ProductsTM <- gsub("Kung fu", "KF", label_tmp$ProductsTM)
label_tmp$ProductsTM <- paste(label_tmp$ProductsTM, " (", label_tmp$Difference,")", sep="")

# Make the plot
ggplot(tmp, aes(x=as.factor(id), y=Difference)) +       # Note that id is a factor. If x is numeric, there is some space between the first bar
  geom_bar(stat="identity", fill=alpha("#030303",0.8)) +
  ylim(-300,300) +
  theme_minimal() +
  theme(
    axis.text = element_blank(),
    axis.title = element_blank(),
    panel.grid = element_blank(),
    plot.margin = unit(rep(-1,4), "cm") 
  ) +
  coord_polar(start = 0) + 
  geom_text(data=label_tmp, aes(x=id, y=Difference+30, label=ProductsTM ), color="black", fontface="bold",alpha=0.8, size=2.5, angle= label_tmp$angle, hjust=label_tmp$hjust, inherit.aes = FALSE ) +
  geom_text( aes(x=24, y=8000, label="Preharvest Period"), color="black", inherit.aes = FALSE)
