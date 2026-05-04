##### Bugs from Space
## Started on: May 4th, 2026
setwd('bugs-from-space/')

# Sampling ####

## Checking plots metadata ####


## Map of Plots ####
require(tidyverse)
require(rnaturalea  )

plots <- read_csv('data/bfs_files/bfs_plots.csv')
world <- ne_countries(scale = "medium", returnclass = "sf")

ggplot(data = world) +
  geom_sf(fill= "ghostwhite", size = 0.1)+
  geom_point(data = plots, aes(x = Long,y = Lat),
             size = 2,alpha=0.8,color='brown')+
  theme_bw()+
  theme(panel.grid.major = element_line(color = gray(.9),linetype = "dashed", linewidth = 0),
        panel.background = element_rect(fill = "aliceblue"),
        axis.title = element_blank(),
        axis.ticks = element_blank(),
        axis.text = element_blank())+
  coord_sf(xlim=c(min(plots$Long)-1,max(plots$Long)+1),ylim=c(min(plots$Lat)-1,max(plots$Lat)+1))
  
