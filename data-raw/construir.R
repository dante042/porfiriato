# Convierte data-raw/csv/*.csv en data/*.rda.  Uso: Rscript data-raw/construir.R
leer <- function(n) utils::read.csv(file.path("data-raw", "csv", paste0(n, ".csv")),
                                    encoding = "UTF-8", stringsAsFactors = FALSE, na.strings = "")
municipios <- leer("municipios")
for (v in c("latitud", "longitud", "altitud", "poblacion_h", "poblacion_m", "poblacion_t"))
  municipios[[v]] <- as.numeric(municipios[[v]])
# 0.2.3: una sola grafía por distrito dentro de cada entidad (la que tiene acentos, si existe)
local({
  d <- trimws(municipios$distrito)
  clave <- paste(municipios$entidad, toupper(chartr("ÁÉÍÓÚÜáéíóúü", "AEIOUUaeiouu", d)))
  propia <- tapply(d, clave, function(x) {
    p <- x[grepl("[a-záéíóúüñ]", x)]
    if (length(p)) names(sort(table(p), decreasing = TRUE))[1] else x[1]
  })
  municipios$distrito <<- unname(propia[clave])
})
diccionario <- leer("diccionario")
diccionario$descripcion_tema[diccionario$tema == "lugar_nacimiento"] <-
  "Lugar de nacimiento (entidad federativa); para extranjeros, nación de procedencia"
temas <- c("edades", "estado_civil", "instruccion", "idioma", "cultos", "lugar_nacimiento",
           "nacionalidad", "residencia", "defectos_fisicos", "ocupacion", "profesores",
           "habitaciones")
dir.create("data", showWarnings = FALSE)
save(municipios, file = "data/municipios.rda", compress = "xz")
save(diccionario, file = "data/diccionario.rda", compress = "xz")
for (t in temas) {
  x <- leer(t)
  x$valor <- as.integer(x$valor)
  x$sexo <- factor(x$sexo, levels = c("hombres", "mujeres", "total"))
  x$confianza <- factor(x$confianza, levels = c("alta", "media", "baja"))
  assign(t, x)
  save(list = t, file = file.path("data", paste0(t, ".rda")), compress = "xz")
  cat(t, nrow(x), "\n")
}
