test_that("La cartografía completa conserva la Selva Lacandona", {
  skip_if_not_installed("sf")
  g <- system.file("gis", "porfiriato.gpkg", package = "porfiriato")
  counts <- c(estados_1885 = 30, distritos = 338, desierto_lacandones = 1,
              educacion_gis = 1572, localidades_gis = 3285, censo_1900 = 1870)
  for (n in names(counts)) {
    x <- sf::st_read(g, n, quiet = TRUE)
    expect_equal(nrow(x), counts[[n]])
    expect_equal(sf::st_crs(x)$epsg, 4326)
    expect_false(any(sf::st_is_empty(x)))
    expect_true(all(sf::st_is_valid(x)))
  }
  read_layer <- function(n) sf::st_read(g, n, quiet = TRUE)
  e <- subset(read_layer("estados_1885"), nombre_capa == "Chiapas")
  d <- subset(read_layer("distritos"), estado == "Chiapas" & distrito == "Chilon")
  project <- function(x) sf::st_transform(sf::st_geometry(x), 6372)
  f <- project(read_layer("desierto_lacandones"))
  expect_gt(as.numeric(sf::st_area(f)), 9e9)
  for (x in list(e, d)) {
    expect_equal(nrow(x), 1L)
    shared <- sf::st_intersection(f, project(x))
    expect_gt(as.numeric(sum(sf::st_area(shared)) / sf::st_area(f)), 0.99999)
  }
})
