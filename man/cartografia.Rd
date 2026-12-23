\name{cartografia}
\alias{cartografia}
\title{Consultar las seis capas cartográficas del censo}
\description{El GeoPackage se puede abrir en QGIS o leer desde R con \pkg{sf}. Las capas están en WGS 84.}
\details{
\describe{
  \item{\code{censo_1900}}{Puntos de \code{municipios} con coordenadas, enlazables por \code{id}.}
  \item{\code{estados_1885}}{Geometría y nombres de la capa de trabajo «Estados 1885 con información», con topología reparada. Los nombres pueden ser modernos. Chiapas incluye el Desierto de los Lacandones (ver abajo).}
  \item{\code{distritos}}{338 distritos digitalizados de los mapas de García Cubas (campos \code{distrito}, \code{estado}, \code{nota}). Chilón (Chiapas) incluye el Desierto de los Lacandones.}
  \item{\code{desierto_lacandones}}{Fragmento de Chiapas (~9,900 km², Selva Lacandona) que la obra de García Cubas no incluía. Se obtuvo como diferencia entre el límite estatal de INEGI (Marco Geoestadístico 2020) y los distritos digitalizados, y se anexó a Chilón. No tenía cabeceras ni población censada en 1900.}
  \item{\code{educacion_gis}}{Puntos y atributos de «Info porfiriato», con los nombres de campos de origen.}
  \item{\code{localidades_gis}}{Puntos del archivo de trabajo «Censo 1900 con intendencias, partidos y coordenadas en decimal».}
}
Las capas de trabajo conservan su propio universo y carecen de un enlace validado con el maestro actual.
}
\examples{
archivo <- system.file("gis", "porfiriato.gpkg", package = "porfiriato")
if (requireNamespace("sf", quietly = TRUE)) {
  sf::st_layers(archivo)
  puntos <- sf::st_read(archivo, layer = "censo_1900", quiet = TRUE)
}
}
