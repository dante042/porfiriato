# Ejecutar desde la raíz del paquete, después de preparar los CSV.
library(sf)

gis <- "../../Copy of data"
estados <- st_read(list.files(file.path(gis, "Emergencias"),
                              "^Estados 1885.*[.]shp$", full.names = TRUE), quiet = TRUE)
estados <- estados["NOMGEO"]
names(estados)[1] <- "nombre_capa"
# Reparación planar de los polígonos del archivo de trabajo.
estados <- st_transform(st_make_valid(st_transform(estados, 6372)), 4326)

# Desierto de los Lacandones (21-dic-2026, decisión del usuario): la obra de García Cubas
# no incluía este fragmento de Chiapas (~9,900 km², Selva Lacandona). Se toma como la
# diferencia entre el límite estatal de INEGI (Marco Geoestadístico 2020) y los distritos
# digitalizados (ver data-raw/gis/desierto_lacandones.gpkg) y se ANEXA al distrito de Chilón.
# No tenía cabeceras ni población censada en 1900.
lacandones <- st_read("data-raw/gis/desierto_lacandones.gpkg", quiet = TRUE)
con_lacandones <- function(capa, fila) {
  g <- st_union(st_make_valid(st_transform(capa[fila, ], 6372)), st_transform(lacandones, 6372))
  st_geometry(capa)[fila] <- st_transform(st_geometry(g), st_crs(capa))
  capa
}
estados <- con_lacandones(estados, which(estados$nombre_capa == "Chiapas"))

distritos <- st_read(file.path(gis, "mapas", "Polígonos", "Republica Mexicana - Distritos.shp"), quiet = TRUE)
distritos <- st_transform(st_make_valid(st_transform(distritos[c("Nombre", "Estado")], 6372)), 4326)
names(distritos)[1:2] <- c("distrito", "estado")
distritos$nota <- NA_character_
chilon <- which(distritos$estado == "Chiapas" & distritos$distrito == "Chilon")
distritos <- con_lacandones(distritos, chilon)
distritos$nota[chilon] <- "Incluye el Desierto de los Lacandones (~9,900 km²), añadido desde el límite de INEGI 2020; sin cabeceras en 1900"

educacion <- st_read(file.path(gis, "Emergencias", "Info porfiriato.shp"), quiet = TRUE)
historicas <- st_read(file.path(gis, "Intendencias y partidos",
  "Censo 1900 con intendencias, partidos y coordenadas en decimal.shp"), quiet = TRUE)
municipios <- read.csv("data-raw/csv/municipios.csv", encoding = "UTF-8",
                       colClasses = c(cvegeo = "character"))
coordenadas <- is.finite(municipios$latitud) & is.finite(municipios$longitud)
puntos <- st_as_sf(municipios[coordenadas, ], coords = c("longitud", "latitud"),
                   remove = FALSE, crs = 4326)

salida <- "inst/gis/porfiriato.gpkg"
dir.create(dirname(salida), recursive = TRUE, showWarnings = FALSE)
st_write(estados, salida, "estados_1885", delete_layer = TRUE, quiet = TRUE)
st_write(distritos, salida, "distritos", delete_layer = TRUE, quiet = TRUE)
st_write(lacandones, salida, "desierto_lacandones", delete_layer = TRUE, quiet = TRUE)
st_write(educacion, salida, "educacion_gis", delete_layer = TRUE, quiet = TRUE)
st_write(historicas, salida, "localidades_gis", delete_layer = TRUE, quiet = TRUE)
st_write(puntos, salida, "censo_1900", delete_layer = TRUE, quiet = TRUE)
