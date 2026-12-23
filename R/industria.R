#' Industria del Porfiriato: guía de las tablas
#'
#' Ocho tablas transcritas de fuentes industriales impresas entre 1880 y 1912,
#' verificadas contra los totales del impreso. Las que tienen `id` se unen con
#' [municipios] y con los temas del censo de 1900.
#'
#' @section Tablas:
#' Fábricas textiles: [fabricas_1879] (Busto, 1880) y [textiles_1911]
#' (Boletín de la Dirección General de Estadística, 1912).
#'
#' Distrito Federal: [negocios_df_1888] y [aperturas_df_1889] (Directorio
#' estadístico, 1890); [industria_df_1879] (Busto, 1880).
#'
#' Electricidad: [alumbrado_1900] y [plantas_1900] (Arizpe, 1900).
#'
#' Empresas: [capital_sociedades] (Noticia del movimiento de sociedades, 1911).
#' @section Cuidado:
#' En 14 estados, la lista de fábricas de algodón de 1888 de Fomento repite las
#' cifras de Busto (1879); por eso no se incluye como medición de 1888.
#' El Directorio de 1890 solo trae negocios del Distrito Federal.
#' Las erratas y huecos de cada fuente están en
#' `system.file("ERRATAS_INDUSTRIA.md", package = "porfiriato")`.
#' @name industria
NULL

#' Fábricas de tejidos de lana y algodón, 1879
#'
#' Cuadro de industria núm. 2 de Busto (1880): una fila por fábrica (97 filas;
#' «Hércules, Purísima y San Antonio», de Querétaro, cuenta como 3 en el total
#' impreso de 99 fábricas). Datos de 1877-1879.
#'
#' @format `data.frame` de 97 filas:
#' \describe{
#'   \item{n, fabrica, estado, propietario}{Orden en el impreso, nombre, estado y dueño.}
#'   \item{valor_maquinaria, valor_edificios, valor_total}{Valor en pesos.}
#'   \item{materia_prima, fuerza_motriz}{Algodón o lana; agua, vapor y caballos de fuerza, como en el impreso.}
#'   \item{husos, telares}{Número de husos y de telares.}
#'   \item{consumo_anual, costo_materia_prima}{Texto del impreso (quintales o arrobas y precio).}
#'   \item{operarios_h, operarios_m, operarios_n, operarios_total}{Hombres, mujeres y niños. Solo las fábricas 1 a 39: la página con las demás falta en el escaneo.}
#'   \item{jornal_diario}{Jornal como lo da el impreso.}
#'   \item{pabilo_kg_mes, hilaza_kg_mes, mantas_piezas_mes, estampados_piezas_mes, peso_mantas_kg, peso_estampados_kg}{Producción mensual.}
#'   \item{mercado, nota}{Mercado de venta y notas de transcripción.}
#' }
#' @source Emiliano Busto, *Estadística de la República Mexicana*, t. II (México, 1880), Cuadro de industria núm. 2.
#' @seealso [industria], [textiles_1911]
#' @examples
#' aggregate(husos ~ estado, data = fabricas_1879, FUN = sum)
"fabricas_1879"

#' Industria del Distrito Federal por giro, 1879
#'
#' Cuadro de industria núm. 1 de Busto (1880): 40 giros, 728 establecimientos.
#' Faltan en el escaneo dos páginas con capital circulante, producción y
#' operarios de 18 giros (columnas vacías y explicación en `nota`).
#'
#' @format `data.frame` de 40 filas: `giro`, `establecimientos`, `motores`,
#'   capital fijo (`cap_fijo_edificios`, `cap_fijo_maquinaria`, `cap_fijo_total`),
#'   capital circulante (`materias_primas_anual`, `jornales_anual`,
#'   `combustible_anual`, `cap_circulante_total`), `produccion_anual` (texto),
#'   operarios por sexo, `jornal_diario`, `valor_produccion` y `nota`.
#' @source Busto (1880), t. II, Cuadro de industria núm. 1.
#' @seealso [industria]
"industria_df_1879"

#' Hilados y tejidos de algodón por estado, 1911
#'
#' Una fila por estado y semestre de 1911 (22 estados × 2 semestres).
#'
#' @format `data.frame` de 44 filas:
#' \describe{
#'   \item{semestre, estado}{«ene-jun 1911» o «jul-dic 1911».}
#'   \item{f_tipo}{Fábricas por tipo (`f_hilados_tejidos`, `f_hilaza`, etc.); `f_en_actividad`, `f_paralizadas` y `f_total`.}
#'   \item{kg_algodon_consumido, piezas_tejidas_estampadas, kg_hilaza_producida, ventas_pesos}{Producción y ventas del semestre.}
#'   \item{husos, telares, maquinas}{Columnas `husos_`, `telares_` y `maq_estampe_` con sufijo `antiguos`, `modernos` o `total`, al final del semestre.}
#'   \item{operarios}{Número de operarios.}
#' }
#' @source *Boletín de la Dirección General de Estadística*, núm. 1 (México, 1912), pp. 52-53.
#' @seealso [industria], [fabricas_1879]
#' @examples
#' subset(textiles_1911, semestre == "jul-dic 1911", select = c(estado, husos_total, operarios))
"textiles_1911"

#' Negocios con patente federal en el Distrito Federal, 1888
#'
#' Una fila por giro con patente al 31 de diciembre de 1888: la Ciudad de México
#' y los distritos de Tacubaya, Guadalupe Hidalgo, Tlalpam y Xochimilco. Se une
#' con [municipios] por `id` (municipio de 1900).
#'
#' @format `data.frame` de 4,927 filas:
#' \describe{
#'   \item{distrito, municipio_1900, id, confianza}{Ubicación y enlace con el censo.}
#'   \item{lugar, direccion}{Pueblo o barrio y dirección como en el impreso.}
#'   \item{pag_impresa, pag_pdf, patente, fraccion}{Referencia al impreso y fracción de la tarifa.}
#'   \item{giro, sector}{Giro del impreso y sector asignado (industria, comercio, servicios, minería).}
#'   \item{nombre}{Dueño o razón social.}
#'   \item{contribucion_anual}{Pesos al año.}
#'   \item{clausuro_1889, observaciones}{Si cerró en enero-junio de 1889, y notas del impreso.}
#' }
#' @source *Primer directorio estadístico de la República Mexicana* (México: Agencia Mercantil, 1890), Sección de Comercio, pp. 136-246.
#' @seealso [aperturas_df_1889], [industria]
#' @examples
#' table(negocios_df_1888$municipio_1900, negocios_df_1888$sector)
"negocios_df_1888"

#' Aperturas de negocios en el Distrito Federal, enero-junio de 1889
#'
#' Mismo formato que [negocios_df_1888], más `mes_apertura_1889`.
#' @format `data.frame` de 652 filas.
#' @source Directorio estadístico (1890), S. de C. pp. 246-262 y Suplemento, pp. 3-5.
#' @seealso [negocios_df_1888]
"aperturas_df_1889"

#' Alumbrado público eléctrico por población, 1900
#'
#' Poblaciones con alumbrado público eléctrico a julio de 1900. `id` enlaza con
#' el municipio del censo cuando la población es su cabecera; las coordenadas de
#' Oaxaca, Celaya, Gómez Palacio y Ventanas son aproximadas, y Candelaria no se ubicó.
#'
#' @format `data.frame` de 56 filas: `poblacion`, `estado`, `id`, `latitud`,
#'   `longitud`, `ubicacion`, `anio_instalacion`, `lamparas_arco`, `lamparas_incandescentes`.
#' @source Ramón Arizpe, *Estadística de las aplicaciones de la electricidad en la República Mexicana* (México, 1900), pp. 95-97.
#' @seealso [plantas_1900]
"alumbrado_1900"

#' Instalaciones de transmisión de energía eléctrica, 1900
#'
#' @format `data.frame` de 19 filas: instalación, ubicación, fuerza generadora,
#'   motores, material eléctrico, voltaje, caballos disponibles, distancia en
#'   metros y página.
#' @source Arizpe (1900), pp. 132-133.
#' @seealso [alumbrado_1900]
"plantas_1900"

#' Capital registrado en sociedades, por año y moneda, 1886-1910
#'
#' Resúmenes del Registro Público de la Propiedad y del Comercio de la Ciudad de
#' México. Las cifras están en la moneda original; el resumen impreso usa estas
#' equivalencias: 1 dólar = 2.006 pesos, 1 libra = 9.762, 1 marco = 0.4785,
#' 1 franco = 0.387.
#'
#' @format `data.frame` en formato largo: `tipo` (mercantil o minera), `anio`,
#'   `moneda` y `capital`.
#' @source *Noticia del movimiento de sociedades mineras y mercantiles* (Secretaría de Fomento, 1911), pp. 291-292.
#' @seealso [industria]
"capital_sociedades"
