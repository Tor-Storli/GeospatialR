#install.packages(c("sf", "mapview", "mapedit", "units"))
#options(download.file.method = "wininet")
#install.packages(c("mapview", "mapedit"))


library(sf)
library(mapview)
library(mapedit)
library(units)
library(leaflet)

parcel <- st_read("Tax Parcels.geojson")
parcel
parcel_6455 <- st_transform(parcel, 6455)

mapview(parcel_6455)


# Area
area_sqft <- st_area(parcel_6455)
area_acres <- set_units(area_sqft, acre)

# Fence length (perimeter)
perimeter_ft <- st_length(parcel_6455)

area_sqft
area_acres
perimeter_ft

plot(parcel_6455["geometry"])

mapview(parcel, map.types = "Esri.WorldImagery")

# OR
parcel_6455 <- st_transform(parcel, 4326)   # leaflet requires WGS84

# Get centroid for zooming
ctr <- st_coordinates(st_centroid(parcel_6455))
leaflet() %>%
  addProviderTiles("Esri.WorldImagery") %>%
  addPolygons(data = parcel_6455,
              color = "yellow",
              weight = 3,
              fill = TRUE,
              fillOpacity = 0.3) %>%
  setView(
    lng = ctr[1],
    lat = ctr[2],
    zoom = 18   # <-- set zoom level here
  )

# Edit Map using map tools
fence_drawn <- editMap(mapview(parcel_6455))

