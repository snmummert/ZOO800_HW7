install.packages("sf")
install.packages("rnaturalearthhires")
library(sf)
library(ggplot2)
library(readxl)
library(rnaturalearth)


data = read_excel("Data_information_84_adults.xlsx")
head(data)

data.as.sf = st_as_sf(data, coords = c("Longitude", "Latitude"), crs = 4326)

columbia = ne_states(country = "Colombia", returnclass = "sf")

map = ggplot() + 
  geom_sf(data = data.as.sf, color = "red", size = 1) +
  theme_minimal() +
  labs(x = "Long", y = "Lat")

map
