# porfiriato <img src="man/figures/logo.png" align="right" height="180" alt="porfiriato logo" />

Municipal tables from the **Mexican General Census of 1900**, digitised from INEGI's scans and linked to a geographic master table (coordinates and altitude).

```r
install.packages("porfiriato")            # CRAN (under review)
# remotes::install_github("dante042/porfiriato")  # development version
library(porfiriato)

municipios                     # 1,876 municipalities: geography + population (men/women/total)
temas()                        # 12 topics
head(ocupacion)                # long format: id, categoria, sexo, valor, confianza
oc <- censo_ancho("ocupacion") # one column per occupation + geography
subset(diccionario, tema == "cultos")
vignette("porfiriato-en")      # user guide (in Spanish: "porfiriato")
```

The package keeps the census's own vocabulary: table names, column names and category codes are in Spanish (`municipios` = municipalities, `ocupacion` = occupation, `sexo` = sex, `valor` = value).

## Find a trade

With `dplyr` installed, filter by category and sex before joining by `id`.
The join keeps municipalities with no data. A missing value is not a zero.

```r
library(dplyr)
shoemakers <- ocupacion |>
  filter(categoria == "zapateros", sexo == "total") |>
  select(id, valor, confianza)

municipios |>
  filter(entidad == "Puebla") |>
  left_join(shoemakers, by = "id") |>
  select(municipio, valor, confianza) |>
  arrange(desc(valor)) |>
  head()
```

Use `?temas_censo` to choose a table, `?ocupacion` to see the occupations
and `?cartografia` for the six geographic layers.

## Contents

| Table | What it is |
|---|---|
| `municipios` | id, state, district, municipality, coordinates (project master table), altitude (INEGI AGEEML), population |
| `edades` … `habitaciones` | one topic per table, long format |
| `diccionario` | categories for each topic, with their printed label and whether they are a total |

Coverage of the 1,876 municipalities: occupation, language, literacy and nationality 1,875; religion 1,870; marital status 1,869; residence 1,867; place of birth 1,863; physical conditions 1,822; teachers 1,808; dwellings 1,347.

## Caveats

- **Oaxaca** only has the 9 districts of volume III (17 % of its population). **Tlaxcala** is missing.
- Values are as **printed**; errors in the original are kept and listed in `inst/ERRATAS.md` (`system.file("ERRATAS.md", package = "porfiriato")`).
- **Altitude** is that of the modern locality (INEGI 2026), an approximation.
- `confianza = "media"`: the link to the municipality rests on a similar name and position, with no total to confirm it (mostly in physical conditions and teachers).

## Maps

The GeoPackage opens in QGIS. The `censo_1900` layer uses the same `id`
key as the census tables. The file also holds the reference boundaries
`estados_1885` and the working layers `educacion_gis` and `localidades_gis`.
See `?porfiriato::cartografia` for where each layer comes from.

```r
archivo <- system.file("gis", "porfiriato.gpkg", package = "porfiriato")
sf::st_layers(archivo)
```

## How to cite

> Sánchez, Dante Gerardo (2026). *porfiriato: Mexican Census of 1900 and Historical Cartography*. R package. <https://dante042.github.io/porfiriato/>

`citation("porfiriato")` gives the citation with the version number and as BibTeX. When you use the figures, please cite the original source too:
Dirección General de Estadística, *Censo General de la República Mexicana verificado el 28 de octubre de 1900*.

## Sources

See `system.file("SOURCES.md", package = "porfiriato")` for where the data come from.

## Rebuilding

From the package root, run `python3 data-raw/preparar.py`,
`Rscript data-raw/construir.R` and `Rscript data-raw/cartografia.R`, in that order.
Then run `R CMD build` with Pandoc available to build the vignettes.
