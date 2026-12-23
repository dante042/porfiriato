# Erratas y huecos de las tablas industriales

Resumen de las notas de transcripción. El detalle está en los LEEME de cada fuente en la carpeta `Industria/` del proyecto.


## fabricas_1879 e industria_df_1879 (Busto 1880)

Fuente: `../pdf/estradsticadela01pbgoog.pdf` (Internet Archive / Google Books). Imágenes de trabajo en `img/`.

| Archivo | Contenido | Verificación |
|---|---|---|
| `fabricas_tejidos_1879.csv` | Cuadro núm. 2: **97 renglones = 99 fábricas** de tejidos de algodón y lana de todo el país (PDF 354-361). Una fila por fábrica: nombre, **estado**, propietario, valor de maquinaria y edificios, materia prima, fuerza motriz, **husos, telares**, consumo, costo; operarios (H/M/niños) y jornal; producción mensual (pábilo, hilaza, mantas, estampados) y mercado | Valores (maquinaria, edificios, total), operarios H y M, pábilo, estampados y pesos de estampados = impreso. Ver erratas |
| `industria_df_1879.csv` | Cuadro núm. 1: **industria del Distrito Federal en 1879** por giro (40 giros, 728 establecimientos): capital fijo y circulante, producción, operarios por sexo, jornal, valor de la producción (PDF 348-353) | Establecimientos y capital fijo = impreso |
| `*.py` | Los scripts contienen la transcripción y hacen las sumas | |

### Huecos del escaneo

- **Cuadro 2**: falta la pág. 4 izquierda (operarios y jornal de las fábricas 40-99). Las columnas de operarios están vacías para esas fábricas.
- **Cuadro 1**: faltan la pág. 1 derecha (capital circulante, producción y operarios de ácidos ... camisas) y la pág. 4 derecha
  (papel ... zapaterías). La pág. 360 del PDF es un duplicado de la 351. Del bloque de la pág. 1 sólo se conoce el subtotal
  impreso: 832 operarios (489 H, 210 M, 133 N) y $1,363,797 de producción.
- Habría que buscar otro ejemplar (HathiTrust) para completar estas tres páginas.

### Erratas y notas (Cuadro 2)

- «Hércules, Purísima y S. Antonio» (Querétaro) es un solo renglón que el impreso cuenta como 3 fábricas: 97 renglones = 99 fábricas.
- **Husos**: la pág. 1 suma 120,698 (= impreso); la pág. 2 arrastra «120.668» (errata de 30). La suma total transcrita es 259,108 contra 258,458 impresos.
  Varias cifras de husos de la pág. 2 tienen correcciones a mano en el ejemplar escaneado (9.000, 6.000, 800, 1.500, 1.000).
- **Telares**: la pág. 1 suma 3,943, pero el impreso arrastra 4,033 (errata de +90). La pág. 2 sí cuadra (5,181).
- **Operarios niños**: cada renglón cuadra (H + M + N = total), pero la suma impresa es 1,250 contra 1,190 transcritos (errata de +60 en el impreso, que también pasa al total: 7,227 contra 7,167).
- **Hilaza**: hay dos renglones de 14,352 kg (Jalisco); la suma con ambos excede el total impreso justo en 14,352. Probablemente uno está repetido.
- **Mantas**: la pág. 2 suma 126,050 piezas, y el total impreso implica 171,050 (+45,000 exactos). Es probablemente una errata del impreso.
- **Mercado**: en Tlaxcala-Sinaloa (renglones 50-55) y en algunos bloques de Colima, Durango, Michoacán y Coahuila, el nombre del mercado parece impreso un renglón abajo.
  Se copió tal como está, con nota en los renglones 50-55.
- Las columnas de husos, telares y producción se alinearon con los nombres por el orden y por los bloques de espaciado del impreso. Ambos dan 97 renglones.

### Cuadro 1 (DF 1879)

- Hilados de algodón y panaderías: el primer dígito de «materias primas» está cortado en el escaneo; se dedujo del total (649,000 y 1,365,000).
- Molinos de trigo: el capital fijo dice «edificios y maquinaria» en una sola cifra.


## textiles_1911

Fuente: `../pdf/boletindeladirec1519mexi.pdf`, págs. 62-63 del PDF (pp. 52-53 del impreso).

`textiles_1911.csv`: **22 estados × 2 semestres de 1911**. Para cada uno trae:
- fábricas por tipo y si estaban activas o paralizadas;
- kilogramos de algodón consumido, piezas tejidas y estampadas, y kilogramos de hilaza producida;
- ventas manifestadas en pesos;
- husos y telares (antiguos y modernos), máquinas de estampar y número de operarios.

Verificación (`textiles_1911.py`): todas las columnas de los dos semestres suman igual que el total impreso, menos una.
En jul-dic, el total impreso de husos (727,593) excede en 30 la suma de los estados (727,563) y la suma de sus propios
antiguos + modernos (24,294 + 703,269 = 727,563). Es una errata del total impreso.

Notas:
- Las celdas vacías corresponden a puntos («....») en el impreso, es decir, cero o sin dato.
- Colima (ene-jun) y San Luis Potosí (ene-jun) tienen fábricas, pero todas paralizadas, sin producción.


## negocios_df_1888 y aperturas_df_1889 (Directorio 1890)

Fuente: `../pdf/1erdirectorioest00mxic.pdf` (Internet Archive). Páginas «S. de C.» = Sección de Comercio;
página del PDF = página impresa + 320 en esta parte del libro.

### Hallazgo que cambia el plan

El Directorio **no** trae fábricas por localidad para todo el país, como decía el inventario. Sólo tiene dos cosas industriales:

1. **Lista nacional de fábricas, 1888** (S. de C. 320-323; 4 págs.), tomada de Fomento: fábricas de tejidos de algodón
   por estado (nombre, piezas de manta, valor) y unas líneas sobre lana, papel y loza. Sin dueño ni municipio.
2. **Directorio de giros de patente federal, sólo Distrito Federal** (S. de C. 128-246; ~120 págs.): cada negocio con
   número de patente, fracción y giro, dueño, dirección (calle y pueblo), contribución anual y observaciones.
   Cubre la Capital y los distritos de Guadalupe Hidalgo, Tacubaya, Tlalpam y Xochimilco. Hay un suplemento con las aperturas de enero a junio de 1889.

### Lo que se hizo

| Archivo | Contenido | Verificación |
|---|---|---|
| `algodon_1888.csv` | 98 fábricas de algodón, 23 estados | Suma por estado y total nacional = impreso (3,768,308 piezas; $13,189,078) |
| `totales_impresos_1888.csv` | Subtotales impresos por estado | `tools/verificar_algodon.py` |
| `tlalpam_1888.csv` | Distrito de Tlalpam completo: 209 giros, 5 municipios | Transcrito de la imagen, con los números verificados en un acercamiento a 300 dpi |
| `cruce_tlalpam_1888_1900.csv` | Giros de 1888 por municipio + ocupaciones de 1900 (`ID_NUEVO`) | `tools/cruce_1900.py` |

Columnas de `tlalpam_1888.csv`: `direccion_impresa` copia la dirección tal como está impresa, con sus «ídem». `lugar` y `municipio` son la dirección
resuelta: cada «ídem» se sustituye por la fila de arriba.

### Notas y erratas

- **El valor de la producción es imputado:** en todas las fábricas de algodón vale exactamente $3.50 × piezas. Lo que sirve como dato es el número de piezas.
- Aguascalientes (3 fábricas) y Querétaro (3) traen una sola cifra para el grupo. Experiencia (Jal.) y Cerritos de San Juan (Ver.) no traen cifras.
- Errata: «De la vuelta 7.531,400» en la p. 322; lo correcto es 7,351,400, como en la p. 321. El total final sí usa la cifra buena.
- Errata: en la p. 242, la patente 162 está repetida (Leandro Cedillo). Por el orden debería ser la 192. Faltan las patentes 66 y 75; probablemente cerraron.
- Barrio de Axotla (patente 41) no dice municipio; se le asignó Coyoacán porque es el barrio que sigue en la lista.
- Las fábricas de papel y la de lana aparecen bajo la fracción 83, sin un encabezado propio.
- Los límites cambiaron en 1899: en 1900, San Ángel y Coyoacán están en la prefectura de Coyoacán e Ixtacalco en la de Guadalupe Hidalgo.
  Los municipios son los mismos, así que el enlace por `ID_NUEVO` es directo.

### Costo medido

El distrito de Tlalpam (5 págs., 209 giros) y la tabla nacional (4 págs.) salieron en una sesión. Todo el Distrito Federal son unas 120 páginas,
la mayoría de la Capital, que tiene páginas más densas y la calle como dirección. Se estiman 2-3 días de trabajo.

### Segunda etapa (22-dic, noche): todo el DF, primero la industria

| Archivo | Contenido |
|---|---|
| `df_1888.csv` | **2,642 giros** del DF al 31-dic-1888: Capital (sólo la parte industrial, 1,961 renglones), y los distritos de Tacubaya, Guadalupe Hidalgo, Tlalpam y Xochimilco **completos**. Con `sector` (industria / comercio / servicios / minería), municipio de 1900 e `ID_NUEVO`, y `clausuro_1889` |
| `cruce_oficios_1888_1900.csv` | Municipio × oficio: establecimientos con patente en 1888 y personas en ese oficio en el Censo 1900 (zapateros, sombrereros, curtidores, veleros, herreros, tejedores…) |
| `resumen_municipal_1888.csv` | Por municipio: giros por sector, contribución y algunas ocupaciones de 1900 |
| `giros_sector.csv` | Tabla giro → sector, para revisar la clasificación |
| `capital/`, `distritos/` | Transcripción por página: `tNNNN.txt` (formato corto) → `pNNNN.csv` con `tools/pipe2csv.py` |
| `AVANCE_CAPITAL.md` | Qué páginas de la Capital faltan |

Flujo: `python3 tools/pipe2csv.py capital/t*.txt distritos/t*.txt` → `python3 tools/consolidar.py` → `python3 tools/cruce_df.py`.

**Lo que falta** (segunda vuelta, comercio y servicios de la Capital): agencias, almacenes, bazares, boticas,
cantinas, depósitos, lavaderos, maicerías, mercerías, peluquerías, sederías, abarrotes, tendejones y tiendas de ropa
(PDF 457-462, 464-471, 478-479, 494, 496-499, 502-503, 507-510, 526-544). Unas 55 páginas. También falta el suplemento
de altas de enero a junio de 1889 (S. de C. 246-?).

#### Notas de la segunda etapa

- Las observaciones se transcribieron completas; los cambios de contribución de junio de 1889 quedan en el texto, no en columna aparte.
- Contribuciones con centavos (columna de centavos impresa): Arena Hermano Benito $3,054.80; Noriega Remigio $1,600.06 (primer dígito dañado); Zúñiga Hermanos $531.36.
- La Compañía de gas y luz eléctrica paga «2?00»: se leyó $2,400 (dígito dañado).
- La pág. 156 (cererías) tiene un doblez: direcciones reconstruidas; la cifra de Teresa A. de Argudín es ilegible.
- La fracción de pasamanería está impresa como «96», repetida; se registró como `96bis` (probablemente la 95).
- Números de patente con probable errata (3309→2309, 2557→2357, 2841→2811, 3658→2658, 3880→3980, 9384→3984, 962→662, 892→392): se dejó el número impreso y la nota.
- Zapotitlán (Tláhuac) se asignó al municipio de Tlaltenco de 1900 con confianza «media».
- En el cruce, «personas por establecimiento» sólo es indicativo: el Directorio cuenta patentes, y un taller pequeño podía no pagarla.

### Tercera etapa (23-dic): DF completo y aperturas de 1889

- `capital/` ya tiene **todas** las páginas de la Capital (S. de C. 136-231): agencias, almacenes, bancos, baños, boticas, depósitos,
  lavaderos, maicerías, mercerías, peluquerías, sastrerías, sederías, abarrotes, modistas, tendejones, tiendas de ropa y tlapalerías.
- `df_1888.csv`: **4,927 giros** (Capital 4,246; Tacubaya 204; Guadalupe Hidalgo 65; Tlalpam 209; Xochimilco 203), contribución total $313,124.
- `altas1889/` → `df_altas_1889.csv`: **652 aperturas de enero a junio de 1889** (Capital 601, S. de C. 246-262; distritos 51,
  en el «Suplemento a la Sección de Comercio», S. S. de C. 3-5 = PDF 647-649), con mes de apertura y si cerraron antes de junio.

#### Control contra el balance impreso (S. de C. 135)

El balance da 4,830 casas y $319,033.28 de contribución al 31-dic-1888; las de 1887 por distrito son Tacubaya 191, Guadalupe Hidalgo 65,
Tlalpam 208 y Xochimilco 203. La transcripción queda dentro de ±2 %: +97 renglones y −$5,909. Probablemente se debe a:
- giros que aparecen dos veces por traspaso;
- exceptuados que el balance no cuenta;
- unas 60 patentes sin número;
- cifras ilegibles.

Hay 34 números de patente repetidos en la Capital; la mayoría son erratas del impreso, anotadas en `observaciones`.


## alumbrado_1900 y plantas_1900

Fuente: `../pdf/estadisticadela00arizgoog.pdf`. Datos a julio de 1900.

| Archivo | Contenido | Verificación |
|---|---|---|
| `alumbrado_publico_1900.csv` | **56 poblaciones** con alumbrado público eléctrico: fecha de instalación, lámparas de arco e incandescentes, intensidad, costo por hora y horas al año (pp. 95-97) | Total de arco (3,582) e incandescentes (7,850) = impreso |
| `trasmision_energia_1900.csv` | **19 instalaciones de transmisión de energía** (hidroeléctricas de fábricas, minas, compañías de luz): ubicación, fuerza generadora, motores, fabricante, voltaje, caballos, distancia (pp. 132-133) | Sin total impreso |

Pendiente (si hace falta): el cuadro de alumbrado privado por empresa (pp. 109-119) y los de telégrafos y teléfonos por estado.

Notas:
- En México (capital) el impreso trae tres renglones de tarifas y duraciones; se guardaron juntos, separados por «;».
- En la p. 96, la columna de importes y duración está desplazada en algunas filas (Monclova, Teocelo). Se siguió la alineación de los renglones.


## capital_sociedades

Fuente principal: `../pdf/noticiadelmovimi00mexi.pdf` (edición de 1911, que acumula 1886-1910). La edición de 1908
(`noticiadelmovim00estagoog`) cubre 1886-1907 y queda superada por la de 1911.

**Ojo:** es el registro de la **Oficina del Registro Público de la Propiedad y del Comercio de la Ciudad de México**. Por eso el
94 % de las sociedades está en el Distrito Federal: son sociedades inscritas en la capital, aunque operaran en otros
estados (minas, haciendas, fábricas). No es un registro nacional.

| Archivo | Contenido | Verificación |
|---|---|---|
| `capital_mercantil_por_año_1886_1910.csv` | Capital de las sociedades mercantiles registradas, por año y por moneda (pesos, dólares, libras, marcos, francos, coronas, pesetas, liras) | Todas las monedas = total impreso, salvo los marcos (+60,000; errata en algún año o en el total) |
| `capital_minero_por_año_1892_1910.csv` | Ídem, sociedades mineras (pesos, dólares, libras, francos) | = impreso |
| `sociedades_1886_1910.csv` | **5,015 sociedades mercantiles registradas** (el impreso dice 5,057: cobertura del 99 %): razón social, objeto, fecha, año, capital y moneda, lugar, estado, clase (colectiva, anónima, comandita…), duración y sector | **BORRADOR DE OCR**: la columna `revisar` marca 1,785 renglones dudosos |
| `sociedades_por_año_y_sector.csv` | Conteo por año y sector (industria, comercio, minería, agricultura, finanzas, transporte, servicios) | Derivado del anterior |
| `tools/ocr_1911.py`, `tools/lote1911.sh`, `tools/consolidar.py` | OCR por plantilla de columnas (tesseract), en lote, y consolidación | |

### Cómo se hizo el OCR

Cada pliego (página izquierda: razón social, objeto, fecha; derecha: capital, lugar, clases, duración) se rasteriza a
300 dpi. Las columnas se ubican con una plantilla anclada en las reglas del cuadro. Cada sociedad se ancla en su fecha.
La página derecha se alinea con la izquierda por un ajuste de escala y desplazamiento. El capital se lee sólo con
dígitos sobre la imagen binarizada. La clase de sociedad se detecta por el trazo del «1» en su columna. Las comillas
de «ídem» se sustituyen por el valor de arriba. Un año que se aparta de sus vecinos se corrige por la mediana, porque
el registro es cronológico (marcado «año inferido»).

### Calidad (comparación con el resumen impreso, p. 293)

| Clase | Impreso | OCR (una sola clase detectada) |
|---|---|---|
| Colectiva | 2,938 | 2,495 |
| Anónima | 1,450 | 1,277 |
| Comandita simple | 596 | 580 |
| Cooperativa | 49 | 46 |
| Comandita por acciones | 21 | 24 |
| Asociación en participación | 3 | — |

Unos 320 renglones tienen la clase vacía y unos 300 la tienen múltiple (error de detección): todos están marcados en `revisar`.
El **sector** se asigna por palabras clave del objeto; 36 % queda «sin clasificar» porque el objeto es genérico («Explotar …») o salió ilegible.
Las razones sociales y el objeto son legibles en la gran mayoría de los renglones. El capital es correcto en la mayoría,
pero conviene cotejarlo con la imagen antes de usarlo en cifras finas.

### Pendiente

- Las **sociedades disueltas** 1886-1910 (PDF 252-285; el impreso dice 1,006 mercantiles) tienen otro formato de página derecha (fecha de disolución). No se hizo el OCR.
- Las **sociedades mineras** registradas (PDF 3-36; 629 según el impreso) y las disueltas (PDF 37-40).
- Una revisión manual de los renglones marcados en `revisar` (se podría montar en la app de revisión, como se hizo con el Censo 1900).
