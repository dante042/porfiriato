test_that("las fábricas de 1879 suman los valores impresos", {
  expect_equal(sum(fabricas_1879$valor_total), 9507775)
  expect_equal(sum(fabricas_1879$valor_maquinaria), 4690776)
  expect_equal(sum(fabricas_1879$operarios_h, na.rm = TRUE), 4652)
})

test_that("textiles 1911: la suma por estado coincide con el total impreso", {
  s1 <- subset(textiles_1911, semestre == "ene-jun 1911")
  expect_equal(sum(s1$operarios, na.rm = TRUE), 32147)
  expect_equal(sum(s1$husos_total, na.rm = TRUE), 725297)
  expect_equal(nrow(textiles_1911), 44)
})

test_that("los negocios del DF enlazan con municipios del DF", {
  expect_true(all(negocios_df_1888$id %in% municipios$id))
  expect_true(all(municipios$entidad[match(negocios_df_1888$id, municipios$id)] == "Distrito Federal"))
  expect_equal(nrow(negocios_df_1888), 4927)
})

test_that("alumbrado 1900: lámparas = impreso", {
  expect_equal(sum(alumbrado_1900$lamparas_arco, na.rm = TRUE), 3582)
  expect_equal(sum(alumbrado_1900$lamparas_incandescentes, na.rm = TRUE), 7850)
  ids <- alumbrado_1900$id[!is.na(alumbrado_1900$id)]
  expect_true(all(ids %in% municipios$id))
})

test_that("capital de sociedades: pesos mexicanos = resumen impreso", {
  m <- subset(capital_sociedades, tipo == "mercantil" & moneda == "pesos_mexicanos")
  expect_equal(sum(m$capital), 664108303)
})
