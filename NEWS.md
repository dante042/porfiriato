# porfiriato 0.2.3.9000 (en desarrollo)

* Sitio de documentación en español y en inglés, con un apartado «Cómo citar».
* Nuevas tablas industriales (`?industria`): `fabricas_1879` (99 fábricas textiles, Busto 1880),
  `industria_df_1879`, `textiles_1911` (Boletín DGE 1912, por estado), `negocios_df_1888`
  (4,927 negocios con patente del DF, Directorio 1890) y `aperturas_df_1889`, `alumbrado_1900`
  y `plantas_1900` (Arizpe 1900), y `capital_sociedades` (1886-1910). Las que tienen `id` se unen
  con `municipios` y los temas del censo. Erratas en `inst/ERRATAS_INDUSTRIA.md`.

# porfiriato 0.2.3

* Logotipo del paquete (`man/figures/logo.png`).
* Nuevas viñetas, en español (`vignette("porfiriato")`) y en inglés (`vignette("porfiriato-en")`):
  guía de uso de las tablas, las funciones y la cartografía.
  Sustituye a la viñeta ilustrada `censo1900`; las lecturas temáticas están en el Atlas del Porfiriato.
* `municipios$distrito`: un solo nombre por distrito dentro de cada entidad. Antes unos 140 distritos
  aparecían con dos grafías (p. ej. «AUTLAN» y «Autlán») y se partían al agrupar. Se conserva la grafía
  con acentos cuando existe.
* `diccionario`: la descripción de `lugar_nacimiento` aclara que, para extranjeros, el impreso
  registra la nación de procedencia, no la de nacimiento.

# porfiriato 0.2.2

* Validación de los contornos de Chiapas, Chanpoton, Mezquital, Barca y Mazapil.
* Prueba de cobertura del Desierto de los Lacandones en Chiapas y Chilón.
* Ayuda por tema, fuentes y ejemplos de consulta.

# porfiriato 0.2.1 (21-dic-2026)

* Cartografía: se añade el **Desierto de los Lacandones** (~9,900 km², Selva Lacandona), fragmento de Chiapas
  que la obra de García Cubas no incluía. Se calcula como la diferencia entre el límite estatal de INEGI
  (Marco Geoestadístico 2020) y los distritos digitalizados, y se **anexa al distrito de Chilón**
  (reconstrucción del proyecto). Afecta a `estados_1885` (Chiapas pasa de 66,777 a 76,658 km²).
* Nuevas capas en `inst/gis/porfiriato.gpkg`: `distritos` (338 distritos con campo `nota`) y
  `desierto_lacandones`. Fuente reproducible: `data-raw/gis/desierto_lacandones.gpkg` y `data-raw/cartografia.R`.
* Los datos censales no cambian.

# porfiriato 0.2.0

* Paquete renombrado de `censo1900` a `porfiriato`; cartografía en GeoPackage, viñeta y pruebas GIS.
