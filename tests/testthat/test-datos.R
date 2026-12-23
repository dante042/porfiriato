test_that("cada tema enlaza solo ids del maestro y sin duplicados", {
  for (t in temas()) {
    x <- censo_largo(t, geografia = FALSE)
    expect_true(all(x$id %in% municipios$id), info = t)
    expect_false(any(duplicated(x[, c("id", "categoria", "sexo")])), info = t)
  }
})

test_that("H + M = T en la población del maestro", {
  expect_true(all(municipios$poblacion_h + municipios$poblacion_m == municipios$poblacion_t))
})

test_that("el total de cada tema coincide con la población en casi todos los municipios", {
  totales <- c(estado_civil = "total_general", ocupacion = "total_general",
               residencia = "total_general", lugar_nacimiento = "total_general",
               instruccion = "total")
  for (t in names(totales)) {
    w <- censo_ancho(t)
    ok <- mean(w[[totales[[t]]]] == w$poblacion_t, na.rm = TRUE)
    expect_gt(ok, 0.95, label = paste(t, round(ok, 3)))
  }
})
test_that("el diccionario distingue días, meses y años", {
  edades <- subset(diccionario, tema == "edades")
  etiquetas <- setNames(edades$etiqueta, edades$categoria)
  expect_equal(unname(etiquetas[c("d1_10", "d11_20", "d21_30", "m2_6", "a6_10")]),
               c("De 1 a 10 días", "De 11 a 20 días", "De 21 a 30 días",
                 "De 2 a 6 meses", "De 6 a 10 años"))
})

test_that("los puntos GIS corresponden a todos los registros con coordenadas", {
  skip_if_not_installed("sf")
  archivo <- system.file("gis", "porfiriato.gpkg", package = "porfiriato")
  expect_setequal(sf::st_layers(archivo)$name,
                  c("estados_1885", "distritos", "desierto_lacandones", "educacion_gis", "localidades_gis", "censo_1900"))
  puntos <- sf::st_read(archivo, "censo_1900", quiet = TRUE)
  con_coord <- complete.cases(municipios[, c("latitud", "longitud")])
  expect_setequal(puntos$id, municipios$id[con_coord])
  expect_false(anyDuplicated(puntos$id) > 0)
  expect_equal(sf::st_crs(puntos)$epsg, 4326)
  expect_equal(unname(sf::st_coordinates(puntos)),
               unname(as.matrix(puntos[, c("longitud", "latitud")] |> sf::st_drop_geometry())))
})

test_that("cada distrito tiene una sola grafía dentro de su entidad", {
  d <- unique(municipios[, c("entidad", "distrito")])
  clave <- paste(d$entidad, toupper(trimws(chartr("ÁÉÍÓÚÜáéíóúü", "AEIOUUaeiouu", d$distrito))))
  expect_false(anyDuplicated(clave) > 0)
  expect_identical(d$distrito, trimws(d$distrito))
})
