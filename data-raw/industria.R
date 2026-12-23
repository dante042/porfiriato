# Tablas industriales del Porfiriato (0.3.0). Uso, desde censo1900r/: Rscript data-raw/industria.R
# Fuente: Tesis/Industria/ (transcripciones verificadas contra los totales impresos; ver INVENTARIO.md).
# Copia los CSV a data-raw/csv/industria/ para que el paquete sea reproducible sin la carpeta Industria.
ind <- normalizePath(file.path("..", "Industria"), mustWork = FALSE)
dest <- file.path("data-raw", "csv", "industria")
dir.create(dest, showWarnings = FALSE, recursive = TRUE)
fuentes <- c(fabricas_1879 = "busto1880/fabricas_tejidos_1879.csv",
             industria_df_1879 = "busto1880/industria_df_1879.csv",
             textiles_1911 = "boletin1912/textiles_1911.csv",
             negocios_df_1888 = "directorio1890/df_1888.csv",
             aperturas_df_1889 = "directorio1890/df_altas_1889.csv",
             alumbrado_1900 = "artefacto/data/alumbrado_1900.csv",
             plantas_1900 = "electricidad1900/trasmision_energia_1900.csv",
             capital_mercantil = "sociedades/capital_mercantil_por_año_1886_1910.csv",
             capital_minero = "sociedades/capital_minero_por_año_1892_1910.csv")
if (dir.exists(ind)) for (n in names(fuentes)) file.copy(file.path(ind, fuentes[[n]]), file.path(dest, paste0(n, ".csv")), overwrite = TRUE)
leer <- function(n) utils::read.csv(file.path(dest, paste0(n, ".csv")), encoding = "UTF-8",
                                    stringsAsFactors = FALSE, na.strings = "", check.names = FALSE)
num <- function(x) suppressWarnings(as.numeric(x))

# --- Busto 1880: fábricas de tejidos (datos de 1877-79)
f <- leer("fabricas_1879")
for (v in c("n", "valor_maquinaria", "valor_edificios", "valor_total", "husos", "telares", "operarios_h",
            "operarios_m", "operarios_n", "operarios_total", "pabilo_kg_mes", "hilaza_kg_mes", "mantas_piezas_mes",
            "estampados_piezas_mes", "peso_mantas_kg", "peso_estampados_kg")) f[[v]] <- num(f[[v]])
fabricas_1879 <- f

d <- leer("industria_df_1879")
for (v in setdiff(names(d), c("giro", "motores", "materias_primas_anual", "produccion_anual", "jornal_diario", "nota")))
  d[[v]] <- num(d[[v]])
d$materias_primas_anual <- num(d$materias_primas_anual)
industria_df_1879 <- d

# --- Boletín DGE 1912: hilados y tejidos de algodón, 1911
t <- leer("textiles_1911")
for (v in setdiff(names(t), c("semestre", "estado"))) t[[v]] <- num(t[[v]])
textiles_1911 <- t

# --- Directorio 1890: negocios con patente federal del DF (31-dic-1888) y aperturas ene-jun 1889
arreglar_df <- function(x) {
  names(x)[names(x) == "ID_NUEVO_1900"] <- "id"
  x$contribucion_anual <- num(x$contribucion_anual)
  x$clausuro_1889 <- x$clausuro_1889 %in% "si"
  x$sector <- factor(x$sector, levels = c("industria", "comercio", "servicios", "minería"))
  x
}
negocios_df_1888 <- arreglar_df(leer("negocios_df_1888"))
aperturas_df_1889 <- arreglar_df(leer("aperturas_df_1889"))

# --- Arizpe 1900: alumbrado público eléctrico y plantas de transmisión
a <- leer("alumbrado_1900")
names(a)[names(a) == "año_instalacion"] <- "anio_instalacion"
names(a)[names(a) == "lat"] <- "latitud"; names(a)[names(a) == "lon"] <- "longitud"
for (v in c("latitud", "longitud", "anio_instalacion", "lamparas_arco", "lamparas_incandescentes", "poblacion_municipio_1900"))
  a[[v]] <- num(a[[v]])
alumbrado_1900 <- a[, c("poblacion", "estado", "id", "latitud", "longitud", "ubicacion", "anio_instalacion",
                        "lamparas_arco", "lamparas_incandescentes")]
p <- leer("plantas_1900")
for (v in c("potencial_volts", "energia_disponible_caballos")) p[[v]] <- num(p[[v]])
plantas_1900 <- p

# --- Noticia de sociedades (1911): capital registrado por año y moneda, en formato largo
largo <- function(x, tipo) {
  m <- setdiff(names(x), "año")
  out <- do.call(rbind, lapply(m, function(k) data.frame(tipo = tipo, anio = as.integer(x[["año"]]), moneda = k,
                                                         capital = num(x[[k]]))))
  out$capital[is.na(out$capital)] <- 0
  out
}
capital_sociedades <- rbind(largo(leer("capital_mercantil"), "mercantil"), largo(leer("capital_minero"), "minera"))
rownames(capital_sociedades) <- NULL

tablas <- c("fabricas_1879", "industria_df_1879", "textiles_1911", "negocios_df_1888", "aperturas_df_1889",
            "alumbrado_1900", "plantas_1900", "capital_sociedades")
for (n in tablas) {
  x <- get(n); rownames(x) <- NULL; assign(n, x)
  save(list = n, file = file.path("data", paste0(n, ".rda")), compress = "xz")
  cat(n, nrow(x), "\n")
}
