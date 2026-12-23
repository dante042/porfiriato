"""Prepara las tablas del paquete porfiriato a partir de los productos del proyecto.

Entradas (no se modifican):
  ../1900/Censo 1900 - poblacion y geografia enlazadas.csv   (maestro geográfico + población)
  ../1900/CENSO 1900 - altitud.csv                           (altitud AGEEML)
  ../Censo1900/tablas/integrado/<tema>_municipal.csv         (temas con ID_NUEVO)
Salidas (data-raw/csv/): municipios.csv, <tema>.csv, diccionario.csv
Uso: python3 data-raw/preparar.py  y luego  Rscript data-raw/construir.R
"""
import csv, re
from pathlib import Path

PKG = Path(__file__).resolve().parents[1]
TESIS = PKG.parent
OUT = PKG / "data-raw" / "csv"
OUT.mkdir(exist_ok=True)
INT = TESIS / "Censo1900" / "tablas" / "integrado"

ENT = {"ags": "Aguascalientes", "bc": "Baja California", "camp": "Campeche", "chih": "Chihuahua",
       "chis": "Chiapas", "coah": "Coahuila", "col": "Colima", "df": "Distrito Federal",
       "dgo": "Durango", "gro": "Guerrero", "gto": "Guanajuato", "hgo": "Hidalgo", "jal": "Jalisco",
       "mex": "México", "mich": "Michoacán", "mor": "Morelos", "nay": "Tepic", "nl": "Nuevo León",
       "oax": "Oaxaca", "pue": "Puebla", "qro": "Querétaro", "sin": "Sinaloa",
       "slp": "San Luis Potosí", "son": "Sonora", "tab": "Tabasco", "tamps": "Tamaulipas",
       "ver": "Veracruz", "yuc": "Yucatán", "zac": "Zacatecas"}

TEMAS = {  # archivo -> (nombre de la tabla en R, descripción)
    "edades": ("edades", "Población por sexo y grupos de edad"),
    "estado_civil": ("estado_civil", "Estado civil"),
    "instruccion": ("instruccion", "Instrucción elemental (lee y escribe, solo lee, no lee)"),
    "idioma": ("idioma", "Idioma hablado (castellano, lenguas indígenas, extranjeras)"),
    "cultos": ("cultos", "Población por culto"),
    "lugar_nacimiento": ("lugar_nacimiento", "Lugar de nacimiento (entidad o país)"),
    "nacionalidad": ("nacionalidad", "Nacionalidad"),
    "residencia": ("residencia", "Residencia (de 1 año o más / transeúntes)"),
    "defectos_fisicos": ("defectos_fisicos", "Defectos físicos y mentales"),
    "ocupacion": ("ocupacion", "Ocupación principal"),
    "profesores": ("profesores", "Profesores, estudiantes y escolares"),
    "habitaciones": ("habitaciones", "Habitaciones (casas, jacales, templos…)"),
}


def num(x):
    x = (x or "").strip()
    if x == "":
        return None
    try:
        return int(float(x))
    except ValueError:
        return None


def etiqueta(cat, tema):
    s = cat
    if tema != "edades":
        s = re.sub(r"^pais_", "", s).replace("_", " ")
        return s[:1].upper() + s[1:]
    m = re.match(r"^d(\d+)_(\d+)$", s)
    if m:
        return f"De {m.group(1)} a {m.group(2)} días"
    m = re.match(r"^m(\d+)_(\d+)$", s)
    if m:
        return f"De {m.group(1)} a {m.group(2)} meses"
    m = re.match(r"^a(\d+)_(\d+)$", s)
    if m:
        return f"De {m.group(1)} a {m.group(2)} años"
    m = re.match(r"^a(\d+)$", s)
    if m:
        return f"{m.group(1)} años"
    return {"a100_mas": "Más de 100 años", "poblacion": "Población"}.get(
        s, s.replace("_", " ").capitalize()
    )


def main():
    alt = {r["ID_NUEVO"]: r for r in csv.DictReader(open(TESIS / "1900" / "CENSO 1900 - altitud.csv", encoding="utf-8"))}
    rows = []
    for r in csv.DictReader(open(TESIS / "1900" / "Censo 1900 - poblacion y geografia enlazadas.csv", encoding="utf-8-sig")):
        a = alt.get(r["ID_NUEVO"], {})
        pref = r["VOL"].split("-")[0]
        rows.append({
            "id": r["ID_NUEVO"], "entidad": ENT.get(pref, r["ESTADO"].title()), "tomo": r["VOL"],
            "distrito": r["PARTIDOS/DISTRITOS"], "municipio": r["MUNICIPALIDADES"] or r["ETIQUETA_CENSO_1900"],
            "etiqueta_impresa": r["ETIQUETA_CENSO_1900"], "tipo": r["TIPO_FILA"],
            "cvegeo": r["CVEGEO"], "latitud": r["LAT_DECIMAL"], "longitud": r["LONG_DECIMAL"],
            "fuente_coordenadas": r["FUENTE_COORD"], "altitud": a.get("ALTITUD_M", ""),
            "fuente_altitud": a.get("FUENTE_ALTITUD", ""), "poblacion_h": r["poblacion_H"],
            "poblacion_m": r["poblacion_M"], "poblacion_t": r["poblacion_T"]})
    with open(OUT / "municipios.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, list(rows[0])); w.writeheader(); w.writerows(rows)
    print("municipios", len(rows))

    dic = []
    for arch, (nombre, desc) in TEMAS.items():
        p = INT / f"{arch}_municipal.csv"
        out, cats = [], {}
        for r in csv.DictReader(open(p, encoding="utf-8")):
            v = num(r["valor"])
            if v is None:  # la categoría no existe en el cuadro de ese tomo
                continue
            sexo = {"H": "hombres", "M": "mujeres", "T": "total"}.get(r.get("sexo", ""), "total")
            out.append({"id": r["ID_NUEVO"], "categoria": r["categoria"], "sexo": sexo, "valor": v,
                        "confianza": r.get("confianza_enlace", "") or "alta"})
            cats[r["categoria"]] = cats.get(r["categoria"], 0) + 1
        with open(OUT / f"{nombre}.csv", "w", newline="", encoding="utf-8") as f:
            w = csv.DictWriter(f, list(out[0])); w.writeheader(); w.writerows(out)
        for c in cats:
            dic.append({"tema": nombre, "categoria": c, "etiqueta": etiqueta(c, nombre),
                        "es_total": "si" if c in ("total", "total_general", "poblacion") or c.startswith("idiomas_") else "no",
                        "descripcion_tema": desc})
        print(nombre, len(out), "filas", len({o["id"] for o in out}), "municipios")
    with open(OUT / "diccionario.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, list(dic[0])); w.writeheader(); w.writerows(dic)
    print("diccionario", len(dic))


if __name__ == "__main__":
    main()
