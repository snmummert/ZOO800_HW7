###############################
######   HW week 7   ##########
###  Sophia Mummert  ##########
##############################

#I am a first year PhD student without a dissertation,
#or even pilot data yet :/ Will be heading into the field
#for the first time this summer, though!

#For this homework assignment, I used existing data from 
#a publication I found that uses spatial point data in a similar
#way that I eventually will. Their project, "Sex-Biased Dispersal, 
#Reproductive Structure, and Relatedness in the White-Footed Tamarin
#(Oedipomidas leicopus)" had open access data in the form of a .xlsx,
#so I accessed this and tried my best to create spatial point map from 
#the long/lat data. 

#I checked with the corresponding graphic in the article, and mine definitely 
#looks different, but in the most important ways, it looks the same. 

#I worked alone this week (I was out of town until today, 10/19), so
#could not use a partner's data.

##Libraies I used: ##
library(sf)
library(ggplot2)
library(readxl)
library(ggspatial)
library(patchwork)

##my data##
data = read_excel("Data_information_84_adults.xlsx")
head(data)

##setting crs to 4326 was a chatgpt recommendation, and I learned about what
#the options are/meant
data.as.sf = st_as_sf(data, coords = c("Longitude", "Latitude"), crs = 4326)

##later, I had to change it to the other crs because of an issue with my map
data.as.sf = st_transform(data.as.sf, crs = 3857)

map = ggplot() + 
  annotation_map_tile(type = "osm") + #this background was the best I could do, because I couldn't get rnaturalearth to work for me
  geom_sf(data = data.as.sf, aes(color = ID), size = 2) +
  coord_sf(xlim = c(st_bbox(data.as.sf)$xmin - 50000, st_bbox(data.as.sf)$xmax + 50000),
           ylim = c(st_bbox(data.as.sf)$ymin - 50000, st_bbox(data.as.sf)$ymax + 50000),
           expand = FALSE) + #this coord_sf situation was the hardest part for me, which involved lots of playing around and eventually chatgpt
  theme_minimal() +
  labs() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1), #learned axis.text.x to rotate my longitude coordinates
    legend.position = "none" #the legend is way too big with 81 dif IDs
  )
map

#but I still need some sort of legend so I just inserted it as an annotation

final_dispersal_plot = map + 
  plot_annotation(
    title = "Colors indicate unique IDs"
  )


final_dispersal_plot


