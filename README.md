# porfiriato <img src="man/figures/logo.png" align="right" height="180" alt="Logotipo de porfiriato" />

Tablas municipales del **Censo General de la República Mexicana de 1900**, digitalizadas de los escaneos de INEGI y enlazadas a un maestro geográfico (coordenadas y altitud).

```r
install.packages("porfiriato")            # CRAN (en revisión)
# remotes::install_github("dante042/porfiriato")  # versión de desarrollo
library(porfiriato)

municipios                     # 1,876 municipios: geografía + población H/M/T
temas()                        # 12 temas
head(ocupacion)                # formato largo: id, categoria, sexo, valor, confianza
oc <- censo_ancho("ocupacion") # una columna por ocupación + geografía
subset(diccionario, tema == "cultos")
vignette("porfiriato")         # guía de uso (en inglés: "porfiriato-en")
```

## Buscar un oficio

Con `dplyr` instalado, filtra por categoría y sexo antes de unir por `id`.
La unión conserva municipios sin dato. Un valor ausente no equivale a cero.

```r
library(dplyr)
zapatos <- ocupacion |>
  filter(categoria == "zapateros", sexo == "total") |>
  select(id, valor, confianza)

municipios |>
  filter(entidad == "Puebla") |>
  left_join(zapatos, by = "id") |>
  select(municipio, valor, confianza) |>
  arrange(desc(valor)) |>
  head()
```

Usa `?temas_censo` para elegir una tabla, `?ocupacion` para ver los oficios
y `?cartografia` para consultar las seis capas geográficas.

## Contenido

| Tabla | Qué es |
|---|---|
| `municipios` | id, entidad, distrito, municipio, coordenadas (maestro del proyecto), altitud (INEGI AGEEML), población |
| `edades` … `habitaciones` | un tema por tabla, formato largo |
| `diccionario` | categorías de cada tema, con etiqueta y si es un total |

Cobertura sobre los 1,876 municipios: ocupación, idioma, instrucción y nacionalidad 1,875; cultos 1,870; estado civil 1,869; residencia 1,867; lugar de nacimiento 1,863; defectos 1,822; profesores 1,808; habitaciones 1,347.

## Advertencias

- **Oaxaca** solo tiene los 9 distritos del tomo III (17 % de su población). **Tlaxcala** no está.
- Los valores son los **impresos**; las erratas del original se conservan y están en `inst/ERRATAS.md` (`system.file("ERRATAS.md", package = "porfiriato")`).
- La **altitud** es la de la localidad moderna (INEGI 2026), una aproximación.
- `confianza = "media"`: enlace al municipio por nombre parecido y posición, sin un total que lo confirme (sobre todo en defectos físicos y profesores).

## Cartografía

El GeoPackage se puede abrir en QGIS. La capa `censo_1900` usa la clave
`id` de los cuadros censales. El archivo también incluye los contornos de
referencia de `estados_1885` y las capas de trabajo `educacion_gis` y
`localidades_gis`. Consulte `?porfiriato::cartografia` para la procedencia.

```r
archivo <- system.file("gis", "porfiriato.gpkg", package = "porfiriato")
sf::st_layers(archivo)
```


## Cómo citar

> Sánchez, Dante Gerardo (2026). *porfiriato: Mexican Census of 1900 and Historical Cartography*. Paquete de R. <https://dante042.github.io/porfiriato/>

`citation("porfiriato")` da la cita con el número de versión y en BibTeX. Al usar las cifras, cite también la fuente original:
Dirección General de Estadística, *Censo General de la República Mexicana verificado el 28 de octubre de 1900*.

## Fuentes

Consulta `system.file("SOURCES.md", package = "porfiriato")` para identificar el origen de los datos.

## Reconstrucción

Desde la raíz del paquete, ejecute `python3 data-raw/preparar.py`,
`Rscript data-raw/construir.R` y `Rscript data-raw/cartografia.R` en ese orden.
Luego ejecute `R CMD build` con Pandoc disponible para compilar la viñeta.
La entrega a CRAN se arma en `../CRAN_<versión>/` (ver `construir.sh` ahí).
