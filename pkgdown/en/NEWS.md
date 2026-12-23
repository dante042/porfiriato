# porfiriato 0.2.3.9000 (development)

* Documentation site in Spanish and English, with a "How to cite" section.
* New industrial tables (`?industria`): `fabricas_1879` (99 textile mills, Busto 1880),
  `industria_df_1879`, `textiles_1911` (DGE Bulletin 1912, by state), `negocios_df_1888`
  (4,927 licensed businesses in the Federal District, Directorio 1890) and `aperturas_df_1889`, `alumbrado_1900`
  and `plantas_1900` (Arizpe 1900), and `capital_sociedades` (1886-1910). Tables with an `id` join
  with `municipios` and the census topics. Errata in `inst/ERRATAS_INDUSTRIA.md`.

# porfiriato 0.2.3

* Package logo (`man/figures/logo.png`).
* New vignettes, in Spanish (`vignette("porfiriato")`) and English (`vignette("porfiriato-en")`):
  a guide to the tables, functions and maps.
  They replace the illustrated `censo1900` vignette; thematic readings live in the Atlas del Porfiriato.
* `municipios$distrito`: one name per district within each state. About 140 districts used to
  appear with two spellings (e.g. «AUTLAN» and «Autlán») and split when grouped. The accented
  spelling is kept where it exists.
* `diccionario`: the description of `lugar_nacimiento` now explains that, for foreigners, the print
  records the nation of origin, not of birth.

# porfiriato 0.2.2

* Boundary checks for Chiapas, Chanpoton, Mezquital, Barca and Mazapil.
* Coverage test for the Desierto de los Lacandones in Chiapas and Chilón.
* Help pages for each topic, sources and query examples.

# porfiriato 0.2.1 (21 Dec 2026)

* Maps: adds the **Desierto de los Lacandones** (~9,900 km², Lacandon Jungle), part of Chiapas
  missing from García Cubas's work. It is the difference between INEGI's state boundary
  (Marco Geoestadístico 2020) and the digitised districts, and is **added to the district of Chilón**
  (a reconstruction by the project). This changes `estados_1885` (Chiapas grows from 66,777 to 76,658 km²).
* New layers in `inst/gis/porfiriato.gpkg`: `distritos` (338 districts with a `nota` field) and
  `desierto_lacandones`. Reproducible source: `data-raw/gis/desierto_lacandones.gpkg` and `data-raw/cartografia.R`.
* Census data are unchanged.

# porfiriato 0.2.0

* Package renamed from `censo1900` to `porfiriato`; maps as a GeoPackage, vignette and GIS tests.
