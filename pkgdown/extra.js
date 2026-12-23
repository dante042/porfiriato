// Ajustes del sitio de porfiriato (español en /, inglés en /en/).
document.addEventListener("DOMContentLoaded", function () {
  var en = document.documentElement.lang === "en";

  // 1. Selector de idioma: lleva a la misma página en el otro idioma.
  var marca = document.querySelector("a.navbar-brand");
  var listas = document.querySelectorAll("#navbar ul.navbar-nav");
  if (marca && listas.length) {
    var raiz = new URL(marca.getAttribute("href"), location.href).pathname.replace(/index\.html$/, "");
    var resto = location.pathname.indexOf(raiz) === 0 ? location.pathname.slice(raiz.length) : "";
    var raizEs = en ? raiz.replace(/en\/$/, "") : raiz;
    var hacia = { es: raizEs + resto + location.hash, en: raizEs + "en/" + resto + location.hash };
    var caja = document.createElement("div");
    caja.className = "idiomas";
    caja.setAttribute("role", "group");
    caja.setAttribute("aria-label", en ? "Language" : "Idioma");
    [["es", "Español", "ES"], ["en", "English", "EN"]].forEach(function (o) {
      var a = document.createElement("a");
      a.href = hacia[o[0]];
      a.hreflang = o[0];
      a.lang = o[0];
      a.innerHTML = '<span class="sigla">' + o[2] + "</span>" + o[1];
      if ((o[0] === "en") === en) a.setAttribute("aria-current", "true");
      caja.appendChild(a);
    });
    var li = document.createElement("li");
    li.className = "nav-item d-flex align-items-center";
    li.appendChild(caja);
    var derecha = listas[listas.length - 1];
    derecha.insertBefore(li, derecha.firstChild);
  }

  // 2. Viñetas: el logotipo va al principio de la cabecera para flotar a la derecha del texto.
  var cab = document.querySelector(".cabecera"), logo = cab && cab.querySelector("img.logo");
  if (logo) cab.insertBefore(logo, cab.firstChild);
});
