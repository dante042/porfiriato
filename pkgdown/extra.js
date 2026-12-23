// Resalta el idioma de la página: EN en la viñeta inglesa, ES en todo lo demás.
document.addEventListener("DOMContentLoaded", function () {
  var en = /porfiriato-en\.html/.test(location.pathname);
  var a = document.querySelector('#navbar a.nav-link[aria-label="' + (en ? "English" : "Español") + '"]');
  if (a) a.classList.add("idioma-activo");
  if (en) document.documentElement.lang = "en";
  var cab = document.querySelector(".cabecera"), logo = cab && cab.querySelector("img.logo");
  if (logo) cab.insertBefore(logo, cab.firstChild);
});
