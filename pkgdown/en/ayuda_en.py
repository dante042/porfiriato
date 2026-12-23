# Traducción al inglés de la ayuda (man/*.Rd) para el sitio pkgdown en inglés.
# Fuente única: los .Rd en español. Cada par (español, inglés) se aplica tal cual;
# si un texto en español ya no aparece, el script avisa con FALTA y sale con error.
# Uso (desde la raíz del paquete): python3 pkgdown/en/ayuda_en.py <carpeta_man_destino>
import glob, os, re, sys

COMUN = [
    ("Una fila por unidad, categoría y sexo.", "One row per unit, category and sex."),
    ("\\item{id}{Clave de enlace con \\link{municipios}.}", "\\item{id}{Key for joining with \\link{municipios}.}"),
    ("\\item{categoria}{Código del \\link{diccionario} para el tema", "\\item{categoria}{\\link{diccionario} code for the topic"),
    ("\\item{sexo}{\\code{total} para el conjunto. Donde hay desglose, \\code{hombres} y \\code{mujeres}.}",
     "\\item{sexo}{\\code{total} for everyone. Where the table breaks it down, \\code{hombres} (men) and \\code{mujeres} (women).}"),
    ("\\item{valor}{Recuento de la categoría. Evita sumar el total y el desglose.}",
     "\\item{valor}{Count for the category. Do not add the total to its breakdown.}"),
    ("\\item{confianza}{Calidad del enlace municipal (alta, media o baja).}",
     "\\item{confianza}{Quality of the municipal link (\\code{alta}, \\code{media} or \\code{baja}: high, medium or low).}"),
    ("Dirección General de Estadística, Censo General de la República Mexicana de 1900, tomos digitalizados por INEGI.",
     "Dirección General de Estadística, Censo General de la República Mexicana de 1900, volumes digitised by INEGI."),
    (" filas y ", " rows and "),
    (" categorías.", " categories."),
    ("\\code{data.frame} de ", "\\code{data.frame} with "),
]
# Números con coma de miles: «42,128 filas» -> «42,128 rows» (cubierto por " filas y ").

PROPIOS = {
"alumbrado_1900": [
    ("Alumbrado público eléctrico por población, 1900", "Electric street lighting by town, 1900"),
    ("56 filas:", "56 rows:"),
    ("(México, 1900), pp. 95-97.", "(Mexico City, 1900), pp. 95-97."),
    ("Poblaciones con alumbrado público eléctrico a julio de 1900. \\code{id} enlaza con\nel municipio del censo cuando la población es su cabecera; las coordenadas de\nOaxaca, Celaya, Gómez Palacio y Ventanas son aproximadas, y Candelaria no se ubicó.",
     "Towns with electric street lighting as of July 1900. \\code{id} links to the\ncensus municipality when the town is its seat; the coordinates of Oaxaca,\nCelaya, Gómez Palacio and Ventanas are approximate, and Candelaria could not be located."),
],
"aperturas_df_1889": [
    ("Aperturas de negocios en el Distrito Federal, enero-junio de 1889", "Business openings in the Federal District, January-June 1889"),
    ("652 filas.", "652 rows."),
    ("Directorio estadístico (1890), S. de C. pp. 246-262 y Suplemento, pp. 3-5.", "Directorio estadístico (1890), Commerce Section, pp. 246-262, and Supplement, pp. 3-5."),
    ("Mismo formato que \\link{negocios_df_1888}, más \\code{mes_apertura_1889}.", "Same format as \\link{negocios_df_1888}, plus \\code{mes_apertura_1889} (month of opening)."),
],
"capital_sociedades": [
    ("Capital registrado en sociedades, por año y moneda, 1886-1910", "Registered company capital by year and currency, 1886-1910"),
    ("\\code{data.frame} en formato largo: \\code{tipo} (mercantil o minera), \\code{anio},\n\\code{moneda} y \\code{capital}.",
     "Long-format \\code{data.frame}: \\code{tipo} (commercial or mining company), \\code{anio} (year),\n\\code{moneda} (currency) and \\code{capital}."),
    ("Resúmenes del Registro Público de la Propiedad y del Comercio de la Ciudad de\nMéxico. Las cifras están en la moneda original; el resumen impreso usa estas\nequivalencias: 1 dólar = 2.006 pesos, 1 libra = 9.762, 1 marco = 0.4785,\n1 franco = 0.387.",
     "Summaries from the Public Registry of Property and Commerce of Mexico City.\nFigures are in the original currency; the printed summary uses these\nrates: 1 dollar = 2.006 pesos, 1 pound = 9.762, 1 mark = 0.4785,\n1 franc = 0.387."),
],
"cartografia": [
    ("Consultar las seis capas cartográficas del censo", "Use the six map layers of the census"),
    ("El GeoPackage se puede abrir en QGIS o leer desde R con \\pkg{sf}. Las capas están en WGS 84.",
     "The GeoPackage opens in QGIS or can be read from R with \\pkg{sf}. All layers are in WGS 84."),
    ("Puntos de \\code{municipios} con coordenadas, enlazables por \\code{id}.", "Points for \\code{municipios} with coordinates, joinable by \\code{id}."),
    ("Geometría y nombres de la capa de trabajo «Estados 1885 con información», con topología reparada. Los nombres pueden ser modernos. Chiapas incluye el Desierto de los Lacandones (ver abajo).",
     "Geometry and names from the working layer «Estados 1885 con información», with repaired topology. Names may be modern. Chiapas includes the Desierto de los Lacandones (see below)."),
    ("338 distritos digitalizados de los mapas de García Cubas (campos \\code{distrito}, \\code{estado}, \\code{nota}). Chilón (Chiapas) incluye el Desierto de los Lacandones.",
     "338 districts digitised from García Cubas's maps (fields \\code{distrito}, \\code{estado}, \\code{nota}). Chilón (Chiapas) includes the Desierto de los Lacandones."),
    ("Fragmento de Chiapas (~9,900 km², Selva Lacandona) que la obra de García Cubas no incluía. Se obtuvo como diferencia entre el límite estatal de INEGI (Marco Geoestadístico 2020) y los distritos digitalizados, y se anexó a Chilón. No tenía cabeceras ni población censada en 1900.",
     "Part of Chiapas (~9,900 km², Lacandon Jungle) missing from García Cubas's work. It is the difference between INEGI's state boundary (Marco Geoestadístico 2020) and the digitised districts, and was added to Chilón. It had no district seats and no population counted in 1900."),
    ("Puntos y atributos de «Info porfiriato», con los nombres de campos de origen.", "Points and attributes from «Info porfiriato», with the original field names."),
    ("Puntos del archivo de trabajo «Censo 1900 con intendencias, partidos y coordenadas en decimal».", "Points from the working file «Censo 1900 con intendencias, partidos y coordenadas en decimal»."),
    ("Las capas de trabajo conservan su propio universo y carecen de un enlace validado con el maestro actual.",
     "The working layers keep their own set of places and have no validated link to the current master table."),
],
"censo_ancho": [
    ("Comparar categorías en columnas", "Compare categories as columns"),
    ("\\item{tema}{Nombre del tema; ver \\code{\\link[=temas]{temas()}}.}", "\\item{tema}{Topic name; see \\code{\\link[=temas]{temas()}}.}"),
    ("\\item{sexo}{\\code{\"total\"}, \\code{\"hombres\"} o \\code{\"mujeres\"}.}", "\\item{sexo}{\\code{\"total\"}, \\code{\"hombres\"} (men) or \\code{\"mujeres\"} (women).}"),
    ("\\item{geografia}{Si es \\code{TRUE}, agrega las columnas de \\link{municipios}.}", "\\item{geografia}{If \\code{TRUE}, adds the columns of \\link{municipios}.}"),
    ("\\item{solo_confianza_alta}{Si es \\code{TRUE}, descarta los enlaces de confianza media o baja.}", "\\item{solo_confianza_alta}{If \\code{TRUE}, drops medium- and low-confidence links.}"),
    ("\\code{data.frame} con una fila por municipio.", "\\code{data.frame} with one row per municipality."),
    ("Selecciona un sexo y conserva las unidades con registros tras el filtro.\nUna celda sin dato queda como \\code{NA}. Para consultar la confianza usa \\code{\\link[=censo_largo]{censo_largo()}}.",
     "Picks one sex and keeps the units that have records after filtering.\nA cell with no data is \\code{NA}. To check link confidence, use \\code{\\link[=censo_largo]{censo_largo()}}."),
],
"censo_largo": [
    ("Filtrar observaciones por categoría y sexo", "Filter observations by category and sex"),
    ("\\item{tema}{Nombre del tema; ver \\code{\\link[=temas]{temas()}}.}", "\\item{tema}{Topic name; see \\code{\\link[=temas]{temas()}}.}"),
    ("\\item{geografia}{Si es \\code{TRUE}, agrega las columnas de \\link{municipios}.}", "\\item{geografia}{If \\code{TRUE}, adds the columns of \\link{municipios}.}"),
    ("\\code{data.frame} largo: municipio, categoría, sexo, valor y columnas geográficas.", "Long \\code{data.frame}: municipality, category, sex, value and geographic columns."),
    ("Con \\code{geografia = FALSE} se conservan las cinco columnas del tema.\nEl valor predeterminado añade nombres, población y coordenadas.",
     "With \\code{geografia = FALSE} only the topic's five columns are kept.\nThe default adds names, population and coordinates."),
],
"cultos": [("Cultos y afiliación religiosa", "Religion"),
           ("Consulta las erratas antes de reconstruir totales por culto.", "Check the errata before rebuilding totals by religion.")],
"defectos_fisicos": [("Condiciones físicas y mentales según el censo", "Physical and mental conditions recorded by the census"),
    ("Las etiquetas históricas pueden resultar ofensivas y carecen de equivalencia clínica actual.",
     "The historical labels may be offensive and have no present-day clinical equivalent.")],
"diccionario": [
    ("Buscar códigos y etiquetas en las 633 categorías", "Look up codes and labels for the 633 categories"),
    ("Una fila por combinación de tema y categoría.", "One row per topic and category."),
    ("\\item{tema, descripcion_tema}{Nombre de la tabla y su contenido.}", "\\item{tema, descripcion_tema}{Table name and what it holds.}"),
    ("\\item{categoria, etiqueta}{Código para filtrar y texto para mostrar.}", "\\item{categoria, etiqueta}{Code to filter on and label to display (the printed Spanish text).}"),
    ("\\item{es_total}{\\code{si} marca totales o subtotales. Evita sumarlos con sus componentes.}", "\\item{es_total}{\\code{si} (yes) marks totals and subtotals. Do not add them to their parts.}"),
    ("Filtra por tema antes de unir etiquetas. Un mismo código puede aparecer\nen varias tablas.", "Filter by topic before joining labels. The same code can appear\nin several tables."),
],
"edades": [("Población por edad", "Population by age"),
    ("Los intervalos mezclan días, meses y años. Usa poblacion para la población de hecho.",
     "Age brackets mix days, months and years. Use the poblacion columns for the de facto population.")],
"estado_civil": [("Estado civil", "Marital status"),
    ("El cuadro incluye menores de edad. Define el universo antes de calcular proporciones.",
     "The table includes minors. Define the population base before computing shares.")],
"fabricas_1879": [
    ("Fábricas de tejidos de lana y algodón, 1879", "Wool and cotton textile mills, 1879"),
    ("97 filas:", "97 rows:"),
    ("\\item{n, fabrica, estado, propietario}{Orden en el impreso, nombre, estado y dueño.}", "\\item{n, fabrica, estado, propietario}{Order in the source, name, state and owner.}"),
    ("\\item{valor_maquinaria, valor_edificios, valor_total}{Valor en pesos.}", "\\item{valor_maquinaria, valor_edificios, valor_total}{Value of machinery, buildings and total, in pesos.}"),
    ("\\item{materia_prima, fuerza_motriz}{Algodón o lana; agua, vapor y caballos de fuerza, como en el impreso.}", "\\item{materia_prima, fuerza_motriz}{Cotton or wool; water, steam and horsepower, as printed.}"),
    ("\\item{husos, telares}{Número de husos y de telares.}", "\\item{husos, telares}{Number of spindles and looms.}"),
    ("\\item{consumo_anual, costo_materia_prima}{Texto del impreso (quintales o arrobas y precio).}", "\\item{consumo_anual, costo_materia_prima}{Text as printed (quintals or arrobas and price).}"),
    ("\\item{operarios_h, operarios_m, operarios_n, operarios_total}{Hombres, mujeres y niños. Solo las fábricas 1 a 39: la página con las demás falta en el escaneo.}",
     "\\item{operarios_h, operarios_m, operarios_n, operarios_total}{Men, women and children. Mills 1 to 39 only: the page with the rest is missing from the scan.}"),
    ("\\item{jornal_diario}{Jornal como lo da el impreso.}", "\\item{jornal_diario}{Daily wage as printed.}"),
    ("{Producción mensual.}", "{Monthly output.}"),
    ("\\item{mercado, nota}{Mercado de venta y notas de transcripción.}", "\\item{mercado, nota}{Market served and transcription notes.}"),
    ("t. II (México, 1880), Cuadro de industria núm. 2.", "vol. II (Mexico City, 1880), Industry table no. 2."),
    ("Cuadro de industria núm. 2 de Busto (1880): una fila por fábrica (97 filas;\n«Hércules, Purísima y San Antonio», de Querétaro, cuenta como 3 en el total\nimpreso de 99 fábricas). Datos de 1877-1879.",
     "Industry table no. 2 in Busto (1880): one row per mill (97 rows;\n«Hércules, Purísima y San Antonio», in Querétaro, counts as 3 in the printed\ntotal of 99 mills). Data from 1877-1879."),
],
"habitaciones": [("Viviendas y otras edificaciones", "Dwellings and other buildings"),
    ("Solo figura en el tomo I, sin Oaxaca. Distingue inmuebles y personas. Usa sexo igual a total.",
     "Only in volume I, without Oaxaca. It counts both buildings and people. Use sexo equal to total.")],
"idioma": [("Idiomas y lenguas habladas", "Languages spoken"),
    ("Los subtotales de idiomas mexicanos y extranjeros agrupan varias lenguas.", "The subtotals for Mexican and foreign languages group several languages.")],
"industria": [
    ("Industria del Porfiriato: guía de las tablas", "Industry in the Porfiriato: guide to the tables"),
    ("Ocho tablas transcritas de fuentes industriales impresas entre 1880 y 1912,\nverificadas contra los totales del impreso. Las que tienen \\code{id} se unen con\n\\link{municipios} y con los temas del censo de 1900.",
     "Eight tables transcribed from industrial sources printed between 1880 and 1912,\nchecked against the printed totals. Those with an \\code{id} join with\n\\link{municipios} and the 1900 census topics."),
    ("\\section{Tablas}{", "\\section{Tables}{"),
    ("Fábricas textiles: \\link{fabricas_1879} (Busto, 1880) y \\link{textiles_1911}\n(Boletín de la Dirección General de Estadística, 1912).",
     "Textile mills: \\link{fabricas_1879} (Busto, 1880) and \\link{textiles_1911}\n(Boletín de la Dirección General de Estadística, 1912)."),
    ("Distrito Federal: \\link{negocios_df_1888} y \\link{aperturas_df_1889} (Directorio\nestadístico, 1890); \\link{industria_df_1879} (Busto, 1880).",
     "Federal District: \\link{negocios_df_1888} and \\link{aperturas_df_1889} (Directorio\nestadístico, 1890); \\link{industria_df_1879} (Busto, 1880)."),
    ("Electricidad: \\link{alumbrado_1900} y \\link{plantas_1900} (Arizpe, 1900).", "Electricity: \\link{alumbrado_1900} and \\link{plantas_1900} (Arizpe, 1900)."),
    ("Empresas: \\link{capital_sociedades} (Noticia del movimiento de sociedades, 1911).", "Companies: \\link{capital_sociedades} (Noticia del movimiento de sociedades, 1911)."),
    ("\\section{Cuidado}{", "\\section{Caution}{"),
    ("En 14 estados, la lista de fábricas de algodón de 1888 de Fomento repite las\ncifras de Busto (1879); por eso no se incluye como medición de 1888.\nEl Directorio de 1890 solo trae negocios del Distrito Federal.\nLas erratas y huecos de cada fuente están en",
     "In 14 states, the 1888 list of cotton mills from the Ministry of Development repeats\nBusto's figures (1879), so it is not included as an 1888 measurement.\nThe 1890 Directorio only covers businesses in the Federal District.\nErrata and gaps for each source are in"),
],
"industria_df_1879": [
    ("Industria del Distrito Federal por giro, 1879", "Industry in the Federal District by trade, 1879"),
    ("40 filas: \\code{giro}, \\code{establecimientos}, \\code{motores},\ncapital fijo", "40 rows: \\code{giro} (trade), \\code{establecimientos}, \\code{motores},\nfixed capital"),
    ("\\code{produccion_anual} (texto),\noperarios por sexo, \\code{jornal_diario}, \\code{valor_produccion} y \\code{nota}.",
     "\\code{produccion_anual} (text),\nworkers by sex, \\code{jornal_diario}, \\code{valor_produccion} and \\code{nota}."),
    ("Busto (1880), t. II, Cuadro de industria núm. 1.", "Busto (1880), vol. II, Industry table no. 1."),
    ("Cuadro de industria núm. 1 de Busto (1880): 40 giros, 728 establecimientos.\nFaltan en el escaneo dos páginas con capital circulante, producción y\noperarios de 18 giros (columnas vacías y explicación en \\code{nota}).",
     "Industry table no. 1 in Busto (1880): 40 trades, 728 establishments.\nTwo pages with working capital, output and workers for 18 trades are\nmissing from the scan (empty columns, explained in \\code{nota})."),
    ("capital circulante", "working capital"),
],
"instruccion": [("Lectura y escritura", "Reading and writing"),
    ("Distingue a quienes solo leen de quienes leen y escriben.", "Separates people who can only read from those who can read and write.")],
"lugar_nacimiento": [("Lugar de nacimiento", "Place of birth"),
    ("El código de la categoría indica el origen. La entidad de municipios indica dónde se censó a la persona.",
     "The category code gives the place of origin. The entidad in municipios gives where the person was counted.")],
"municipios": [
    ("Municipios del censo de 1900 con su geografía", "Municipalities of the 1900 census with their geography"),
    ("1,876 filas:", "1,876 rows:"),
    ("Identificador único (\\code{tomo:tabla:fila}), clave para unir con los temas.", "Unique identifier (\\code{volume:table:row}), the key for joining with the topics."),
    ("\\item{entidad, distrito, municipio}{Nombres. La grafía (mayúsculas o nombre propio con acentos) depende del tomo; cada distrito tiene una sola grafía dentro de su entidad. El nombre leído del impreso está en \\code{etiqueta_impresa}.}",
     "\\item{entidad, distrito, municipio}{State, district and municipality names. Spelling (capitals, or proper case with accents) depends on the volume; each district has one spelling within its state. The name as read from the print is in \\code{etiqueta_impresa}.}"),
    ("\\item{etiqueta_impresa}{Nombre como lo leyó el OCR del impreso.}", "\\item{etiqueta_impresa}{Name as read by OCR from the print.}"),
    ("\\item{tomo}{PDF de INEGI de donde sale la población.}", "\\item{tomo}{INEGI PDF the population comes from.}"),
    ("\\item{tipo}{\\code{municipio} o \\code{unidad_impresa}.}", "\\item{tipo}{\\code{municipio} (municipality) or \\code{unidad_impresa} (printed unit).}"),
    ("\\item{cvegeo}{Clave INEGI moderna (puede faltar o traer varias).}", "\\item{cvegeo}{Modern INEGI code (may be missing or hold several).}"),
    ("\\item{latitud, longitud, fuente_coordenadas}{Coordenadas decimales y su fuente.}", "\\item{latitud, longitud, fuente_coordenadas}{Decimal latitude and longitude, and their source.}"),
    ("\\item{altitud, fuente_altitud}{Metros sobre el nivel del mar y regla usada.}", "\\item{altitud, fuente_altitud}{Metres above sea level and the rule used.}"),
    ("\\item{poblacion_h, poblacion_m, poblacion_t}{Población de hecho, del cuadro de edades.}", "\\item{poblacion_h, poblacion_m, poblacion_t}{De facto population (men, women, total), from the age table.}"),
    ("Censo General de la República Mexicana, 1900 (escaneos de INEGI).", "Censo General de la República Mexicana, 1900 (INEGI scans)."),
    ("Una fila por unidad municipal (municipalidad, agencia municipal o, en el\nDistrito Federal, la Ciudad de México) tal como aparece en el censo. La\ngeografía viene del maestro de coordenadas del proyecto (fuentes: base\noriginal de 1900, Hopkins 1900, INEGI); la altitud, del catálogo AGEEML de\nINEGI (2026) por clave geoestadística o la localidad más cercana a 3 km o\nmenos: es la altitud de la localidad moderna, una aproximación.",
     "One row per municipal unit (municipality, municipal agency or, in the\nFederal District, Mexico City) as it appears in the census. The geography\ncomes from the project's coordinate master table (sources: original 1900\ndatabase, Hopkins 1900, INEGI); altitude comes from INEGI's AGEEML catalogue\n(2026), by geostatistical code or the nearest locality within 3 km: it is the\naltitude of the modern locality, an approximation."),
],
"nacionalidad": [("Nacionalidad", "Nationality"),
    ("Hay enlaces de confianza baja en Albino Zertuche y Sauceda.", "Albino Zertuche and Sauceda have low-confidence links.")],
"negocios_df_1888": [
    ("Negocios con patente federal en el Distrito Federal, 1888", "Businesses with a federal licence in the Federal District, 1888"),
    ("4,927 filas:", "4,927 rows:"),
    ("{Ubicación y enlace con el censo.}", "{Location and link to the census.}"),
    ("\\item{lugar, direccion}{Pueblo o barrio y dirección como en el impreso.}", "\\item{lugar, direccion}{Town or neighbourhood and address, as printed.}"),
    ("{Referencia al impreso y fracción de la tarifa.}", "{Reference to the print and tariff bracket.}"),
    ("\\item{giro, sector}{Giro del impreso y sector asignado (industria, comercio, servicios, minería).}", "\\item{giro, sector}{Trade as printed and assigned sector (industry, commerce, services, mining).}"),
    ("\\item{nombre}{Dueño o razón social.}", "\\item{nombre}{Owner or company name.}"),
    ("\\item{contribucion_anual}{Pesos al año.}", "\\item{contribucion_anual}{Tax paid, pesos per year.}"),
    ("\\item{clausuro_1889, observaciones}{Si cerró en enero-junio de 1889, y notas del impreso.}", "\\item{clausuro_1889, observaciones}{Whether it closed in January-June 1889, and notes from the print.}"),
    ("(México: Agencia Mercantil, 1890), Sección de Comercio, pp. 136-246.", "(Mexico City: Agencia Mercantil, 1890), Commerce Section, pp. 136-246."),
    ("Una fila por giro con patente al 31 de diciembre de 1888: la Ciudad de México\ny los distritos de Tacubaya, Guadalupe Hidalgo, Tlalpam y Xochimilco. Se une\ncon \\link{municipios} por \\code{id} (municipio de 1900).",
     "One row per licensed trade at 31 December 1888: Mexico City and the districts\nof Tacubaya, Guadalupe Hidalgo, Tlalpam and Xochimilco. Joins with\n\\link{municipios} by \\code{id} (1900 municipality)."),
],
"ocupacion": [("Oficios y profesiones", "Occupations and professions"),
    ("Hay 1,875 unidades con total de zapateros y 1,670 con desglose por sexo.", "1,875 units have a total for shoemakers and 1,670 break it down by sex.")],
"plantas_1900": [
    ("Instalaciones de transmisión de energía eléctrica, 1900\n}", "Electric power transmission plants, 1900\n}"),
    ("Instalaciones de transmisión de energía eléctrica, 1900", "Electric power transmission plants, 1900"),
    ("19 filas: instalación, ubicación, fuerza generadora,\nmotores, material eléctrico, voltaje, caballos disponibles, distancia en\nmetros y página.",
     "19 rows: plant, location, generating power,\nmotors, electrical equipment, voltage, available horsepower, distance in\nmetres and page."),
],
"profesores": [("Profesores, estudiantes y escolares", "Teachers, students and schoolchildren"),
    ("El cuadro identifica personas. Evita interpretarlas como establecimientos.", "The table counts people. Do not read the figures as schools.")],
"residencia": [("Residencia y población transeúnte", "Residents and transient population"),
    ("El cuadro distingue la residencia de un año o más.", "The table separates residence of one year or more.")],
"temas": [
    ("Elegir un tema del censo", "Choose a census topic"),
    ("Vector de caracteres con los nombres de las tablas de temas.", "Character vector with the names of the topic tables."),
    ("Consulta \\link{temas_censo} para ver la cobertura y \\link{diccionario} para buscar categorías.", "See \\link{temas_censo} for coverage and \\link{diccionario} to look up categories."),
],
"temas_censo": [
    ("Guía de las doce tablas municipales", "Guide to the twelve municipal tables"),
    ("Empieza con \\code{\\link[=temas]{temas()}} y busca los códigos en \\link{diccionario}.\nUsa \\code{\\link[=censo_largo]{censo_largo()}} para filtrar filas y \\code{\\link[=censo_ancho]{censo_ancho()}} para comparar columnas.\nUne las tablas por \\code{id} tras seleccionar una categoría y un sexo por unidad.",
     "Start with \\code{\\link[=temas]{temas()}} and look up codes in \\link{diccionario}.\nUse \\code{\\link[=censo_largo]{censo_largo()}} to filter rows and \\code{\\link[=censo_ancho]{censo_ancho()}} to compare columns.\nJoin tables by \\code{id} after picking one category and one sex per unit."),
    ("\\section{Cobertura}{", "\\section{Coverage}{"),
    ("Faltan Tlaxcala y parte de Oaxaca. De Oaxaca solo se incluyen los nueve\ndistritos del tomo III. Una fila ausente puede indicar que el tomo omite\nla columna o que se perdió la cifra. Un cero puede representar una casilla\nen blanco. Consulta las erratas con",
     "Tlaxcala and part of Oaxaca are missing. For Oaxaca, only the nine districts\nof volume III are included. A missing row can mean the volume leaves out the\ncolumn or the figure was lost. A zero can stand for a blank cell.\nSee the errata with"),
    ("\\section{Temas}{", "\\section{Topics}{"),
    ("Población y movilidad: \\link{edades}, \\link{estado_civil}, \\link{residencia},\n\\link{lugar_nacimiento} y \\link{nacionalidad}.",
     "Population and mobility: \\link{edades}, \\link{estado_civil}, \\link{residencia},\n\\link{lugar_nacimiento} and \\link{nacionalidad}."),
    ("Educación, trabajo y vivienda: \\link{instruccion}, \\link{profesores},\n\\link{ocupacion} y \\link{habitaciones}.",
     "Education, work and housing: \\link{instruccion}, \\link{profesores},\n\\link{ocupacion} and \\link{habitaciones}."),
    ("Otros cuadros: \\link{idioma}, \\link{cultos} y \\link{defectos_fisicos}.", "Other tables: \\link{idioma}, \\link{cultos} and \\link{defectos_fisicos}."),
],
"textiles_1911": [
    ("Hilados y tejidos de algodón por estado, 1911", "Cotton spinning and weaving by state, 1911"),
    ("44 filas:", "44 rows:"),
    ("\\item{semestre, estado}{«ene-jun 1911» o «jul-dic 1911».}", "\\item{semestre, estado}{Half-year («ene-jun 1911» or «jul-dic 1911») and state.}"),
    ("\\item{f_tipo}{Fábricas por tipo (\\code{f_hilados_tejidos}, \\code{f_hilaza}, etc.); \\code{f_en_actividad}, \\code{f_paralizadas} y \\code{f_total}.}",
     "\\item{f_tipo}{Mills by type (\\code{f_hilados_tejidos}, \\code{f_hilaza}, etc.); working (\\code{f_en_actividad}), idle (\\code{f_paralizadas}) and \\code{f_total}.}"),
    ("{Producción y ventas del semestre.}", "{Output and sales for the half-year.}"),
    ("\\item{husos, telares, maquinas}{Columnas \\code{husos_}, \\code{telares_} y \\code{maq_estampe_} con sufijo \\code{antiguos}, \\code{modernos} o \\code{total}, al final del semestre.}",
     "\\item{husos, telares, maquinas}{Spindles, looms and printing machines: columns \\code{husos_}, \\code{telares_} and \\code{maq_estampe_} with suffix \\code{antiguos} (old), \\code{modernos} (modern) or \\code{total}, at the end of the half-year.}"),
    ("\\item{operarios}{Número de operarios.}", "\\item{operarios}{Number of workers.}"),
    ("núm. 1 (México, 1912), pp. 52-53.", "no. 1 (Mexico City, 1912), pp. 52-53."),
    ("Una fila por estado y semestre de 1911 (22 estados × 2 semestres).", "One row per state and half-year of 1911 (22 states × 2 half-years)."),
],
}

# Palabras sueltas que no deben quedar en la ayuda en inglés (fuera de código y nombres).
SOSPECHOSAS = re.compile(r"\b(filas|categorías|Consulta|Usa |Evita|Solo |tomo |según|también|cuadro|y \\link)\b")

def main(destino):
    os.makedirs(destino, exist_ok=True)
    faltan = 0
    for p in sorted(glob.glob("man/*.Rd")):
        nombre = os.path.basename(p)[:-3]
        s = open(p, encoding="utf-8").read()
        for es, en in PROPIOS.get(nombre, []):
            if es not in s:
                print(f"FALTA [{nombre}]: {es[:70]!r}"); faltan += 1
            s = s.replace(es, en)
        for es, en in COMUN:
            s = s.replace(es, en)
        cuerpo = "\n".join(l for l in s.splitlines() if not l.startswith("%") and not l.startswith("\\name")
                           and not l.startswith("\\alias") and "\\link" not in l and "|>" not in l)
        for m in SOSPECHOSAS.finditer(cuerpo):
            print(f"¿español? [{nombre}]: {cuerpo[max(0, m.start()-30):m.end()+30]!r}")
        open(os.path.join(destino, os.path.basename(p)), "w", encoding="utf-8").write(s)
    if faltan:
        sys.exit(f"{faltan} textos en español cambiaron: actualizar pkgdown/en/ayuda_en.py")

if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "/tmp/man-en")
