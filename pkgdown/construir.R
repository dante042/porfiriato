# Construye el sitio pkgdown en dos idiomas:
#   docs/     español (README.md, NEWS.md, man/, vignettes/porfiriato.Rmd)
#   docs/en/  inglés  (pkgdown/en/README.md, pkgdown/en/NEWS.md, ayuda traducida
#                      por pkgdown/en/ayuda_en.py, vignettes/porfiriato-en.Rmd)
# Cada sitio se arma en una copia temporal del paquete; la fuente no se toca.
# Uso, desde la raíz del paquete:  Rscript pkgdown/construir.R
# Requiere Pandoc; si no está en el PATH se usa el de RStudio.

if (!nzchar(Sys.getenv("RSTUDIO_PANDOC")) && !nzchar(Sys.which("pandoc"))) {
  rs <- "/Applications/RStudio.app/Contents/Resources/app/quarto/bin/tools/aarch64"
  if (dir.exists(rs)) Sys.setenv(RSTUDIO_PANDOC = rs)
}

raiz <- normalizePath(".")
stopifnot(file.exists(file.path(raiz, "DESCRIPTION")))

copia <- function() {
  d <- file.path(tempfile("porfiriato-"), "porfiriato")
  dir.create(d, recursive = TRUE)
  todo <- list.files(raiz, all.files = TRUE, no.. = TRUE)
  todo <- setdiff(todo, c("docs", ".git", "data-raw", ".Rproj.user"))
  file.copy(file.path(raiz, todo), d, recursive = TRUE)
  d
}

titulo <- function(rmd, quitar) {
  x <- readLines(rmd, encoding = "UTF-8")
  x[2] <- sub(quitar, "", x[2], fixed = TRUE)
  writeLines(x, rmd, useBytes = TRUE)
}

docs <- file.path(raiz, "docs")
unlink(docs, recursive = TRUE)

# ---- Español ----
es <- copia()
file.remove(file.path(es, "vignettes", "porfiriato-en.Rmd"))
titulo(file.path(es, "vignettes", "porfiriato.Rmd"), " (español)")
cit <- file.path(es, "inst", "CITATION")
writeLines(gsub("R package version", "Paquete de R, versión", readLines(cit, encoding = "UTF-8"), fixed = TRUE), cit, useBytes = TRUE)
pkgdown::build_site(es, override = list(destination = docs), preview = FALSE, install = TRUE)

# ---- Inglés ----
en <- copia()
file.copy(file.path(raiz, "pkgdown", "en", "README.md"), file.path(en, "README.md"), overwrite = TRUE)
file.copy(file.path(raiz, "pkgdown", "en", "NEWS.md"), file.path(en, "NEWS.md"), overwrite = TRUE)
file.copy(file.path(raiz, "pkgdown", "en", "_pkgdown.yml"), file.path(en, "_pkgdown.yml"), overwrite = TRUE)
salida <- system2("python3", c(file.path(raiz, "pkgdown", "en", "ayuda_en.py"), shQuote(file.path(en, "man"))))
if (salida != 0) stop("Falta traducir parte de la ayuda: ver pkgdown/en/ayuda_en.py")
file.remove(file.path(en, "vignettes", "porfiriato.Rmd"))
file.rename(file.path(en, "vignettes", "porfiriato-en.Rmd"), file.path(en, "vignettes", "porfiriato.Rmd"))
titulo(file.path(en, "vignettes", "porfiriato.Rmd"), " (English)")
pkgdown::build_site(en, override = list(destination = file.path(docs, "en")), preview = FALSE, install = TRUE)

# Retoques de cadenas que pkgdown genera solo. En DESCRIPTION el autor sigue con los
# papeles aut y cre (CRAN exige un responsable); en el sitio se muestra así:
retocar <- function(dir, cambios, saltar = NULL) {
  for (f in list.files(dir, "[.](html|json)$", recursive = TRUE, full.names = TRUE)) {
    if (!is.null(saltar) && startsWith(f, saltar)) next
    x <- readLines(f, encoding = "UTF-8", warn = FALSE)
    for (k in names(cambios)) x <- gsub(k, cambios[[k]], x, fixed = TRUE)
    writeLines(x, f, useBytes = TRUE)
  }
}
retocar(docs, c("Autor-a, mantenedor-a" = "Autor", "Autores y Citas" = "Autores y cita",
                "Cómo citar porfiriato" = "Cómo citar el paquete"),
        saltar = file.path(docs, "en"))
retocar(file.path(docs, "en"), c("Author, maintainer" = "Author and data curator",
                                 "Authors and Citation" = "Author and citation",
                                 "Citing porfiriato" = "How to cite the package"))

file.create(file.path(docs, ".nojekyll"))
message("Listo: docs/ (español) y docs/en/ (inglés)")
