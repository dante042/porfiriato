#' Municipios del censo de 1900 con su geografía
#'
#' Una fila por unidad municipal (municipalidad, agencia municipal o, en el
#' Distrito Federal, la Ciudad de México) tal como aparece en el censo. La
#' geografía viene del maestro de coordenadas del proyecto (fuentes: base
#' original de 1900, Hopkins 1900, INEGI); la altitud, del catálogo AGEEML de
#' INEGI (2026) por clave geoestadística o la localidad más cercana a 3 km o
#' menos: es la altitud de la localidad moderna, una aproximación.
#'
#' @format `data.frame` de 1,876 filas:
#' \describe{
#'   \item{id}{Identificador único (`tomo:tabla:fila`), clave para unir con los temas.}
#'   \item{entidad, distrito, municipio}{Nombres. La grafía (mayúsculas o nombre propio con acentos) depende del tomo; cada distrito tiene una sola grafía dentro de su entidad. El nombre leído del impreso está en `etiqueta_impresa`.}
#'   \item{etiqueta_impresa}{Nombre como lo leyó el OCR del impreso.}
#'   \item{tomo}{PDF de INEGI de donde sale la población.}
#'   \item{tipo}{`municipio` o `unidad_impresa`.}
#'   \item{cvegeo}{Clave INEGI moderna (puede faltar o traer varias).}
#'   \item{latitud, longitud, fuente_coordenadas}{Coordenadas decimales y su fuente.}
#'   \item{altitud, fuente_altitud}{Metros sobre el nivel del mar y regla usada.}
#'   \item{poblacion_h, poblacion_m, poblacion_t}{Población de hecho, del cuadro de edades.}
#' }
#' @source Censo General de la República Mexicana, 1900 (escaneos de INEGI).
#' @seealso [temas_censo], [cartografia]
#' @examples
#' municipios |>
#'   subset(entidad == "Aguascalientes", select = c(id, municipio, poblacion_t))
"municipios"


#' Buscar códigos y etiquetas en las 633 categorías
#'
#' Filtra por tema antes de unir etiquetas. Un mismo código puede aparecer
#' en varias tablas.
#' @format Una fila por combinación de tema y categoría.
#' \describe{
#'   \item{tema, descripcion_tema}{Nombre de la tabla y su contenido.}
#'   \item{categoria, etiqueta}{Código para filtrar y texto para mostrar.}
#'   \item{es_total}{`si` marca totales o subtotales. Evita sumarlos con sus componentes.}
#' }
#' @examples
#' diccionario |>
#'   subset(tema == "ocupacion" & grepl("zapater", categoria))
#' @seealso [temas()], [ocupacion]
"diccionario"

#' Guía de las doce tablas municipales
#'
#' Empieza con [temas()] y busca los códigos en [diccionario].
#' Usa [censo_largo()] para filtrar filas y [censo_ancho()] para comparar columnas.
#' Une las tablas por `id` tras seleccionar una categoría y un sexo por unidad.
#'
#' @section Cobertura:
#' Faltan Tlaxcala y parte de Oaxaca. De Oaxaca solo se incluyen los nueve
#' distritos del tomo III. Una fila ausente puede indicar que el tomo omite
#' la columna o que se perdió la cifra. Un cero puede representar una casilla
#' en blanco. Consulta las erratas con
#' `system.file("ERRATAS.md", package = "porfiriato")`.
#' @section Temas:
#' Población y movilidad: [edades], [estado_civil], [residencia],
#' [lugar_nacimiento] y [nacionalidad].
#'
#' Educación, trabajo y vivienda: [instruccion], [profesores],
#' [ocupacion] y [habitaciones].
#'
#' Otros cuadros: [idioma], [cultos] y [defectos_fisicos].
#' @name temas_censo
NULL

#' Población por edad
#'
#' Los intervalos mezclan días, meses y años. Usa poblacion para la población de hecho.
#' @format 180,000 filas y 32 categorías. Una fila por unidad, categoría y sexo.
#' \describe{
#'   \item{id}{Clave de enlace con [municipios].}
#'   \item{categoria}{Código del [diccionario] para el tema `edades`.}
#'   \item{sexo}{`total` para el conjunto. Donde hay desglose, `hombres` y `mujeres`.}
#'   \item{valor}{Recuento de la categoría. Evita sumar el total y el desglose.}
#'   \item{confianza}{Calidad del enlace municipal (alta, media o baja).}
#' }
#' @source Dirección General de Estadística, Censo General de la República Mexicana de 1900, tomos digitalizados por INEGI.
#' @seealso [temas_censo], [censo_largo()], [censo_ancho()]
#' @examples
#' edades |>
#'   subset(categoria == "d1_10" & sexo == "total") |>
#'   head()
"edades"

#' Estado civil
#'
#' El cuadro incluye menores de edad. Define el universo antes de calcular proporciones.
#' @format 32,613 filas y 6 categorías. Una fila por unidad, categoría y sexo.
#' \describe{
#'   \item{id}{Clave de enlace con [municipios].}
#'   \item{categoria}{Código del [diccionario] para el tema `estado_civil`.}
#'   \item{sexo}{`total` para el conjunto. Donde hay desglose, `hombres` y `mujeres`.}
#'   \item{valor}{Recuento de la categoría. Evita sumar el total y el desglose.}
#'   \item{confianza}{Calidad del enlace municipal (alta, media o baja).}
#' }
#' @source Dirección General de Estadística, Censo General de la República Mexicana de 1900, tomos digitalizados por INEGI.
#' @seealso [temas_censo], [censo_largo()], [censo_ancho()]
#' @examples
#' estado_civil |>
#'   subset(categoria == "casados" & sexo == "total") |>
#'   head()
"estado_civil"

#' Lectura y escritura
#'
#' Distingue a quienes solo leen de quienes leen y escriben.
#' @format 30,822 filas y 6 categorías. Una fila por unidad, categoría y sexo.
#' \describe{
#'   \item{id}{Clave de enlace con [municipios].}
#'   \item{categoria}{Código del [diccionario] para el tema `instruccion`.}
#'   \item{sexo}{`total` para el conjunto. Donde hay desglose, `hombres` y `mujeres`.}
#'   \item{valor}{Recuento de la categoría. Evita sumar el total y el desglose.}
#'   \item{confianza}{Calidad del enlace municipal (alta, media o baja).}
#' }
#' @source Dirección General de Estadística, Censo General de la República Mexicana de 1900, tomos digitalizados por INEGI.
#' @seealso [temas_censo], [censo_largo()], [censo_ancho()]
#' @examples
#' instruccion |>
#'   subset(categoria == "lee_escribe" & sexo == "total") |>
#'   head()
"instruccion"

#' Idiomas y lenguas habladas
#'
#' Los subtotales de idiomas mexicanos y extranjeros agrupan varias lenguas.
#' @format 136,920 filas y 81 categorías. Una fila por unidad, categoría y sexo.
#' \describe{
#'   \item{id}{Clave de enlace con [municipios].}
#'   \item{categoria}{Código del [diccionario] para el tema `idioma`.}
#'   \item{sexo}{`total` para el conjunto. Donde hay desglose, `hombres` y `mujeres`.}
#'   \item{valor}{Recuento de la categoría. Evita sumar el total y el desglose.}
#'   \item{confianza}{Calidad del enlace municipal (alta, media o baja).}
#' }
#' @source Dirección General de Estadística, Censo General de la República Mexicana de 1900, tomos digitalizados por INEGI.
#' @seealso [temas_censo], [censo_largo()], [censo_ancho()]
#' @examples
#' idioma |>
#'   subset(categoria == "castellano" & sexo == "total") |>
#'   head()
"idioma"

#' Cultos y afiliación religiosa
#'
#' Consulta las erratas antes de reconstruir totales por culto.
#' @format 42,128 filas y 12 categorías. Una fila por unidad, categoría y sexo.
#' \describe{
#'   \item{id}{Clave de enlace con [municipios].}
#'   \item{categoria}{Código del [diccionario] para el tema `cultos`.}
#'   \item{sexo}{`total` para el conjunto. Donde hay desglose, `hombres` y `mujeres`.}
#'   \item{valor}{Recuento de la categoría. Evita sumar el total y el desglose.}
#'   \item{confianza}{Calidad del enlace municipal (alta, media o baja).}
#' }
#' @source Dirección General de Estadística, Censo General de la República Mexicana de 1900, tomos digitalizados por INEGI.
#' @seealso [temas_censo], [censo_largo()], [censo_ancho()]
#' @examples
#' cultos |>
#'   subset(categoria == "catolicos" & sexo == "total") |>
#'   head()
"cultos"

#' Lugar de nacimiento
#'
#' El código de la categoría indica el origen. La entidad de municipios indica dónde se censó a la persona.
#' @format 324,111 filas y 82 categorías. Una fila por unidad, categoría y sexo.
#' \describe{
#'   \item{id}{Clave de enlace con [municipios].}
#'   \item{categoria}{Código del [diccionario] para el tema `lugar_nacimiento`.}
#'   \item{sexo}{`total` para el conjunto. Donde hay desglose, `hombres` y `mujeres`.}
#'   \item{valor}{Recuento de la categoría. Evita sumar el total y el desglose.}
#'   \item{confianza}{Calidad del enlace municipal (alta, media o baja).}
#' }
#' @source Dirección General de Estadística, Censo General de la República Mexicana de 1900, tomos digitalizados por INEGI.
#' @seealso [temas_censo], [censo_largo()], [censo_ancho()]
#' @examples
#' lugar_nacimiento |>
#'   subset(categoria == "aguascalientes" & sexo == "total") |>
#'   head()
"lugar_nacimiento"

#' Nacionalidad
#'
#' Hay enlaces de confianza baja en Albino Zertuche y Sauceda.
#' @format 174,091 filas y 174 categorías. Una fila por unidad, categoría y sexo.
#' \describe{
#'   \item{id}{Clave de enlace con [municipios].}
#'   \item{categoria}{Código del [diccionario] para el tema `nacionalidad`.}
#'   \item{sexo}{`total` para el conjunto. Donde hay desglose, `hombres` y `mujeres`.}
#'   \item{valor}{Recuento de la categoría. Evita sumar el total y el desglose.}
#'   \item{confianza}{Calidad del enlace municipal (alta, media o baja).}
#' }
#' @source Dirección General de Estadística, Censo General de la República Mexicana de 1900, tomos digitalizados por INEGI.
#' @seealso [temas_censo], [censo_largo()], [censo_ancho()]
#' @examples
#' nacionalidad |>
#'   subset(categoria == "alemana" & sexo == "total") |>
#'   head()
"nacionalidad"

#' Residencia y población transeúnte
#'
#' El cuadro distingue la residencia de un año o más.
#' @format 21,045 filas y 4 categorías. Una fila por unidad, categoría y sexo.
#' \describe{
#'   \item{id}{Clave de enlace con [municipios].}
#'   \item{categoria}{Código del [diccionario] para el tema `residencia`.}
#'   \item{sexo}{`total` para el conjunto. Donde hay desglose, `hombres` y `mujeres`.}
#'   \item{valor}{Recuento de la categoría. Evita sumar el total y el desglose.}
#'   \item{confianza}{Calidad del enlace municipal (alta, media o baja).}
#' }
#' @source Dirección General de Estadística, Censo General de la República Mexicana de 1900, tomos digitalizados por INEGI.
#' @seealso [temas_censo], [censo_largo()], [censo_ancho()]
#' @examples
#' residencia |>
#'   subset(categoria == "de_1_ano_o_mas" & sexo == "total") |>
#'   head()
"residencia"

#' Condiciones físicas y mentales según el censo
#'
#' Las etiquetas históricas pueden resultar ofensivas y carecen de equivalencia clínica actual.
#' @format 32,775 filas y 6 categorías. Una fila por unidad, categoría y sexo.
#' \describe{
#'   \item{id}{Clave de enlace con [municipios].}
#'   \item{categoria}{Código del [diccionario] para el tema `defectos_fisicos`.}
#'   \item{sexo}{`total` para el conjunto. Donde hay desglose, `hombres` y `mujeres`.}
#'   \item{valor}{Recuento de la categoría. Evita sumar el total y el desglose.}
#'   \item{confianza}{Calidad del enlace municipal (alta, media o baja).}
#' }
#' @source Dirección General de Estadística, Censo General de la República Mexicana de 1900, tomos digitalizados por INEGI.
#' @seealso [temas_censo], [censo_largo()], [censo_ancho()]
#' @examples
#' defectos_fisicos |>
#'   subset(categoria == "ceguera" & sexo == "total") |>
#'   head()
"defectos_fisicos"

#' Oficios y profesiones
#'
#' Hay 1,875 unidades con total de zapateros y 1,670 con desglose por sexo.
#' @format 442,598 filas y 171 categorías. Una fila por unidad, categoría y sexo.
#' \describe{
#'   \item{id}{Clave de enlace con [municipios].}
#'   \item{categoria}{Código del [diccionario] para el tema `ocupacion`.}
#'   \item{sexo}{`total` para el conjunto. Donde hay desglose, `hombres` y `mujeres`.}
#'   \item{valor}{Recuento de la categoría. Evita sumar el total y el desglose.}
#'   \item{confianza}{Calidad del enlace municipal (alta, media o baja).}
#' }
#' @source Dirección General de Estadística, Censo General de la República Mexicana de 1900, tomos digitalizados por INEGI.
#' @seealso [temas_censo], [censo_largo()], [censo_ancho()]
#' @examples
#' ocupacion |>
#'   subset(categoria == "zapateros" & sexo == "total") |>
#'   head()
"ocupacion"

#' Profesores, estudiantes y escolares
#'
#' El cuadro identifica personas. Evita interpretarlas como establecimientos.
#' @format 16,272 filas y 3 categorías. Una fila por unidad, categoría y sexo.
#' \describe{
#'   \item{id}{Clave de enlace con [municipios].}
#'   \item{categoria}{Código del [diccionario] para el tema `profesores`.}
#'   \item{sexo}{`total` para el conjunto. Donde hay desglose, `hombres` y `mujeres`.}
#'   \item{valor}{Recuento de la categoría. Evita sumar el total y el desglose.}
#'   \item{confianza}{Calidad del enlace municipal (alta, media o baja).}
#' }
#' @source Dirección General de Estadística, Censo General de la República Mexicana de 1900, tomos digitalizados por INEGI.
#' @seealso [temas_censo], [censo_largo()], [censo_ancho()]
#' @examples
#' profesores |>
#'   subset(categoria == "escolares" & sexo == "total") |>
#'   head()
"profesores"

#' Viviendas y otras edificaciones
#'
#' Solo figura en el tomo I, sin Oaxaca. Distingue inmuebles y personas. Usa sexo igual a total.
#' @format 39,659 filas y 56 categorías. Una fila por unidad, categoría y sexo.
#' \describe{
#'   \item{id}{Clave de enlace con [municipios].}
#'   \item{categoria}{Código del [diccionario] para el tema `habitaciones`.}
#'   \item{sexo}{`total` para el conjunto. Donde hay desglose, `hombres` y `mujeres`.}
#'   \item{valor}{Recuento de la categoría. Evita sumar el total y el desglose.}
#'   \item{confianza}{Calidad del enlace municipal (alta, media o baja).}
#' }
#' @source Dirección General de Estadística, Censo General de la República Mexicana de 1900, tomos digitalizados por INEGI.
#' @seealso [temas_censo], [censo_largo()], [censo_ancho()]
#' @examples
#' habitaciones |>
#'   subset(categoria == "casas_1_piso" & sexo == "total") |>
#'   head()
"habitaciones"

