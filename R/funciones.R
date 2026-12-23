#' Elegir un tema del censo
#'
#' Consulta [temas_censo] para ver la cobertura y [diccionario] para buscar categorías.
#' @examples
#' temas()
#' subset(diccionario, tema == "profesores")
#'
#' @return Vector de caracteres con los nombres de las tablas de temas.
#' @export
temas <- function() {
  c("edades", "estado_civil", "instruccion", "idioma", "cultos", "lugar_nacimiento",
    "nacionalidad", "residencia", "defectos_fisicos", "ocupacion", "profesores",
    "habitaciones")
}

obtener_tema <- function(tema) {
  tema <- match.arg(tema, temas())
  e <- new.env()
  utils::data(list = tema, package = "porfiriato", envir = e)
  e[[tema]]
}

#' Comparar categorías en columnas
#'
#' Selecciona un sexo y conserva las unidades con registros tras el filtro.
#' Una celda sin dato queda como `NA`. Para consultar la confianza usa [censo_largo()].
#'
#' @param tema Nombre del tema; ver [temas()].
#' @param sexo `"total"`, `"hombres"` o `"mujeres"`.
#' @param geografia Si es `TRUE`, agrega las columnas de [municipios].
#' @param solo_confianza_alta Si es `TRUE`, descarta los enlaces de confianza media o baja.
#' @return `data.frame` con una fila por municipio.
#' @examples
#' ec <- censo_ancho("estado_civil")
#' head(ec[, c("municipio", "entidad", "casados", "total_general", "poblacion_t")])
#' @export
censo_ancho <- function(tema, sexo = c("total", "hombres", "mujeres"), geografia = TRUE,
                        solo_confianza_alta = FALSE) {
  sexo <- match.arg(sexo)
  x <- obtener_tema(tema)
  x <- x[x$sexo == sexo, ]
  if (solo_confianza_alta) x <- x[x$confianza == "alta", ]
  w <- stats::reshape(x[, c("id", "categoria", "valor")], idvar = "id",
                      timevar = "categoria", direction = "wide")
  names(w) <- sub("^valor\\.", "", names(w))
  rownames(w) <- NULL
  if (geografia) {
    m <- get("municipios", envir = asNamespace("porfiriato"))
    w <- merge(m, w, by = "id", all.y = TRUE)
  }
  w
}

#' Filtrar observaciones por categoría y sexo
#'
#' Con `geografia = FALSE` se conservan las cinco columnas del tema.
#' El valor predeterminado añade nombres, población y coordenadas.
#' @examples
#' censo_largo("instruccion") |>
#'   subset(categoria == "lee_escribe" & sexo == "total",
#'          select = c(entidad, municipio, valor)) |>
#'   head()
#'
#' @inheritParams censo_ancho
#' @return `data.frame` largo: municipio, categoría, sexo, valor y columnas geográficas.
#' @export
censo_largo <- function(tema, geografia = TRUE) {
  x <- obtener_tema(tema)
  if (!geografia) return(x)
  m <- get("municipios", envir = asNamespace("porfiriato"))
  merge(m, x, by = "id", all.y = TRUE)
}
