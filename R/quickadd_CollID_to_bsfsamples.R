setwd('bugs-from-space/')
library(tidyverse)

collections <- read_csv('data/bfs_files/bfs_collections.csv')
samples <- read_csv('data/bfs_files/bfs_samples.csv')

filtered_collection <- collections %>% filter(Expedition == 'SUM2025') %>% filter(Method == 'Beating') %>% select(CollectionID,PlotID)

samples %>%
  left_join(filtered_collection,by = 'PlotID') %>%
  mutate(CollectionID.x = CollectionID.y) %>%
  select(-CollectionID.y) %>%
  rename(CollectionID = 'CollectionID.x') %>% 
  # Adding size class info
  mutate(SizeClass = sapply(ShortID,FUN = function(x){
    vec <- str_split(x,'_')[[1]]
    return(tolower(vec[length(vec)]))
  })) %>%
  mutate(SizeClass = str_remove(SizeClass, "[ab]$")) %>%
  write_csv('data/metadata/bfs_samples.csv')